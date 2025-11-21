import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:fluttertoast/fluttertoast.dart';
import 'package:network_info_plus/network_info_plus.dart';
import 'package:intl/intl.dart';
import '../constants/api_urls.dart';
import '../constants/app_cache.dart';
import '../model/HospitalModel.dart';
import '../model/user_model.dart';
import 'package:xml/xml.dart' as xml;

class LoginProvider extends ChangeNotifier {
  bool isLoading = false;
  String? errorMessage;
  Future<String> _getIpAddress() async {
    try {
      final info = NetworkInfo();
      final ip = await info.getWifiIP();
      debugPrint("Device IP Address => ${ip ?? '0.0.0.0'}");
      return ip ?? "0.0.0.0";
    } catch (e) {
      debugPrint(" Error fetching IP Address: $e");
      return "0.0.0.0";
    }
  }

  Future<bool> loginUser({
    required BuildContext context,
    required String username,
    required String password,
    required String firebaseId,
  }) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    final ipAddress = await _getIpAddress();

    debugPrint("\n===== LOGIN API CALLED =====");
    debugPrint("Request URL => ${ApiUrls.loginUrl}");
    debugPrint("Request Params => ");
    debugPrint("UserName: $username");
    debugPrint("Password: $password");
    debugPrint("IPAdrs: $ipAddress");
    debugPrint("FirebaseId: $firebaseId");

    try {
      final response = await http.post(
        Uri.parse(ApiUrls.loginUrl),
        body: {
          "UserName": username,
          "Password": password,
          "IPAdrs": ipAddress,
          "FirebaseId": firebaseId,
        },
      );

      debugPrint("Raw Response => ${response.body}");

      if (response.statusCode == 200) {
        final xmlResponse = response.body;
        final start = xmlResponse.indexOf('{');
        final end = xmlResponse.lastIndexOf('}') + 1;
        final jsonString = xmlResponse.substring(start, end);

        debugPrint("Extracted JSON => $jsonString");

        final Map<String, dynamic> jsonData = json.decode(jsonString);
        final dataArray = jsonData['Data'] as List<dynamic>;
        final user = dataArray.first;

        debugPrint("✅ Parsed User Data => $user");

        if (user['Status'] == 'T') {
          // --- Save values into SharedPreferences via AppCache ---
          await AppCache().checkInit();

          // Save login boolean
          await AppCache().setLoggedIn();

          // Save the returned fields safely (convert to strings)
          if (user.containsKey('LId')) {
            await AppCache().setLId(user['LId'].toString());
          }
          if (user.containsKey('HospitalCode')) {
            await AppCache().setHospitalCode(user['HospitalCode'].toString());
          }
          if (user.containsKey('HospitalId')) {
            await AppCache().setHospitalId(user['HospitalId'].toString());
          }
          if (user.containsKey('HUserId')) {
            await AppCache().setHUserId(user['HUserId'].toString());
          }

          // optionally save username/email/mobile if present
          if (user.containsKey('UserName')) {
            await AppCache().setUserName(user['UserName'].toString());
          } else {
            // save the username used to login
            await AppCache().setUserName(username);
          }

          Fluttertoast.showToast(msg: "Login Successful ✅");
          debugPrint("LOGIN SUCCESS: ${user['Message']}");

          isLoading = false;
          notifyListeners();
          return true;
        } else {
          errorMessage = user['Message'] ?? "Login failed ❌";
          debugPrint("LOGIN FAILED: $errorMessage");
          await _showDialog(context, "Login Failed", errorMessage!);
        }
      } else {
        errorMessage = "Server Error: ${response.statusCode}";
        debugPrint("SERVER ERROR => ${response.statusCode}");
        await _showDialog(context, "Server Error", errorMessage!);
      }
    } catch (e) {
      errorMessage = "Something went wrong: $e";
      debugPrint("LOGIN EXCEPTION => $e");
      await _showDialog(context, "Error", errorMessage!);
    }

