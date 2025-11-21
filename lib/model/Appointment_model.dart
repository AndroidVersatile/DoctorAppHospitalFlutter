import 'dart:convert';
class AppointmentListModel {
  final String appointmentId;
  final String queueNo;
  final String patientRegId;
  final String patientID;
  final String patientName;
  final String fatherName;
  final String age;
  final String address;
  final String city;
  final String pincode;
  final String stateName;
  final String gender;
  final String mobileNo;
  final String mailId;
  final String bookingDateTime;
  final String apptFor;
  final String apptDateTime;
  final String dispApptDate;
  final String doctorId;
  final String doctorName;
  final String hospitalId;
  final String hospitalName;
  final String dSId;
  final String schedule;
  final String isPaid;
  final String dispIsPaid;
  final String transactionNo;
  final String genOPDSlip;
  final String dispGenOPDSlipDateTime;
  final String paymode;
  final String payprefix;
  final String opdFee;
  final String labFee;
  final String discPer;
  final String discount;
  final String netFee;
  final String apprvRejStatus;
  final String status;
  final String apprvRejDate;
  final String dispApprvRejDate;
  final String apprvRejRemarks;
  final String appRejButtonDisp;
  final String firebaseID;
  final String internetHandleCharge;
  final String cashbackAmt;
  final String walletAmount;
  final String finalPayableAmount;
  final String regPatientName;

