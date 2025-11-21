import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:xml2json/xml2json.dart';
import '../constants/api_urls.dart';
import '../constants/app_cache.dart';

import '../model/Appointment_model.dart';
import '../model/user_model.dart';
import 'package:xml/xml.dart' as xml;

class DashboardProvider with ChangeNotifier {
  bool isLoading = false;
  String? errorMessage;
  String fromDate = "";
  String toDate = "";
  String appTypeTodayUpcoming = "";
  List<UnavailableDoctorModel> unavailableDoctors = [];
  List<AppointmentModel> appointmentList = [];
  Map<String, dynamic>? hospitalDetails;

  Future<void> loadHospitalDetails(String hospitalId, String hUserId) async {
    try {
      isLoading = true;
      notifyListeners();

      final response = await http.post(
        Uri.parse(ApiUrls.hospitalDetailsUrl),
        body: {'HospitalId': hospitalId, 'HUserId': hUserId},
      );

      if (response.statusCode == 200) {
        hospitalDetails = json.decode(response.body);
      } else {
        errorMessage = "Failed to load hospital details";
      }
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadUnavailableDoctors() async {
    try {
      isLoading = true;
      notifyListeners();

      final hospitalId = await AppCache().getHospitalId();
      if (kDebugMode) {
        print('>>> API Call: loadUnavailableDoctors');
        print('HospitalId: $hospitalId');
      }

      if (hospitalId == null || hospitalId.isEmpty) {
        errorMessage = "Hospital ID not found in cache.";
        isLoading = false;
        notifyListeners();
        return;
      }
      final url =
          "${ApiUrls
          .doctorUnavailableDetailsUrl}?AppType=H&HospitalID=$hospitalId"
          "&SearchByDoctorName_Code=&SearchByScheduleIds=&UnAvailToDate=&UnAvailFromDate=";
      if (kDebugMode) print("📡 Request URL => $url");

      final response = await http.get(Uri.parse(url));

      if (kDebugMode) {
        print('Response Status Code: ${response.statusCode}');
        print('Raw Response Body: ${response.body}');
      }

      if (response.statusCode == 200) {
        final startIndex = response.body.indexOf('{');
        final endIndex = response.body.lastIndexOf('}');
        if (startIndex == -1 || endIndex == -1) {
          print("❌ JSON not found inside XML response");
          unavailableDoctors = [];
          notifyListeners();
          return;
        }

        final jsonString = response.body.substring(startIndex, endIndex + 1);
        final data = json.decode(jsonString);
        if (kDebugMode) {
          print("✅ Parsed JSON:");
          print(const JsonEncoder.withIndent("  ").convert(data));
        }
        if (data['Data'] != null && data['Data'] is List) {
          unavailableDoctors = (data['Data'] as List)
              .map((e) => UnavailableDoctorModel.fromJson(e))
              .toList();
          for (var doc in unavailableDoctors) {
            print("👨‍⚕️ Doctor: ${doc.doctorName} | ${doc.scheduleName} | ${doc
                .dispUnavailDate}");
          }
        } else {
          unavailableDoctors = [];
          print("⚠️ 'Data' not found or invalid format.");
        }
      } else {
        errorMessage =
        "Failed to load unavailable doctors (Status ${response.statusCode})";
        print("❌ Unsuccessful Response Body: ${response.body}");
      }
    } catch (e) {
      errorMessage = e.toString();
      print("💥 Exception: $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchAppointments({
    String? fromDate,
    String? toDate,
    String? appointmentType,
    String? genOPDSlip,
  }) async {
    try {
      isLoading = true;
      notifyListeners();
      final hospitalId = await AppCache().getHospitalId();
      final url = Uri.parse(
        "http://mydoctor.versatileitsolution.com/webpanelapi/service.asmx/Load_AppointmentMultiDetailForApp"
            "?AppType=H"
            "&HospitalId=$hospitalId"
            "&SearchByValue="
            "&SearchByPatientName_Id="
            "&SearchByCity_PinCode="
            "&SearchByStateIds="
            "&SearchByStatus="
            "&ApptFromDate=${fromDate ?? ''}"
            "&ApptToDate=${toDate ?? ''}"
            "&SearchByGenOPDSlip_0_1_2=$genOPDSlip"
            "&AppointmentType=${appointmentType ?? ''}",
      );

      print("Appointment Url : $url");
      final response = await http.get(url);
      print(" Response Status Code: ${response.statusCode}");
      print(" Raw Response Body:\n${response.body}");
      if (response.statusCode == 200) {
        final xmlBody = response.body;
        final startIndex = xmlBody.indexOf('{');
        final endIndex = xmlBody.lastIndexOf('}');
        if (startIndex == -1 || endIndex == -1) {
          throw Exception("Invalid response format");
        }

        final jsonString = xmlBody.substring(startIndex, endIndex + 1);
        if (kDebugMode) {
          print(" Extracted JSON String:\n$jsonString");
        }

        final Map<String, dynamic> jsonData = json.decode(jsonString);
        if (kDebugMode) {
          print(" Decoded JSON Keys: ${jsonData.keys}");
        }
        if (jsonData['Data'] != null) {
          appointmentList = (jsonData['Data'] as List)
              .map((e) => AppointmentModel.fromJson(e))
              .toList();
          if (kDebugMode) {
            print("Appointments Loaded: ${appointmentList.length}");
            if (appointmentList.isNotEmpty) {
              print("First Appointment: ${appointmentList.first.patientName}");
              print("Doctor: ${appointmentList.first.doctorName}");
              print("Date: ${appointmentList.first.dispApptDate}");
              print("Mobile: ${appointmentList.first.mobileNo}");
            }
          }
        } else {
          appointmentList = [];
          if (kDebugMode) {
            print("no data found in 'Data' key.");
          }
        }
      } else {
        appointmentList = [];
        if (kDebugMode) {
          print("API Error: HTTP ${response.statusCode}");
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Exception while fetching appointments: $e");
      }
      appointmentList = [];
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<Map<String, dynamic>> approveRejectAppointment({
    required String appointmentId,
    required String status,
    required String remarks,
  }) async {
    final lid = await AppCache().getLId();
    final safeRemarks = remarks.isEmpty ? "NA" : remarks;

    try {
      final url = Uri.parse(
        "http://mydoctor.versatileitsolution.com/webpanelapi/service.asmx/Load_ApproveRejectAppointment"
            "?AppointmentId=${Uri.encodeComponent(appointmentId)}"
            "&Status_A_R=${Uri.encodeComponent(status)}"
            "&Remarks=${Uri.encodeComponent(safeRemarks)}"
            "&LID=${Uri.encodeComponent(lid!)}",
      );
      debugPrint("Calling GET API: $url");
      final response = await http.get(url);
      debugPrint("Status Code: ${response.statusCode}");
      debugPrint("Raw Body: ${response.body}");
      if (response.statusCode != 200) {
        return {
          "IsSuccess": false,
          "Message": "Server Error ${response
              .statusCode}: Backend issue in API.",
        };
      }

      String cleaned = response.body
          .replaceAll('<?xml version="1.0" encoding="utf-8"?>', '')
          .replaceAll('<string xmlns="http://tempuri.org/">', '')
          .replaceAll('</string>', '')
          .trim();

      if (!cleaned.startsWith('{')) {
        return {
          "IsSuccess": false,
          "Message": "Invalid JSON from server: $cleaned",
        };
      }

      final jsonData = json.decode(cleaned);

      final statusValue = jsonData["ResponseData"][0]["Status"].toString();
      final msg = jsonData["ResponseData"][0]["Message"];

      return {
        "IsSuccess": statusValue == "True",
        "Message": msg,
      };
    } catch (e) {
      return {
        "IsSuccess": false,
        "Message": "Exception: $e",
      };
    }
  }


  Future<Map<String, dynamic>> generateOPD({
    required String appointmentId,
  }) async {
    final lid = await AppCache().getLId();

    try {
      final url = Uri.parse(
        "http://mydoctor.versatileitsolution.com/webpanelapi/service.asmx/Generate_OPD"
            "?AppointmentId=$appointmentId"
            "&LID=$lid",
      );

      debugPrint("Calling Generate_OPD API: $url");
      final response = await http.get(url);
      debugPrint("📥 Raw XML Response:\n${response.body}");
      debugPrint("📌 Status Code: ${response.statusCode}");
      if (response.statusCode != 200) {
        return {
          "IsSuccess": false,
          "Message": "Server Error: ${response.statusCode}",
        };
      }
      String cleaned = response.body
          .replaceAll('<?xml version="1.0" encoding="utf-8"?>', '')
          .replaceAll('<string xmlns="http://tempuri.org/">', '')
          .replaceAll('</string>', '')
          .trim();

      debugPrint("🧹 Cleaned JSON String:\n$cleaned");
      final Map<String, dynamic> decoded = json.decode(cleaned);

      debugPrint("📝 Decoded JSON Map:\n$decoded");

      final statusRaw = decoded["ResponseData"][0]["Status"].toString();
      final messageRaw = decoded["ResponseData"][0]["Message"].toString();

      final bool status = statusRaw.toLowerCase() == "true";
      final String message = messageRaw;

      debugPrint("🟢 Extracted STATUS: $statusRaw → $status");
      debugPrint("🟡 Extracted MESSAGE: $message");

      return {
        "IsSuccess": status,
        "Message": message,
      };
    } catch (e) {
      debugPrint("Generate_OPD Exception: $e");
      return {
        "IsSuccess": false,
        "Message": "Failed to Generate OPD Slip.",
      };
    }
  }

  Future<Map<String, dynamic>> sendHospitalNotification({
    required String patientId,
    required String hospitalName,
    required String notificationType,
    required String appointmentId,
    required String patientRegId,
  }) async {
    try {
      final url = Uri.parse(
        "http://mydoctor.versatileitsolution.com/webpanelapi/service.asmx/SendNotificationForHospitalApp",
      ).replace(
        queryParameters: {
          "PatientId": patientId,
          "HospitalName": hospitalName,
          "NotificationType": notificationType,
          "AppointmentId": appointmentId,
          "PatientRegistrationId": patientRegId,
        },
      );

      print(" Final GET URL: $url");
      final response = await http.get(url);
      print("Raw Response Body: ${response.body}");
      final xml = response.body;
      final cleaned = xml
          .replaceAll(RegExp(r"<string[^>]*>"), "")
          .replaceAll("</string>", "");

      print("Extracted JSON: $cleaned");

      Map<String, dynamic> decoded = json.decode(cleaned);
      print("Decoded Map: $decoded");

      final bool success =
          decoded["ResponseData"]?[0]["Status"].toString().toLowerCase() ==
              "true";

      final msg = decoded["ResponseData"]?[0]["Message"] ?? "No message";

      return {
        "IsSuccess": success,
        "Message": msg,
      };
    } catch (e) {
      print(" Error: $e");

      return {
        "IsSuccess": false,
        "Message": "Server Error: $e",
      };
    }
  }

  Future<Map<String, dynamic>> loadPatientDetail(String patientId) async {
    final url = Uri.parse(
        "http://mydoctor.versatileitsolution.com/webpanelapi/service.asmx/Load_PatientDetail?PatientIDorName=$patientId");

    try {
      final response = await http.get(url);

      print("RAW => ${response.body}");

      Xml2Json xml2json = Xml2Json();
      xml2json.parse(response.body);
      var json = xml2json.toParker();

      print("JSON => $json");
      final result = jsonDecode(json);

      final innerString = result["string"];
      print("Inner String => $innerString");
      final innerJson = jsonDecode(innerString);
      print("Inner JSON => $innerJson");

      final dataList = innerJson["Data"] as List;
      print("Final Data => ${dataList[0]}");

      return {"IsSuccess": true, "Data": dataList[0]};
    } catch (e) {
      print("ERROR: $e");
      return {"IsSuccess": false, "Message": e.toString()};
    }
  }

  List<NotificationData> notificationList = [];

  Future<void> fetchNotifications() async {
    try {
      isLoading = true;
      notifyListeners();

      final hospitalId = await AppCache().getHospitalId();
      final url = Uri.parse(
        "http://mydoctor.versatileitsolution.com/webpanelapi/service.asmx/GetNotificationForHospital?HospitalId=$hospitalId",
      );
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final rawString = response.body
            .replaceAll('<?xml version="1.0" encoding="utf-8"?>', '')
            .replaceAll('<string xmlns="http://tempuri.org/">', '')
            .replaceAll('</string>', '');

        final parsed = notificationResponseFromJson(rawString);
        notificationList = parsed.data;
      } else {
        notificationList = [];
      }
    } catch (e) {
      notificationList = [];
      print("Notification Error: $e");
    }

    isLoading = false;
    notifyListeners();
  }

  Future<void> deleteNotification(String notificationId) async {
    final url =
        "http://mydoctor.versatileitsolution.com/webpanelapi/service.asmx/DeleteNotification?NotificationId=$notificationId";

    print("DELETE API URL: $url");

    try {
      final response = await http.get(Uri.parse(url));
      print(" RAW API RESPONSE:");
      print(response.body);
      final extractedJson = response.body
          .replaceAll('<?xml version="1.0" encoding="utf-8"?>', "")
          .replaceAll("<string xmlns=\"http://tempuri.org/\">", "")
          .replaceAll("</string>", "");

      print(" Extracted JSON: $extractedJson");

      final data = json.decode(extractedJson);

      print("Decoded JSON:");
      print(data);
      notificationList.removeWhere(
              (element) => element.notificationId.toString() == notificationId);

      notifyListeners();
    } catch (e) {
      print("DELETE ERROR: $e");
    }
  }

  Future<void> readNotification(String notificationId) async {
    final url =
        "http://mydoctor.versatileitsolution.com/webpanelapi/service.asmx/Read_Notification?NId=$notificationId";

    print("READ API URL: $url");

    try {
      final response = await http.get(Uri.parse(url));
      print(" RAW Read API Response: ${response.body}");

      final extractedJson = response.body
          .replaceAll('<?xml version="1.0" encoding="utf-8"?>', "")
          .replaceAll("<string xmlns=\"http://tempuri.org/\">", "")
          .replaceAll("</string>", "");

      print("Extracted JSON: $extractedJson");
      final data = json.decode(extractedJson);
      if (data["Status"] == "True") {
        for (var n in notificationList) {
          if (n.notificationId.toString() == notificationId) {
            n.isRead = true;
            break;
          }
        }
        notifyListeners();
      }
    } catch (e) {
      print("READ ERROR: $e");
    }
  }

  Future<bool> deleteDoctorUnavailableSchedule({
    required String transId,
    required String deleteRemarks,
    required String scheduleId,
    required String unavailDate,
  }) async {
    try {
      final lid = await AppCache().getLId();
      final url =
          "http://mydoctor.versatileitsolution.com/webpanelapi/service.asmx/DeleteDoctorWiseUnAvailableScheduleNew"
          "?TransId=$transId&DeleteRemarks=$deleteRemarks&LID=$lid&ScheduleID=$scheduleId&UnAvailDate=$unavailDate";

      print(" DELETE API URL:");
      print(url);

      final response = await http.get(Uri.parse(url));

      print("🟠 API Status Code: ${response.statusCode}");
      print("🟣 RAW API RESPONSE (XML):");
      print(response.body);

      if (response.statusCode == 200) {
        String raw = response.body;
        String jsonString = raw
            .replaceAll('<?xml version="1.0" encoding="utf-8"?>', '')
            .replaceAll('<string xmlns="http://tempuri.org/">', '')
            .replaceAll('</string>', '')
            .trim();

        print("Extracted JSON String:");
        print(jsonString);

        final jsonData = json.decode(jsonString);

        print("Parsed JSON Data:");
        print(jsonData);

        final status = jsonData["ResponseData"][0]["Status"];
        print("Status Found: $status");

        return status == "True";
      } else {
        print("❌ API FAILED → Status code is not 200");
        return false;
      }
    } catch (e) {
      print("❌ Delete API Error: $e");
      return false;
    }
  }

  List<FacilitiesTransactionModel> facilitiesTransactionList = [];

  Future<void> fetchFacilitiesdata({
    String? fromDate,
    String? toDate,
  }) async {
    try {
      isLoading = true;
      final hospitalId = await AppCache().getHospitalId();
      final url = Uri.parse(
          "http://mydoctor.versatileitsolution.com/webpanelapi/service.asmx/Load_OtherFacilityTransactionMultiDetail"
              "?AppType=H"
              "&HospitalId=$hospitalId"
              "&FacilityType="
              "&SearchByValue="
              "&SearchByPatientName_Id="
              "&SearchByCity_PinCode="
              "&SearchByStateIds="
              "&PaymentFromDate=${fromDate ?? ''}"
              "&PaymentToDate=${toDate ?? ''}"
      );
      print("Facilities Transaction URL : $url");

      final response = await http.get(url);
      print("Response Status Code: ${response.statusCode}");

      if (response.statusCode == 200) {
        final xmlBody = response.body;
        final startIndex = xmlBody.indexOf('{');
        final endIndex = xmlBody.lastIndexOf('}');

        if (startIndex == -1 || endIndex == -1) {
          print("Raw Response Body:\n${response.body}");
          throw Exception(
              "Invalid response format: JSON start/end markers not found.");
        }

        final jsonString = xmlBody.substring(startIndex, endIndex + 1);
        if (kDebugMode) {
          print("Extracted JSON String:\n$jsonString");
        }
        final dynamic decodedData = json.decode(jsonString);
        if (decodedData is List) {
          facilitiesTransactionList = decodedData
              .map((e) =>
              FacilitiesTransactionModel.fromJson(e as Map<String, dynamic>))
              .toList();
        }
        else if (decodedData is Map && decodedData.containsKey(
            'Load_OtherFacilityTransactionMultiDetailResult')) {
          final List dataList = decodedData['Load_OtherFacilityTransactionMultiDetailResult'] as List;
          facilitiesTransactionList = dataList
              .map((e) =>
              FacilitiesTransactionModel.fromJson(e as Map<String, dynamic>))
              .toList();
        }
        else if (decodedData is Map && decodedData.containsKey('Data')) {
          final List dataList = decodedData['Data'] as List;
          facilitiesTransactionList = dataList
              .map((e) =>
              FacilitiesTransactionModel.fromJson(e as Map<String, dynamic>))
              .toList();
        }
        else {
          facilitiesTransactionList = [];
        }


        if (kDebugMode) {
          print("Transactions Loaded: ${facilitiesTransactionList.length}");
          if (facilitiesTransactionList.isNotEmpty) {
            print("First Transaction Patient: ${facilitiesTransactionList.first
                .patientName}");
            print("Facility: ${facilitiesTransactionList.first.facilityName}");
            print("Amount Paid: ${facilitiesTransactionList.first.netFee}");
          }
        }
      } else {
        facilitiesTransactionList = [];
        if (kDebugMode) {
          print("API Error: HTTP ${response.statusCode}");
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Exception while fetching facilities transactions: $e");
      }
      facilitiesTransactionList = [];
    } finally {
      isLoading = false;
    }
  }

  List<OPDDetailModel> opdList = [];


  Future<void> fetchCurrentOPDDetails() async {
    isLoading = true;
    notifyListeners();

    final hospitalId = await AppCache().getHospitalId();

    try {
      final url =
          "http://mydoctor.versatileitsolution.com/webpanelapi/service.asmx/Load_CurrentOPDDetailAdminHospitalPanel?AppType=H&HospitalId=$hospitalId";
      print("API URL → $url");
      final response = await http.get(Uri.parse(url));
      print("Raw Response Body → ${response.body}");
      final document = xml.XmlDocument.parse(response.body);
      final jsonString = document.rootElement.text.trim();

      print(" Extracted JSON String → $jsonString");
      final data = json.decode(jsonString);

      print("Final Parsed JSON → $data");
      final list = data["Data"] ?? [];

      print("OPD Data List Length → ${list.length}");

      opdList = list.map<OPDDetailModel>((e) {
        print(" Mapping item → $e");
        return OPDDetailModel.fromJson(e);
      }).toList();

      print("📌 Total Items Parsed → ${opdList.length}");

    } catch (e) {
      print("❌ ERROR in fetchCurrentOPDDetails: $e");
      opdList = [];
    }

    isLoading = false;
    notifyListeners();
  }





}