    isLoading = false;
    notifyListeners();
    debugPrint("===== LOGIN API COMPLETED =====\n");
    return false;
  }

  Future<bool> forgotPassword({
    required BuildContext context,
    required String username,
    required String hospitalCode,
  }) async {
    isLoading = true;
    notifyListeners();

    final ipAddress = await _getIpAddress();

    debugPrint("\n===== FORGOT PASSWORD API CALLED =====");
    debugPrint("Request URL => ${ApiUrls.forgotPasswordHospitalUrl}");
    debugPrint("Request Params => ");
    debugPrint(" UserName: $username");
    debugPrint(" HospitalCode: $hospitalCode");
    debugPrint(" IpAddress: $ipAddress");

    try {
      final response = await http.post(
        Uri.parse(ApiUrls.forgotPasswordHospitalUrl),
        body: {
          "AppType": "H",
          "UserName": username,
          "HospitalCode": hospitalCode,
          "IpAddress": ipAddress,
        },
      );

      debugPrint("Raw Response => ${response.body}");

      if (response.statusCode == 200) {
        final xmlResponse = response.body;
        final start = xmlResponse.indexOf('{');
        final end = xmlResponse.lastIndexOf('}') + 1;
        final jsonString = xmlResponse.substring(start, end);

        debugPrint("Extracted JSON => $jsonString");

        final Map<String, dynamic> jsonData = json.decode(jsonString);
        final dataArray = jsonData['Data'] as List<dynamic>;
        final data = dataArray.first;

        debugPrint("Parsed Response Data => $data");

        if (data['Status'] == 'T') {
          Fluttertoast.showToast(msg: data['Message']);
          debugPrint("FORGOT PASSWORD SUCCESS: ${data['Message']}");
          await _showDialog(context, "Success", data['Message']);
          isLoading = false;
          notifyListeners();
          return true;
        } else {
          errorMessage = data['Message'];
          debugPrint("FORGOT PASSWORD FAILED: $errorMessage");
          await _showDialog(context, "Failed", errorMessage!);
        }
      } else {
        errorMessage = "Server error: ${response.statusCode}";
        debugPrint("SERVER ERROR => ${response.statusCode}");
      }
    } catch (e) {
      errorMessage = "Something went wrong: $e";
      debugPrint("FORGOT PASSWORD EXCEPTION => $e");
      await _showDialog(context, "Error", errorMessage!);
    }

    isLoading = false;
    notifyListeners();
    debugPrint("===== FORGOT PASSWORD API COMPLETED =====\n");
    return false;
  }

  Future<void> _showDialog(
      BuildContext context, String title, String message) async {
    await showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  Future<ViewProfileDetailsModel?> fetchHospitalDetails() async {
    try {
      // ✅ Build full URL using your constants

      final hospitalCode = await AppCache().getHospitalCode();

      final url = Uri.parse(
          "${ApiUrls.viewProfileDetailsUrl}?SearchByHospitalName_Code_Area=$hospitalCode");

      debugPrint("🌐 Fetching hospital details from: $url");

      final response = await http.get(url);

      debugPrint("📩 Raw Response: ${response.body}");

      if (response.statusCode == 200) {
        // ✅ The response comes as XML containing a JSON string
        // So we need to extract JSON part from it
        final xmlResponse = response.body;

        // Find JSON substring inside XML
        final startIndex = xmlResponse.indexOf('{');
        final endIndex = xmlResponse.lastIndexOf('}') + 1;

        if (startIndex == -1 || endIndex == -1) {
          debugPrint("❌ JSON not found inside XML response");
          return null;
        }

        // Extract the JSON substring
        final jsonString = xmlResponse.substring(startIndex, endIndex);
        debugPrint("🧩 Extracted JSON: $jsonString");

        final decoded = jsonDecode(jsonString);

        // ✅ Access “Data” array safely
        if (decoded["Data"] is List && decoded["Data"].isNotEmpty) {
          return ViewProfileDetailsModel.fromJson(decoded["Data"][0]);
        } else {
          debugPrint("⚠️ Data array empty or not found");
        }
      } else {
        debugPrint("❌ Server error: ${response.statusCode}");
      }
    } catch (e) {
      debugPrint("❌ Exception while fetching hospital details: $e");
    }
    return null;
  }

  Future<ViewGetEditProfileDetailsModel?> fetchEditViewDetails() async {
    try {
      // ✅ Get hospital ID from cache safely
      final String? hospitalId = await AppCache().getHospitalId();

      if (hospitalId == null || hospitalId.isEmpty) {
        debugPrint("❌ Hospital ID not found in cache");
        return null;
      }

      // ✅ Build API URL
      final Uri url = Uri.parse(
        "${ApiUrls.hospitalDetailsUrl}?SearchByHospitalID=$hospitalId",
      );

      debugPrint("🌐 Fetching Edit/View Details => $url");

      final response = await http.get(url);
      debugPrint("📩 Raw Response: ${response.body}");

      if (response.statusCode == 200) {
        final xmlResponse = response.body;

        // ✅ Extract JSON part from XML
        final int startIndex = xmlResponse.indexOf('{');
        final int endIndex = xmlResponse.lastIndexOf('}') + 1;

        if (startIndex == -1 || endIndex == -1) {
          debugPrint("❌ JSON not found inside XML response");
          return null;
        }

        final String jsonString = xmlResponse.substring(startIndex, endIndex);
        debugPrint("🧩 Extracted JSON => $jsonString");

        final Map<String, dynamic> decoded = jsonDecode(jsonString);

        // ✅ Parse “Data” safely
        if (decoded.containsKey("Data") &&
            decoded["Data"] is List &&
            decoded["Data"].isNotEmpty) {
          debugPrint("✅ Parsed successfully");
          return ViewGetEditProfileDetailsModel.fromJson(decoded["Data"][0]);
        } else {
          debugPrint("⚠️ No data found in JSON");
        }
      } else {
        debugPrint("❌ Server Error: ${response.statusCode}");
      }
    } catch (e) {
      debugPrint("❌ Exception while fetching details: $e");
    }
    return null;
  }

  Future<bool> changeHospitalPassword({
    required BuildContext context,
    required String oldPassword,
    required String newPassword,
  }) async {
    try {
      isLoading = true;
      notifyListeners();

      // ✅ Get HUserId & LId from AppCache
      final hUserId = await AppCache().getHUserId();
      final lId = await AppCache().getLId();

      debugPrint("\n===== CHANGE PASSWORD API CALLED =====");
      debugPrint("URL => ${ApiUrls.changePasswordUrl}");
      debugPrint("HUserId: $hUserId, LId: $lId");
      debugPrint("OldPassword: $oldPassword, NewPassword: $newPassword");

      final uri = Uri.parse(
        "${ApiUrls.changePasswordUrl}?HUserId=$hUserId&OldPassword=$oldPassword&NewPassword=$newPassword&LId=$lId",
      );

      final response = await http.get(uri);
      debugPrint("Raw Response => ${response.body}");

      if (response.statusCode == 200) {
        final xmlResponse = response.body;
        final start = xmlResponse.indexOf('{');
        final end = xmlResponse.lastIndexOf('}') + 1;
        final jsonString = xmlResponse.substring(start, end);
        debugPrint("🧩 Extracted JSON => $jsonString");

        final Map<String, dynamic> jsonData = json.decode(jsonString);
        final List<dynamic> responseData = jsonData['ResponseData'] ?? [];
        final status = responseData.first['Status'].toString().toLowerCase();
        final message = responseData.first['Message'].toString();

        if (status == "true") {
          Fluttertoast.showToast(msg: "Password Changed Successfully ✅");
          debugPrint("✅ CHANGE PASSWORD SUCCESS: $message");
          return true;
        } else {
          Fluttertoast.showToast(msg: message);
          debugPrint("❌ CHANGE PASSWORD FAILED: $message");
          return false;
        }
      } else {
        Fluttertoast.showToast(msg: "Server Error ${response.statusCode}");
        debugPrint("SERVER ERROR: ${response.statusCode}");
        return false;
      }
    } catch (e) {
      Fluttertoast.showToast(msg: "Error: $e");
      debugPrint("EXCEPTION: $e");
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<List<SpecializationModel>> fetchSpecializationList() async {
    List<SpecializationModel> list = [];

    try {
      final Uri url = Uri.parse(
        "${ApiUrls.specializationUrl}?SearchBySpecialityIDorName=",
      );

      debugPrint("🌐 Fetching specialization list => $url");

      final response = await http.get(url);
      debugPrint("📩 Raw Response: ${response.body}");

      if (response.statusCode == 200) {
        final xmlResponse = response.body;

        final int startIndex = xmlResponse.indexOf('{');
        final int endIndex = xmlResponse.lastIndexOf('}') + 1;

        if (startIndex == -1 || endIndex == -1) {
          debugPrint("❌ JSON not found inside XML");
          return list;
        }

        final String jsonString = xmlResponse.substring(startIndex, endIndex);
        final Map<String, dynamic> decoded = jsonDecode(jsonString);

        if (decoded.containsKey("Data") &&
            decoded["Data"] is List &&
            decoded["Data"].isNotEmpty) {
          list = decoded["Data"]
              .map<SpecializationModel>((j) => SpecializationModel.fromJson(j))
              .toList();

          return list;
        }
      }
    } catch (e) {
      debugPrint("❌ Error fetching specialization list: $e");
    }

    return list;
  }

  Future<List<ScheduleListModel>> fetchScheduleList() async {
    List<ScheduleListModel> list = [];

    try {
      final Uri url = Uri.parse(
        "${ApiUrls.scheduleUrl}?SearchByScheduleName_Id=&SearchByStatus=1",
      );

      debugPrint("🌐 Fetching schedule list => $url");

      final response = await http.get(url);
      debugPrint("📩 Raw Response: ${response.body}");

      if (response.statusCode == 200) {
        final xmlResponse = response.body;

        final int startIndex = xmlResponse.indexOf('{');
        final int endIndex = xmlResponse.lastIndexOf('}') + 1;

        if (startIndex == -1 || endIndex == -1) {
          debugPrint("❌ JSON not found inside XML");
          return list;
        }

        final String jsonString = xmlResponse.substring(startIndex, endIndex);
        final Map<String, dynamic> decoded = jsonDecode(jsonString);

        if (decoded.containsKey("Data") &&
            decoded["Data"] is List &&
            decoded["Data"].isNotEmpty) {
          list = decoded["Data"]
              .map<ScheduleListModel>((j) => ScheduleListModel.fromJson(j))
              .toList();
        }
      }
    } catch (e) {
      debugPrint("❌ Error fetching schedule list: $e");
    }

    return list;
  }

  Future<int?> addNewSpecialization({
    required String specialityName,
  }) async {
    try {
      final ip = await _getIpAddress();
      final logId = await AppCache().getLId();
      final hospitalName = await AppCache().getHospitalCode() ?? "";

      final now = DateTime.now();
      final formatted =
          "${now.day}-${now.month}-${now.year} ${now.hour}:${now.minute}";
      final remarks = "Added by $hospitalName $formatted";

      final Uri url = Uri.parse(ApiUrls.addNewSpecializationUrl);

      debugPrint("ADD NEW SPECIALIZATION URL => $url");

      final response = await http.post(
        url,
        body: {
          "SpecialityName": specialityName,
          "Remarks": remarks,
          "LogID": logId.toString(),
          "IPAdrs": ip,
        },
      );

      debugPrint("ADD NEW SPECIALIZATION RAW => ${response.body}");

      if (response.statusCode == 200) {
        final xml = response.body;

        final start = xml.indexOf('{');
        final end = xml.lastIndexOf('}') + 1;
        final jsonString = xml.substring(start, end);

        final jsonData = json.decode(jsonString);
        final list = jsonData["Data"] as List<dynamic>;

        if (list.isNotEmpty) {
          final item = list.first;

          /// CASE 1: Successfully created new specialization
          if (item["Status"] == "T") {
            return int.tryParse(item["SpecialityId"].toString());
          }

          /// CASE 2: Already Exists → Take its `PrimaryVal`
          if (item["Status"] == "F" &&
              item["Message"] == "Record Already Exists!!!") {
            return int.tryParse(item["PrimaryVal"].toString());
          }
        }
      }
    } catch (e) {
      debugPrint("ADD SPECIALIZATION ERROR: $e");
    }

    return null;
  }

  Future<int?> addEditSchedule({
    required String scheduleName,
  }) async {
    try {
      final ip = await _getIpAddress();
      final logId = await AppCache().getLId();
      final hospitalName = await AppCache().getHospitalCode() ?? "";

      final now = DateTime.now();
      final formatted =
          "${now.day}-${now.month}-${now.year} ${now.hour}:${now.minute}";
      final remarks = "Added by $hospitalName $formatted";

      final Uri url = Uri.parse(ApiUrls.addEditScheduleUrl);

      debugPrint("ADD EDIT SCHEDULE URL => $url");

      final response = await http.post(
        url,
        body: {
          "OperationType": "A",
          "EditRemarks": "",
          "PrimaryClmVal": "",
          "ScheduleName": scheduleName,
          "Remarks": remarks,
          "IsActive": "1",
          "LID": logId.toString(),
          "Type": "Y",
          "AlertMessage": "",
        },
      );

      debugPrint("ADD EDIT SCHEDULE RAW => ${response.body}");

      if (response.statusCode == 200) {
        final xml = response.body;

        final start = xml.indexOf('{');
        final end = xml.lastIndexOf('}') + 1;
        final jsonString = xml.substring(start, end);

        final jsonData = json.decode(jsonString);
        final list = jsonData["Data"] as List<dynamic>;

        if (list.isNotEmpty) {
          final item = list.first;

          /// CASE 1: Successfully created schedule
          if (item["Status"] == "T") {
            return int.tryParse(item["ScheduleID"].toString());
          }

          /// CASE 2: Already Exists → return PrimaryVal
          if (item["Status"] == "F" &&
              item["Message"] == "Record Already Exists!!!") {
            return int.tryParse(item["PrimaryVal"].toString());
          }
        }
      }
    } catch (e) {
      debugPrint("ADD EDIT SCHEDULE ERROR: $e");
    }

    return null;
  }

  Future<bool> addNewDoctor({
    required String doctorName,
    required String contact,
    required String qualification,
    required String fees,
    required String visitType,
    required String specialityId,
    required String scheduleIds,
    required String hospitalId,
    required String remark,
    required String bookingDays,
    required String photoImagePath,
    required String seqNo, // <-- NEW
  }) async {
    try {
      final ip = await _getIpAddress();
      final logId = await AppCache().getLId();

      final Uri url = Uri.parse(ApiUrls.addNewDoctorUrl);

      final response = await http.post(
        url,
        body: {
          "DoctorName": doctorName,
          "Address": "",
          "City": "",
          "Pincode": "0",
          "StateId": "0",
          "MobileNo": contact,
          "MailId": "",
          "VisitType": visitType,
          "HospitalId": hospitalId,
          "SpecialityId": specialityId,
          "Qualification": qualification,
          "PhotoImage": photoImagePath,
          "OPDTiming": "",
          "Fees": fees,
          "LogID": logId.toString(),
          "IPAdrs": ip,
          "ScheduleIds": scheduleIds,
          "VisitorRemarks": remark,
          "BookingDays": bookingDays,
          "SeqNo": seqNo, // <-- NEW FIELD (same name as TextField)
        },
      );

      if (response.statusCode == 200) {
        final xml = response.body;

        final start = xml.indexOf('{');
        final end = xml.lastIndexOf('}') + 1;
        final jsonString = xml.substring(start, end);

        final jsonData = json.decode(jsonString);

        final arr = jsonData["AddEditResponse"] as List<dynamic>;
        final item = arr.first;

        if (item["Status"] == "T") {
          return true;
        }
      }
    } catch (_) {}

    return false;
  }

  Future<String?> getNextSeqNo() async {
    final hospitalCode = await AppCache().getHospitalCode();
    try {
      final Uri url = Uri.parse(
          "${ApiUrls.modifyGet_NextSeqNo}?HospitalCode=$hospitalCode");
      debugPrint("GET NEXT SEQ NO URL => $url");

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final body = response.body;

        // Parse as JSON object
        final Map<String, dynamic> jsonMap = json.decode(body);

        // Access Data list
        if (jsonMap.containsKey('Data')) {
          final dataList = jsonMap['Data'] as List<dynamic>;
          if (dataList.isNotEmpty) {
            return dataList.first['MaxSeqNo'].toString();
          }
        }
      }
    } catch (e) {
      debugPrint("GET NEXT SEQ NO ERROR: $e");
    }

    return null;
  }

  Future<Map<String, String>?> uploadDoctorImage(File imageFile) async {
    final url = Uri.parse(
        "http://mydoctor.versatileitsolution.com/webpanelapi/service.asmx/UploadDoctorImage");

    final request = http.MultipartRequest("POST", url);

    request.files
        .add(await http.MultipartFile.fromPath("File", imageFile.path));

    request.fields["FileName"] = "img_name";

    final response = await request.send();
    final result = await response.stream.bytesToString();

    print("UPLOAD RESPONSE: $result");

    try {
      final json = jsonDecode(result);
      if (json["Status"] == "True") {
        final data = json["Data"][0];

        return {
          "ImagePath": data["ImagePath"],
          "ImageFullPath": data["ImageFullPath"],
        };
      }
    } catch (e) {
      print("UPLOAD ERROR: $e");
    }

    return null;
  }

  List<DocListingModel> doctorList = [];

  Future<void> loadDoctorList() async {
    doctorList = await fetchDocListingList();
    notifyListeners();
  }

  // Tumhara already given API function
  Future<List<DocListingModel>> fetchDocListingList() async {
    List<DocListingModel> list = [];
    final hospitalCode = await AppCache().getHospitalCode();

    try {
      final Uri url = Uri.parse(
        "${ApiUrls.doctorDetailsUrl}"
        "?SearchByDoctorName_Speciality=&SearchByHospitalCode=$hospitalCode",
      );

      debugPrint("🌐 Fetching Doctors => $url");

      final response = await http.get(url);

      if (response.statusCode != 200) return list;

      final xml = response.body;

      final start = xml.indexOf('{');
      final end = xml.lastIndexOf('}') + 1;

      if (start == -1 || end == -1) return list;

      final jsonString = xml.substring(start, end);
      final decoded = jsonDecode(jsonString);

      if (decoded["Data"] is List) {
        list = decoded["Data"]
            .map<DocListingModel>((j) => DocListingModel.fromJson(j))
            .toList();
      }
    } catch (e) {
      debugPrint("❌ fetchDocListingList Error: $e");
    }

    return list;
  }

  Future<DocDetailsIdModel?> fetchDocDetailsIdList(String doctorCode) async {
    List<DocDetailsIdModel> list = [];
    final hospitalCode = await AppCache().getHospitalCode();

    try {
      final Uri url = Uri.parse(
        "${ApiUrls.doctorDetailsUrl}"
        "?SearchByDoctorName_Speciality=$doctorCode"
        "&SearchByHospitalCode=$hospitalCode",
      );

      debugPrint("🌐 Fetching Doctor Details => $url");

      final response = await http.get(url);

      if (response.statusCode != 200) return null;

      final xml = response.body;

      final start = xml.indexOf('{');
      final end = xml.lastIndexOf('}') + 1;

      if (start == -1 || end == -1) return null;

      final jsonString = xml.substring(start, end);
      final decoded = jsonDecode(jsonString);

      if (decoded["Data"] is List && decoded["Data"].isNotEmpty) {
        return DocDetailsIdModel.fromJson(decoded["Data"][0]);
      }
    } catch (e) {
      debugPrint("❌ fetchDocDetailsIdList Error: $e");
    }

    return null;
  }

  Future<Map<String, dynamic>?> saveDoctorUnAvailableSchedule({
    required BuildContext context,
    required String doctorID,
    required List<String> scheduleIds,
    required List<String> unAvailDates,
  }) async {
    try {
      final lId = await AppCache().getLId();

      final String scheduleIdsParam = scheduleIds.join(';');

      final String datesParam = unAvailDates.map((dateStr) {
        final tempDate = DateTime.parse(dateStr);
        return '"${DateFormat("dd-MMM-yyyy").format(tempDate)}"';
      }).join(';');

      final Map<String, String> body = {
        "OperationType": "A",
        "EditRemarks": "",
        "PrimaryColumn": "",
        "DoctorID": doctorID,
        "ScheduleIds": scheduleIdsParam,
        "LID": lId.toString(),
        "UnAvailDate": datesParam,
      };

      final Uri url = Uri.parse(ApiUrls.addEditDoctorUnavailableUrl);
      debugPrint("Request Params => $body");

      final response = await http.post(url, body: body);
      debugPrint("Response Code: ${response.statusCode}");
      debugPrint("Response Body: ${response.body}");

      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.body);
        final jsonString = document.rootElement.text;

        final Map<String, dynamic> jsonMap = json.decode(jsonString);

        if (jsonMap.containsKey('Data') && jsonMap['Data'] is List) {
          final dataList = jsonMap['Data'] as List<dynamic>;
          if (dataList.isNotEmpty) {
            final data = dataList.first;
            final status = data['Status'].toString().toUpperCase();

            // Popup dialog
            await showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: Text(status == "T" ? "Success" : "Error"),
                content: Text(data['Message'] ?? ""),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text("OK"),
                  ),
                ],
              ),
            );

            if (status == "T" || status == "TRUE") {
              return {
                "message": data['Message'],
                "transId": data['TransId'],
              };
            } else {
              debugPrint("❌ API returned false status: ${data['Message']}");
            }
          }
        } else {
          debugPrint("❌ Data key missing in API response");
        }
      } else {
        debugPrint("❌ HTTP error: ${response.statusCode}");
        // Optional: show HTTP error popup
        await showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text("Error"),
            content: Text("HTTP Error: ${response.statusCode}"),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("OK"),
              ),
            ],
          ),
        );
      }
    } catch (e) {
      debugPrint("❌ ERROR in saveDoctorUnAvailableSchedule: $e");
      await showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text("Exception"),
          content: Text(e.toString()),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("OK"),
            ),
          ],
        ),
      );
    }

    return null;
  }

  Future<Map<String, dynamic>?> DeleteDoctor({
    required BuildContext context,
    required String doctorID,
  }) async {
    try {
      final lId = await AppCache().getLId();

      final Map<String, String> body = {
        "DoctorID": doctorID,
        "DeleteRemark": "Delete Doctor",
        "LID": lId.toString(),
      };

      final Uri url = Uri.parse(ApiUrls.deleteDoctorUrl);
      debugPrint("Request Params => $body");

      final response = await http.post(url, body: body);
      debugPrint("Response Code: ${response.statusCode}");
      debugPrint("Response Body: ${response.body}");

      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.body);
        final jsonString = document.rootElement.text;

        final Map<String, dynamic> jsonMap = json.decode(jsonString);

        if (jsonMap.containsKey('Data') && jsonMap['Data'] is List) {
          final dataList = jsonMap['Data'] as List<dynamic>;
          if (dataList.isNotEmpty) {
            final data = dataList.first;
            final status = data['Status'].toString().toUpperCase();

            // Popup dialog
            await showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: Text(status == "T" ? "Success" : "Error"),
                content: Text(data['Message'] ?? ""),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text("OK"),
                  ),
                ],
              ),
            );

            if (status == "T" || status == "TRUE") {
              return {
                "message": data['Message'],
                "transId": data['TransId'],
              };
            } else {
              debugPrint("❌ API returned false status: ${data['Message']}");
            }
          }
        } else {
          debugPrint("❌ Data key missing in API response");
        }
      } else {
        debugPrint("❌ HTTP error: ${response.statusCode}");
        // Optional: show HTTP error popup
        await showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text("Error"),
            content: Text("HTTP Error: ${response.statusCode}"),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("OK"),
              ),
            ],
          ),
        );
      }
    } catch (e) {
      debugPrint("❌ ERROR in saveDoctorUnAvailableSchedule: $e");
      await showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text("Exception"),
          content: Text(e.toString()),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("OK"),
            ),
          ],
        ),
      );
    }

    return null;
  }

  Future<DocDetailsIdModel?> fetcLoadDoctotForEdit(String doctorId) async {
    List<DocDetailsIdModel> list = [];


    try {
      final Uri url = Uri.parse(
        "${ApiUrls.doctorDetailsUrl}"
            "?DoctorID=$doctorId"
      );

      debugPrint("🌐 Fetching Doctor Edit Details => $url");

      final response = await http.get(url);

      if (response.statusCode != 200) return null;

      final xml = response.body;

      final start = xml.indexOf('{');
      final end = xml.lastIndexOf('}') + 1;

      if (start == -1 || end == -1) return null;

      final jsonString = xml.substring(start, end);
      final decoded = jsonDecode(jsonString);

      if (decoded["Data"] is List && decoded["Data"].isNotEmpty) {
        return DocDetailsIdModel.fromJson(decoded["Data"][0]);
      }
    } catch (e) {
      debugPrint("❌ fetchDocDetailsIdList Error: $e");
    }

    return null;
  }
}