  AppointmentListModel({
    required this.appointmentId,
    required this.queueNo,
    required this.patientRegId,
    required this.patientID,
    required this.patientName,
    required this.fatherName,
    required this.age,
    required this.address,
    required this.city,
    required this.pincode,
    required this.stateName,
    required this.gender,
    required this.mobileNo,
    required this.mailId,
    required this.bookingDateTime,
    required this.apptFor,
    required this.apptDateTime,
    required this.dispApptDate,
    required this.doctorId,
    required this.doctorName,
    required this.hospitalId,
    required this.hospitalName,
    required this.dSId,
    required this.schedule,
    required this.isPaid,
    required this.dispIsPaid,
    required this.transactionNo,
    required this.genOPDSlip,
    required this.dispGenOPDSlipDateTime,
    required this.paymode,
    required this.payprefix,
    required this.opdFee,
    required this.labFee,
    required this.discPer,
    required this.discount,
    required this.netFee,
    required this.apprvRejStatus,
    required this.status,
    required this.apprvRejDate,
    required this.dispApprvRejDate,
    required this.apprvRejRemarks,
    required this.appRejButtonDisp,
    required this.firebaseID,
    required this.internetHandleCharge,
    required this.cashbackAmt,
    required this.walletAmount,
    required this.finalPayableAmount,
    required this.regPatientName,
  });
  factory AppointmentListModel.fromJson(Map<String, dynamic> json) {
    return AppointmentListModel(
      appointmentId: json['AppointmentId'] ?? '',
      queueNo: json['QueueNo'] ?? '',
      patientRegId: json['PatientRegId'] ?? '',
      patientID: json['PatientID'] ?? '',
      patientName: json['PatientName'] ?? '',
      fatherName: json['FatherName'] ?? '',
      age: json['Age'] ?? '',
      address: json['Address'] ?? '',
      city: json['City'] ?? '',
      pincode: json['Pincode'] ?? '',
      stateName: json['StateName'] ?? '',
      gender: json['Gender'] ?? '',
      mobileNo: json['MobileNo'] ?? '',
      mailId: json['MailId'] ?? '',
      bookingDateTime: json['BookingDateTime'] ?? '',
      apptFor: json['ApptFor'] ?? '',
      apptDateTime: json['ApptDateTime'] ?? '',
      dispApptDate: json['DispApptDate'] ?? '',
      doctorId: json['DoctorId'] ?? '',
      doctorName: json['DoctorName'] ?? '',
      hospitalId: json['HospitalId'] ?? '',
      hospitalName: json['HospitalName'] ?? '',
      dSId: json['DSId'] ?? '',
      schedule: json['Schedule'] ?? '',
      isPaid: json['IsPaid'] ?? '',
      dispIsPaid: json['DispIsPaid'] ?? '',
      transactionNo: json['TransactionNo'] ?? '',
      genOPDSlip: json['GenOPDSlip'] ?? '',
      dispGenOPDSlipDateTime: json['DispGenOPDSlipDateTime'] ?? '',
      paymode: json['Paymode'] ?? '',
      payprefix: json['Payprefix'] ?? '',
      opdFee: json['OPDFee'] ?? '', // JSON key Java class variable नाम से मेल खाता है
      labFee: json['LabFee'] ?? '',
      discPer: json['DiscPer'] ?? '',
      discount: json['Discount'] ?? '',
      netFee: json['NetFee'] ?? '',
      apprvRejStatus: json['ApprvRejStatus'] ?? '',
      status: json['Status'] ?? '',
      apprvRejDate: json['ApprvRejDate'] ?? '',
      dispApprvRejDate: json['DispApprvRejDate'] ?? '',
      apprvRejRemarks: json['ApprvRejRemarks'] ?? '',
      appRejButtonDisp: json['AppRejButtonDisp'] ?? '',
      firebaseID: json['FirebaseID'] ?? '',
      internetHandleCharge: json['InternetHandleCharge'] ?? '',
      cashbackAmt: json['CashbackAmt'] ?? '',
      walletAmount: json['WalletAmount'] ?? '',
      finalPayableAmount: json['FinalPayableAmount'] ?? '',
      regPatientName: json['RegPatientName'] ?? '',
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'AppointmentId': appointmentId,
      'QueueNo': queueNo,
      'PatientRegId': patientRegId,
      'PatientID': patientID,
      'PatientName': patientName,
      'FatherName': fatherName,
      'Age': age,
      'Address': address,
      'City': city,
      'Pincode': pincode,
      'StateName': stateName,
      'Gender': gender,
      'MobileNo': mobileNo,
      'MailId': mailId,
      'BookingDateTime': bookingDateTime,
      'ApptFor': apptFor,
      'ApptDateTime': apptDateTime,
      'DispApptDate': dispApptDate,
      'DoctorId': doctorId,
      'DoctorName': doctorName,
      'HospitalId': hospitalId,
      'HospitalName': hospitalName,
      'DSId': dSId,
      'Schedule': schedule,
      'IsPaid': isPaid,
      'DispIsPaid': dispIsPaid,
      'TransactionNo': transactionNo,
      'GenOPDSlip': genOPDSlip,
      'DispGenOPDSlipDateTime': dispGenOPDSlipDateTime,
      'Paymode': paymode,
      'Payprefix': payprefix,
      'OPDFee': opdFee,
      'LabFee': labFee,
      'DiscPer': discPer,
      'Discount': discount,
      'NetFee': netFee,
      'ApprvRejStatus': apprvRejStatus,
      'Status': status,
      'ApprvRejDate': apprvRejDate,
      'DispApprvRejDate': dispApprvRejDate,
      'ApprvRejRemarks': apprvRejRemarks,
      'AppRejButtonDisp': appRejButtonDisp,
      'FirebaseID': firebaseID,
      'InternetHandleCharge': internetHandleCharge,
      'CashbackAmt': cashbackAmt,
      'WalletAmount': walletAmount,
      'FinalPayableAmount': finalPayableAmount,
      'RegPatientName': regPatientName,
    };
  }
}

class PatientDetailModel {
  final int patientRegID;
  final String patientId;
  final String patientName;
  final String fatherName;
  final int age;
  final String address;
  final String city;
  final int pincode;
  final String gender;
  final String mobileNo;
  final String mailId;
  final String regDateTime;
  final String patientProfileImage;

  PatientDetailModel({
    required this.patientRegID,
    required this.patientId,
    required this.patientName,
    required this.fatherName,
    required this.age,
    required this.address,
    required this.city,
    required this.pincode,
    required this.gender,
    required this.mobileNo,
    required this.mailId,
    required this.regDateTime,
    required this.patientProfileImage,
  });

  factory PatientDetailModel.fromJson(Map<String, dynamic> json) {
    return PatientDetailModel(
      patientRegID: json["PatientRegID"],
      patientId: json["PatientId"],
      patientName: json["PatientName"],
      fatherName: json["FatherName"],
      age: json["Age"],
      address: json["Address"],
      city: json["City"],
      pincode: json["Pincode"],
      gender: json["Gender"],
      mobileNo: json["MobileNo"].toString(),
      mailId: json["MailId"],
      regDateTime: json["RegDateTime"],
      patientProfileImage: json["PatientProfileImage"],
    );
  }
}
///Facility
class FacilitiesTransactionModel {
  final String patientId;
  final String patientName;
  final String mailId;
  final String mobileNo;
  final String city;
  final String facilityName;
  final String transId;
  final DateTime bookingDateTime;
  final String transactionNo;
  final double charges;
  final double discount;
  final double netFee;

  FacilitiesTransactionModel({
    required this.patientId,
    required this.patientName,
    required this.mailId,
    required this.mobileNo,
    required this.city,
    required this.facilityName,
    required this.transId,
    required this.bookingDateTime,
    required this.transactionNo,
    required this.charges,
    required this.discount,
    required this.netFee,
  });
  factory FacilitiesTransactionModel.fromJson(Map<String, dynamic> json) {
    double safeParseDouble(dynamic value) {
      if (value == null) return 0.0;
      if (value is num) return value.toDouble();
      if (value is String) {
        return double.tryParse(value) ?? 0.0;
      }
      return 0.0;
    }

    return FacilitiesTransactionModel(
      patientId: json['PatientId'] as String? ?? '',
      patientName: json['PatientName'] as String? ?? '',
      mailId: json['MailId'] as String? ?? '',
      mobileNo: json['MobileNo'] as String? ?? '',
      city: json['City'] as String? ?? '',
      facilityName: json['FacilityName'] as String? ?? '',
      transId: json['TransId'] as String? ?? '',
      bookingDateTime: DateTime.tryParse(json['BookingDateTime'] as String? ?? '') ?? DateTime.now(),

      transactionNo: json['TransactionNo'] as String? ?? '',
      charges: safeParseDouble(json['Charges']),
      discount: safeParseDouble(json['Discount']),
      netFee: safeParseDouble(json['NetFee']),
    );
  }
}
///Notification
///


NotificationResponse notificationResponseFromJson(String str) {
  final jsonData = json.decode(str);
  return NotificationResponse.fromJson(jsonData);
}

class NotificationResponse {
  List<ResponseData> responseData;
  List<NotificationData> data;

  NotificationResponse({
    required this.responseData,
    required this.data,
  });

  factory NotificationResponse.fromJson(Map<String, dynamic> json) =>
      NotificationResponse(
        responseData: List<ResponseData>.from(
            json["ResponseData"].map((x) => ResponseData.fromJson(x))),
        data: List<NotificationData>.from(
            json["Data"].map((x) => NotificationData.fromJson(x))),
      );
}

class ResponseData {
  String status;
  String message;

  ResponseData({
    required this.status,
    required this.message,
  });

  factory ResponseData.fromJson(Map<String, dynamic> json) => ResponseData(
    status: json["Status"],
    message: json["Message"],
  );
}

class NotificationData {
  int notificationId;
  int hospitalId;
  String title;
  String descri;
  String notificationDateTime;
  int appointmentId;
  bool isRead;

  NotificationData({
    required this.notificationId,
    required this.hospitalId,
    required this.title,
    required this.descri,
    required this.notificationDateTime,
    required this.appointmentId,
    required this.isRead,
  });

  factory NotificationData.fromJson(Map<String, dynamic> json) =>
      NotificationData(
        notificationId: json["NotificationId"],
        hospitalId: json["HospitalId"],
        title: json["Title"],
        descri: json["Descri"],
        notificationDateTime: json["NotificationDateTime"],
        appointmentId: json["AppointmentId"],
        isRead: json["IsRead"],
      );
}
///OPD
class OPDDetailModel {
  final String hospitalName;
  final String doctorName;
  final String patientName;
  final String fatherName;
  final String age;
  final String mobileNo;
  final String opdDateTime;

  OPDDetailModel({
    required this.hospitalName,
    required this.doctorName,
    required this.patientName,
    required this.fatherName,
    required this.age,
    required this.mobileNo,
    required this.opdDateTime,
  });

  factory OPDDetailModel.fromJson(Map<String, dynamic> json) {
    return OPDDetailModel(
      hospitalName: json["HospitalName"] ?? "",
      doctorName: json["DoctorName"] ?? "",
      patientName: json["PatientName"] ?? "",
      fatherName: json["FatherName"] ?? "",
      age: json["Age"] ?? "",
      mobileNo: json["MobileNo"] ?? "",
      opdDateTime: json["OPDDatetime"] ?? "",
    );
  }
}