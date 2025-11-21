import 'HospitalModel.dart';

class ViewProfileDetailsModel {
  int hospitalId;
  String hospitalCode;
  String hospitalName;
  String address;
  String city;
  int pincode;
  int stateId;
  String stateName;
  int mobileNo;
  String phoneNo;
  String mailId;
  String administeredBy;
  String administratorName;
  String administratorContactNo;
  String panCardImage;
  String cancelChequeImage;
  String gstRegImage;
  String hospitalPremisesImage;
  String hospitalPremisesImage2;
  String hospitalPremisesImage3;
  String userName;
  String passwd;
  int bankId;
  String bankName;
  String bankBranchName;
  String acNo;
  String ifsCode;

  double opdPer;
  double hospitalPer;
  double diagnosticsPer;
  double medicinePer;

  String regDtTime;
  String rts;
  String hospitalPremisesFullImage;
  String hospitalPremisesFullImage2;
  String hospitalPremisesFullImage3;
  String panCardFullImage;
  String cancelChequeFullImage;
  String gstRegFullImage;
  String facility;
  bool isActive;
  String status;
  String remarks;
  String beneficiaryName;
  String otherBankName;
  String itPersonName;
  int itMobileNo;
  String opdTimeMorning;
  String opdTimeEvening;
  String opdTimeOther;
  String additionalBankDetail;
  String dispApprvRejStatus;
  String dispApprvRejDate;
  String apprvRejRemarks;
  String apprvRejStatus;
  String apprvRejDate;
  int apprvRejByLId;
  bool isActiveSplitPayment;
  String splitFeatureStatus;

  double opdPatientDiscPer;
  double hospitalPatientDiscPer;
  double medicinePatientDiscPer;
  double investigationPatientDiscPer;
  double opdPatientCashbackPer;

  String dispOpdTimeMorning;
  String dispOpdTimeEvening;
  String opdTimingMorningFromForApp;
  String opdTimingMorningToForApp;
  String opdTimingEveningFromForApp;
  String opdTimingEveningToForApp;

  ViewProfileDetailsModel({
    required this.hospitalId,
    required this.hospitalCode,
    required this.hospitalName,
    required this.address,
    required this.city,
    required this.pincode,
    required this.stateId,
    required this.stateName,
    required this.mobileNo,
    required this.phoneNo,
    required this.mailId,
    required this.administeredBy,
    required this.administratorName,
    required this.administratorContactNo,
    required this.panCardImage,
    required this.cancelChequeImage,
    required this.gstRegImage,
    required this.hospitalPremisesImage,
    required this.hospitalPremisesImage2,
    required this.hospitalPremisesImage3,
    required this.userName,
    required this.passwd,
    required this.bankId,
    required this.bankName,
    required this.bankBranchName,
    required this.acNo,
    required this.ifsCode,
    required this.opdPer,
    required this.hospitalPer,
    required this.diagnosticsPer,
    required this.medicinePer,
    required this.regDtTime,
    required this.rts,
    required this.hospitalPremisesFullImage,
    required this.hospitalPremisesFullImage2,
    required this.hospitalPremisesFullImage3,
    required this.panCardFullImage,
    required this.cancelChequeFullImage,
    required this.gstRegFullImage,
    required this.facility,
    required this.isActive,
    required this.status,
    required this.remarks,
    required this.beneficiaryName,
    required this.otherBankName,
    required this.itPersonName,
    required this.itMobileNo,
    required this.opdTimeMorning,
    required this.opdTimeEvening,
    required this.opdTimeOther,
    required this.additionalBankDetail,
    required this.dispApprvRejStatus,
    required this.dispApprvRejDate,
    required this.apprvRejRemarks,
    required this.apprvRejStatus,
    required this.apprvRejDate,
    required this.apprvRejByLId,
    required this.isActiveSplitPayment,
    required this.splitFeatureStatus,
    required this.opdPatientDiscPer,
    required this.hospitalPatientDiscPer,
    required this.medicinePatientDiscPer,
    required this.investigationPatientDiscPer,
    required this.opdPatientCashbackPer,
    required this.dispOpdTimeMorning,
    required this.dispOpdTimeEvening,
    required this.opdTimingMorningFromForApp,
    required this.opdTimingMorningToForApp,
    required this.opdTimingEveningFromForApp,
    required this.opdTimingEveningToForApp,
  });

  /// ✅ Safe double parsing function
  static double _toDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is int) return value.toDouble();
    if (value is double) return value;
    return double.tryParse(value.toString()) ?? 0.0;
  }

  factory ViewProfileDetailsModel.fromJson(Map<String, dynamic> json) => ViewProfileDetailsModel(
    hospitalId: json["HospitalId"] ?? 0,
    hospitalCode: json["HospitalCode"] ?? "",
    hospitalName: json["HospitalName"] ?? "",
    address: json["Address"] ?? "",
    city: json["City"] ?? "",
    pincode: json["Pincode"] ?? 0,
    stateId: json["StateId"] ?? 0,
    stateName: json["StateName"] ?? "",
    mobileNo: json["MobileNo"] ?? 0,
    phoneNo: json["PhoneNo"] ?? "",
    mailId: json["MailId"] ?? "",
    administeredBy: json["AdministeredBy"] ?? "",
    administratorName: json["AdministratorName"] ?? "",
    administratorContactNo: json["AdministratorContactNo"] ?? "",
    panCardImage: json["PanCardImage"] ?? "",
    cancelChequeImage: json["CancelChequeImage"] ?? "",
    gstRegImage: json["GSTRegImage"] ?? "",
    hospitalPremisesImage: json["HospitalPremisesImage"] ?? "",
    hospitalPremisesImage2: json["HospitalPremisesImage2"] ?? "",
    hospitalPremisesImage3: json["HospitalPremisesImage3"] ?? "",
    userName: json["UserName"] ?? "",
    passwd: json["Passwd"] ?? "",
    bankId: json["BankId"] ?? 0,
    bankName: json["BankName"] ?? "",
    bankBranchName: json["BankBranchName"] ?? "",
    acNo: json["AcNo"] ?? "",
    ifsCode: json["IFSCode"] ?? "",
    opdPer: _toDouble(json["OPDPer"]),
    hospitalPer: _toDouble(json["HospitalPer"]),
    diagnosticsPer: _toDouble(json["DiagnosticsPer"]),
    medicinePer: _toDouble(json["MedicinePer"]),
    regDtTime: json["RegDtTime"] ?? "",
    rts: json["RTS"] ?? "",
    hospitalPremisesFullImage: json["HospitalPremisesFullImage"] ?? "",
    hospitalPremisesFullImage2: json["HospitalPremisesFullImage2"] ?? "",
    hospitalPremisesFullImage3: json["HospitalPremisesFullImage3"] ?? "",
    panCardFullImage: json["PanCardFullImage"] ?? "",
    cancelChequeFullImage: json["CancelChequeFullImage"] ?? "",
    gstRegFullImage: json["GSTRegFullImage"] ?? "",
    facility: json["Facility"] ?? "",
    isActive: json["IsActive"] ?? false,
    status: json["Status"] ?? "",
    remarks: json["Remarks"] ?? "",
    beneficiaryName: json["BeneficiaryName"] ?? "",
    otherBankName: json["OtherBankName"] ?? "",
    itPersonName: json["ITPersonName"] ?? "",
    itMobileNo: json["ITMobileNo"] ?? 0,
    opdTimeMorning: json["OPDTimeMorning"] ?? "",
    opdTimeEvening: json["OPDTimeEvening"] ?? "",
    opdTimeOther: json["OPDTimeOther"] ?? "",
    additionalBankDetail: json["AdditionalBankDetail"] ?? "",
    dispApprvRejStatus: json["DispApprvRejStatus"] ?? "",
    dispApprvRejDate: json["DispApprvRejDate"] ?? "",
    apprvRejRemarks: json["ApprvRejRemarks"] ?? "",
    apprvRejStatus: json["ApprvRejStatus"] ?? "",
    apprvRejDate: json["ApprvRejDate"] ?? "",
    apprvRejByLId: json["ApprvRejByLId"] ?? 0,
    isActiveSplitPayment: json["IsActiveSplitPayment"] ?? false,
    splitFeatureStatus: json["SplitFeatureStatus"] ?? "",
    opdPatientDiscPer: _toDouble(json["OPDPatientDiscPer"]),
    hospitalPatientDiscPer: _toDouble(json["HospitalPatientDiscPer"]),
    medicinePatientDiscPer: _toDouble(json["MedicinePatientDiscPer"]),
    investigationPatientDiscPer: _toDouble(json["InvestigationPatientDiscPer"]),
    opdPatientCashbackPer: _toDouble(json["OPDPatientCashbackPer"]),
    dispOpdTimeMorning: json["DispOPDTimeMorning"] ?? "",
    dispOpdTimeEvening: json["DispOPDTimeEvening"] ?? "",
    opdTimingMorningFromForApp: json["OpdTimingMorningFromForApp"] ?? "",
    opdTimingMorningToForApp: json["OpdTimingMorningToForApp"] ?? "",
    opdTimingEveningFromForApp: json["OpdTimingEveningFromForApp"] ?? "",
    opdTimingEveningToForApp: json["OpdTimingEveningToForApp"] ?? "",
  );
}
///
class ViewGetEditProfileDetailsModel {
  int? hospitalId;
  String? hospitalCode;
  String? hospitalName;
  String? address;
  String? city;
  int? pincode;
  int? stateId;
  String? stateName;
  dynamic mobileNo;
  String? phoneNo;
  String? mailId;
  String? administeredBy;
  String? administratorName;
  String? administratorContactNo;
  String? panCardImage;
  String? cancelChequeImage;
  String? gstRegImage;
  String? hospitalPremisesImage;
  String? hospitalPremisesImage2;
  String? hospitalPremisesImage3;
  String? userName;
  String? passwd;
  int? bankId;
  String? bankName;
  String? bankBranchName;
  String? acNo;
  String? ifsCode;
  double? opdPer;
  double? hospitalPer;
  double? diagnosticsPer;
  double? medicinePer;
  String? regDtTime;
  String? rts;
  String? hospitalPremisesFullImage;
  String? hospitalPremisesFullImage2;
  String? hospitalPremisesFullImage3;
  String? panCardFullImage;
  String? cancelChequeFullImage;
  String? gstRegFullImage;
  String? facility;
  bool? isActive;
  String? status;
  String? remarks;
  String? beneficiaryName;
  String? otherBankName;
  String? itPersonName;
  dynamic itMobileNo;
  String? opdTimeMorning;
  String? opdTimeEvening;
  String? opdTimeOther;
  String? additionalBankDetail;
  String? dispApprvRejStatus;
  String? dispApprvRejDate;
  String? apprvRejRemarks;
  String? apprvRejStatus;
  String? apprvRejDate;
  int? apprvRejByLId;
  bool? isActiveSplitPayment;
  String? splitFeatureStatus;
  double? opdPatientDiscPer;
  double? hospitalPatientDiscPer;
  double? medicinePatientDiscPer;
  double? investigationPatientDiscPer;
  double? opdPatientCashbackPer;
  String? dispOpdTimeMorning;
  String? dispOpdTimeEvening;
  String? opdTimingMorningFromForApp;
  String? opdTimingMorningToForApp;
  String? opdTimingEveningFromForApp;
  String? opdTimingEveningToForApp;

  ViewGetEditProfileDetailsModel({
    this.hospitalId,
    this.hospitalCode,
    this.hospitalName,
    this.address,
    this.city,
    this.pincode,
    this.stateId,
    this.stateName,
    this.mobileNo,
    this.phoneNo,
    this.mailId,
    this.administeredBy,
    this.administratorName,
    this.administratorContactNo,
    this.panCardImage,
    this.cancelChequeImage,
    this.gstRegImage,
    this.hospitalPremisesImage,
    this.hospitalPremisesImage2,
    this.hospitalPremisesImage3,
    this.userName,
    this.passwd,
    this.bankId,
    this.bankName,
    this.bankBranchName,
    this.acNo,
    this.ifsCode,
    this.opdPer,
    this.hospitalPer,
    this.diagnosticsPer,
    this.medicinePer,
    this.regDtTime,
    this.rts,
    this.hospitalPremisesFullImage,
    this.hospitalPremisesFullImage2,
    this.hospitalPremisesFullImage3,
    this.panCardFullImage,
    this.cancelChequeFullImage,
    this.gstRegFullImage,
    this.facility,
    this.isActive,
    this.status,
    this.remarks,
    this.beneficiaryName,
    this.otherBankName,
    this.itPersonName,
    this.itMobileNo,
    this.opdTimeMorning,
    this.opdTimeEvening,
    this.opdTimeOther,
    this.additionalBankDetail,
    this.dispApprvRejStatus,
    this.dispApprvRejDate,
    this.apprvRejRemarks,
    this.apprvRejStatus,
    this.apprvRejDate,
    this.apprvRejByLId,
    this.isActiveSplitPayment,
    this.splitFeatureStatus,
    this.opdPatientDiscPer,
    this.hospitalPatientDiscPer,
    this.medicinePatientDiscPer,
    this.investigationPatientDiscPer,
    this.opdPatientCashbackPer,
    this.dispOpdTimeMorning,
    this.dispOpdTimeEvening,
    this.opdTimingMorningFromForApp,
    this.opdTimingMorningToForApp,
    this.opdTimingEveningFromForApp,
    this.opdTimingEveningToForApp,
  });

  factory ViewGetEditProfileDetailsModel.fromJson(Map<String, dynamic> json) {
    return ViewGetEditProfileDetailsModel(
      hospitalId: json['HospitalId'],
      hospitalCode: json['HospitalCode'],
      hospitalName: json['HospitalName'],
      address: json['Address'],
      city: json['City'],
      pincode: json['Pincode'],
      stateId: json['StateId'],
      stateName: json['StateName'],
      mobileNo: json['MobileNo'],
      phoneNo: json['PhoneNo'],
      mailId: json['MailId'],
      administeredBy: json['AdministeredBy'],
      administratorName: json['AdministratorName'],
      administratorContactNo: json['AdministratorContactNo'],
      panCardImage: json['PanCardImage'],
      cancelChequeImage: json['CancelChequeImage'],
      gstRegImage: json['GSTRegImage'],
      hospitalPremisesImage: json['HospitalPremisesImage'],
      hospitalPremisesImage2: json['HospitalPremisesImage2'],
      hospitalPremisesImage3: json['HospitalPremisesImage3'],
      userName: json['UserName'],
      passwd: json['Passwd'],
      bankId: json['BankId'],
      bankName: json['BankName'],
      bankBranchName: json['BankBranchName'],
      acNo: json['AcNo'],
      ifsCode: json['IFSCode'],
      opdPer: (json['OPDPer'] ?? 0).toDouble(),
      hospitalPer: (json['HospitalPer'] ?? 0).toDouble(),
      diagnosticsPer: (json['DiagnosticsPer'] ?? 0).toDouble(),
      medicinePer: (json['MedicinePer'] ?? 0).toDouble(),
      regDtTime: json['RegDtTime'],
      rts: json['RTS'],
      hospitalPremisesFullImage: json['HospitalPremisesFullImage'],
      hospitalPremisesFullImage2: json['HospitalPremisesFullImage2'],
      hospitalPremisesFullImage3: json['HospitalPremisesFullImage3'],
      panCardFullImage: json['PanCardFullImage'],
      cancelChequeFullImage: json['CancelChequeFullImage'],
      gstRegFullImage: json['GSTRegFullImage'],
      facility: json['Facility'],
      isActive: json['IsActive'],
      status: json['Status'],
      remarks: json['Remarks'],
      beneficiaryName: json['BeneficiaryName'],
      otherBankName: json['OtherBankName'],
      itPersonName: json['ITPersonName'],
      itMobileNo: json['ITMobileNo'],
      opdTimeMorning: json['OPDTimeMorning'],
      opdTimeEvening: json['OPDTimeEvening'],
      opdTimeOther: json['OPDTimeOther'],
      additionalBankDetail: json['AdditionalBankDetail'],
      dispApprvRejStatus: json['DispApprvRejStatus'],
      dispApprvRejDate: json['DispApprvRejDate'],
      apprvRejRemarks: json['ApprvRejRemarks'],
      apprvRejStatus: json['ApprvRejStatus'],
      apprvRejDate: json['ApprvRejDate'],
      apprvRejByLId: json['ApprvRejByLId'],
      isActiveSplitPayment: json['IsActiveSplitPayment'],
      splitFeatureStatus: json['SplitFeatureStatus'],
      opdPatientDiscPer: (json['OPDPatientDiscPer'] ?? 0).toDouble(),
      hospitalPatientDiscPer: (json['HospitalPatientDiscPer'] ?? 0).toDouble(),
      medicinePatientDiscPer: (json['MedicinePatientDiscPer'] ?? 0).toDouble(),
      investigationPatientDiscPer:
      (json['InvestigationPatientDiscPer'] ?? 0).toDouble(),
      opdPatientCashbackPer: (json['OPDPatientCashbackPer'] ?? 0).toDouble(),
      dispOpdTimeMorning: json['DispOPDTimeMorning'],
      dispOpdTimeEvening: json['DispOPDTimeEvening'],
      opdTimingMorningFromForApp: json['OpdTimingMorningFromForApp'],
      opdTimingMorningToForApp: json['OpdTimingMorningToForApp'],
      opdTimingEveningFromForApp: json['OpdTimingEveningFromForApp'],
      opdTimingEveningToForApp: json['OpdTimingEveningToForApp'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "HospitalId": hospitalId,
      "HospitalCode": hospitalCode,
      "HospitalName": hospitalName,
      "Address": address,
      "City": city,
      "Pincode": pincode,
      "StateId": stateId,
      "StateName": stateName,
      "MobileNo": mobileNo,
      "PhoneNo": phoneNo,
      "MailId": mailId,
      "AdministeredBy": administeredBy,
      "AdministratorName": administratorName,
      "AdministratorContactNo": administratorContactNo,
      "PanCardImage": panCardImage,
      "CancelChequeImage": cancelChequeImage,
      "GSTRegImage": gstRegImage,
      "HospitalPremisesImage": hospitalPremisesImage,
      "HospitalPremisesImage2": hospitalPremisesImage2,
      "HospitalPremisesImage3": hospitalPremisesImage3,
      "UserName": userName,
      "Passwd": passwd,
      "BankId": bankId,
      "BankName": bankName,
      "BankBranchName": bankBranchName,
      "AcNo": acNo,
      "IFSCode": ifsCode,
      "OPDPer": opdPer,
      "HospitalPer": hospitalPer,
      "DiagnosticsPer": diagnosticsPer,
      "MedicinePer": medicinePer,
      "RegDtTime": regDtTime,
      "RTS": rts,
      "HospitalPremisesFullImage": hospitalPremisesFullImage,
      "HospitalPremisesFullImage2": hospitalPremisesFullImage2,
      "HospitalPremisesFullImage3": hospitalPremisesFullImage3,
      "PanCardFullImage": panCardFullImage,
      "CancelChequeFullImage": cancelChequeFullImage,
      "GSTRegFullImage": gstRegFullImage,
      "Facility": facility,
      "IsActive": isActive,
      "Status": status,
      "Remarks": remarks,
      "BeneficiaryName": beneficiaryName,
      "OtherBankName": otherBankName,
      "ITPersonName": itPersonName,
      "ITMobileNo": itMobileNo,
      "OPDTimeMorning": opdTimeMorning,
      "OPDTimeEvening": opdTimeEvening,
      "OPDTimeOther": opdTimeOther,
      "AdditionalBankDetail": additionalBankDetail,
      "DispApprvRejStatus": dispApprvRejStatus,
      "DispApprvRejDate": dispApprvRejDate,
      "ApprvRejRemarks": apprvRejRemarks,
      "ApprvRejStatus": apprvRejStatus,
      "ApprvRejDate": apprvRejDate,
      "ApprvRejByLId": apprvRejByLId,
      "IsActiveSplitPayment": isActiveSplitPayment,
      "SplitFeatureStatus": splitFeatureStatus,
      "OPDPatientDiscPer": opdPatientDiscPer,
      "HospitalPatientDiscPer": hospitalPatientDiscPer,
      "MedicinePatientDiscPer": medicinePatientDiscPer,
      "InvestigationPatientDiscPer": investigationPatientDiscPer,
      "OPDPatientCashbackPer": opdPatientCashbackPer,
      "DispOPDTimeMorning": dispOpdTimeMorning,
      "DispOPDTimeEvening": dispOpdTimeEvening,
      "OpdTimingMorningFromForApp": opdTimingMorningFromForApp,
      "OpdTimingMorningToForApp": opdTimingMorningToForApp,
      "OpdTimingEveningFromForApp": opdTimingEveningFromForApp,
      "OpdTimingEveningToForApp": opdTimingEveningToForApp,
    };
  }
}
class SpecializationModel {
  final int specialityId;
  final String specialityName;
  final String remarks;
  final Status status;
  final bool isActive;
  final int lid;
  final String regDtTime;

  SpecializationModel({
    required this.specialityId,
    required this.specialityName,
    required this.remarks,
    required this.status,
    required this.isActive,
    required this.lid,
    required this.regDtTime,
  });

  factory SpecializationModel.fromJson(Map<String, dynamic> json) {
    return SpecializationModel(
      specialityId: json["SpecialityID"] ?? 0,
      specialityName: json["SpecialityName"] ?? "",
      remarks: json["Remarks"] ?? "",
      status: statusValues.map[json["Status"]] ?? Status.ACTIVE,
      isActive: json["IsActive"] ?? false,
      lid: json["Lid"] ?? 0,
      regDtTime: json["RegDtTime"] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "SpecialityID": specialityId,
      "SpecialityName": specialityName,
      "Remarks": remarks,
      "Status": statusValues.reverse[status],
      "IsActive": isActive,
      "Lid": lid,
      "RegDtTime": regDtTime,
    };
  }

  // Important for dropdown to detect selected item correctly
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is SpecializationModel &&
              specialityId == other.specialityId;

  @override
  int get hashCode => specialityId.hashCode;
}


  class DocListingModel {
    final int doctorId;
    final String doctorCode;
    final String doctorName;
    final String address;
    final String city;
    final int pincode;
    final int stateId;
    final String stateName;
    final int mobileNo;
    final String mailId;
    final String type;
    final String dispType;
    final String visitorRemarks;
    final int specialityId;
    final String specialityName;
    final String qualification;
    final double internetHandleCharge;
    final double opdPatientCashbackPer;
    final int fees;
    final double discPer;
    final double discount;
    final String opdTiming;
    final String photoImage;
    final int hospitalId;
    final String hospitalCode;
    final String hospitalName;
    final String hospitalCity;
    final bool isActive;
    final String status;
    final bool isDel;
    final String regDtTime;
    final String rts;
    final String doctorFullImage;
    final String todaysAvailability;
    final String isApprove;
    final String hosFirebaseId;
    final int bookingDays;
    final int updatedFees;
    final String isFeesApprove;
    final int docSeqNo;
    final String doctorSchedule;

    DocListingModel({
      required this.doctorId,
      required this.doctorCode,
      required this.doctorName,
      required this.address,
      required this.city,
      required this.pincode,
      required this.stateId,
      required this.stateName,
      required this.mobileNo,
      required this.mailId,
      required this.type,
      required this.dispType,
      required this.visitorRemarks,
      required this.specialityId,
      required this.specialityName,
      required this.qualification,
      required this.internetHandleCharge,
      required this.opdPatientCashbackPer,
      required this.fees,
      required this.discPer,
      required this.discount,
      required this.opdTiming,
      required this.photoImage,
      required this.hospitalId,
      required this.hospitalCode,
      required this.hospitalName,
      required this.hospitalCity,
      required this.isActive,
      required this.status,
      required this.isDel,
      required this.regDtTime,
      required this.rts,
      required this.doctorFullImage,
      required this.todaysAvailability,
      required this.isApprove,
      required this.hosFirebaseId,
      required this.bookingDays,
      required this.updatedFees,
      required this.isFeesApprove,
      required this.docSeqNo,
      required this.doctorSchedule,
    });

    factory DocListingModel.fromJson(Map<String, dynamic> json) {
      return DocListingModel(
        doctorId: json['DoctorId'] ?? 0,
        doctorCode: json['DoctorCode'] ?? "",
        doctorName: json['DoctorName'] ?? "",
        address: json['Address'] ?? "",
        city: json['City'] ?? "",
        pincode: json['Pincode'] ?? 0,
        stateId: json['StateId'] ?? 0,
        stateName: json['StateName'] ?? "",
        mobileNo: json['MobileNo'] ?? 0,
        mailId: json['MailId'] ?? "",
        type: json['Type'] ?? "",
        dispType: json['DispType'] ?? "",
        visitorRemarks: json['VisitorRemarks'] ?? "",
        specialityId: json['SpecialityId'] ?? 0,
        specialityName: json['SpecialityName'] ?? "",
        qualification: json['Qualification'] ?? "",
        internetHandleCharge: (json['InternetHandleCharge'] ?? 0).toDouble(),
        opdPatientCashbackPer:
        (json['OPDPatientCashbackPer'] ?? 0).toDouble(),
        fees: json['Fees'] ?? 0,
        discPer: (json['DiscPer'] ?? 0).toDouble(),
        discount: (json['Discount'] ?? 0).toDouble(),
        opdTiming: json['OPDTiming'] ?? "",
        photoImage: json['PhotoImage'] ?? "",
        hospitalId: json['HospitalId'] ?? 0,
        hospitalCode: json['HospitalCode'] ?? "",
        hospitalName: json['HospitalName'] ?? "",
        hospitalCity: json['HospitalCity'] ?? "",
        isActive: json['IsActive'] ?? false,
        status: json['Status'] ?? "",
        isDel: json['IsDel'] ?? false,
        regDtTime: json['RegDtTime'] ?? "",
        rts: json['RTS'] ?? "",
        doctorFullImage: json['DoctorFullImage'] ?? "",
        todaysAvailability: json['TodaysAvailability'] ?? "",
        isApprove: json['IsApprove'] ?? "",
        hosFirebaseId: json['HosFirebaseId'] ?? "",
        bookingDays: json['BookingDays'] ?? 0,
        updatedFees: json['UpdatedFees'] ?? 0,
        isFeesApprove: json['IsFeesApprove'] ?? "",
        docSeqNo: json['DocSeqNo'] ?? 0,
        doctorSchedule: json['DoctorSchedule'] ?? "",
      );
    }
  }

class DocDetailsIdModel {
  int doctorId;
  String doctorCode;
  String doctorName;
  String address;
  String city;
  int pincode;
  int stateId;
  String stateName;
  int mobileNo;
  String mailId;
  String type;
  String dispType;
  String visitorRemarks;
  int specialityId;
  String specialityName;
  String qualification;

  double internetHandleCharge;
  double opdPatientCashbackPer;
  int fees;

  double discPer;
  double discount;

  String opdTiming;
  String photoImage;
  int hospitalId;
  String hospitalCode;
  String hospitalName;
  String hospitalCity;
  bool isActive;
  String status;
  bool isDel;
  String regDtTime;
  String rts;
  String doctorFullImage;
  String todaysAvailability;
  String isApprove;
  String hosFirebaseId;
  int bookingDays;
  int updatedFees;
  String isFeesApprove;
  int docSeqNo;
  String doctorSchedule;

  DocDetailsIdModel({
    required this.doctorId,
    required this.doctorCode,
    required this.doctorName,
    required this.address,
    required this.city,
    required this.pincode,
    required this.stateId,
    required this.stateName,
    required this.mobileNo,
    required this.mailId,
    required this.type,
    required this.dispType,
    required this.visitorRemarks,
    required this.specialityId,
    required this.specialityName,
    required this.qualification,
    required this.internetHandleCharge,
    required this.opdPatientCashbackPer,
    required this.fees,
    required this.discPer,
    required this.discount,
    required this.opdTiming,
    required this.photoImage,
    required this.hospitalId,
    required this.hospitalCode,
    required this.hospitalName,
    required this.hospitalCity,
    required this.isActive,
    required this.status,
    required this.isDel,
    required this.regDtTime,
    required this.rts,
    required this.doctorFullImage,
    required this.todaysAvailability,
    required this.isApprove,
    required this.hosFirebaseId,
    required this.bookingDays,
    required this.updatedFees,
    required this.isFeesApprove,
    required this.docSeqNo,
    required this.doctorSchedule,
  });

  factory DocDetailsIdModel.fromJson(Map<String, dynamic> json) {
    return DocDetailsIdModel(
      doctorId: json["DoctorId"],
      doctorCode: json["DoctorCode"],
      doctorName: json["DoctorName"],
      address: json["Address"],
      city: json["City"],
      pincode: json["Pincode"],
      stateId: json["StateId"],
      stateName: json["StateName"],
      mobileNo: json["MobileNo"],
      mailId: json["MailId"],
      type: json["Type"],
      dispType: json["DispType"],
      visitorRemarks: json["VisitorRemarks"],
      specialityId: json["SpecialityId"],
      specialityName: json["SpecialityName"],
      qualification: json["Qualification"],

      internetHandleCharge: (json["InternetHandleCharge"] ?? 0).toDouble(),
      opdPatientCashbackPer: (json["OPDPatientCashbackPer"] ?? 0).toDouble(),
      fees: json["Fees"],

      discPer: (json["DiscPer"] ?? 0).toDouble(),
      discount: (json["Discount"] ?? 0).toDouble(),

      opdTiming: json["OPDTiming"],
      photoImage: json["PhotoImage"],
      hospitalId: json["HospitalId"],
      hospitalCode: json["HospitalCode"],
      hospitalName: json["HospitalName"],
      hospitalCity: json["HospitalCity"],
      isActive: json["IsActive"],
      status: json["Status"],
      isDel: json["IsDel"],
      regDtTime: json["RegDtTime"],
      rts: json["RTS"],
      doctorFullImage: json["DoctorFullImage"],
      todaysAvailability: json["TodaysAvailability"],
      isApprove: json["IsApprove"],
      hosFirebaseId: json["HosFirebaseId"],
      bookingDays: json["BookingDays"],
      updatedFees: json["UpdatedFees"],
      isFeesApprove: json["IsFeesApprove"],
      docSeqNo: json["DocSeqNo"],
      doctorSchedule: json["DoctorSchedule"],
    );
  }
}

class DashboardModel {
  final String iconName;
  final String iconImgPath; // asset image path

  DashboardModel({
    required this.iconName,
    required this.iconImgPath,
  });
}
class UnavailableDoctorModel {
  int duId;
  int transId;
  int hospitalId;
  int doctorId;
  String doctorCode;
  String doctorName;
  int scheduleId;
  String scheduleName;
  String dispUnavailDate;
  String unavailDate;
  String entryDateTime;
  String doctorImage;

  UnavailableDoctorModel({
    required this.duId,
    required this.transId,
    required this.hospitalId,
    required this.doctorId,
    required this.doctorCode,
    required this.doctorName,
    required this.scheduleId,
    required this.scheduleName,
    required this.dispUnavailDate,
    required this.unavailDate,
    required this.entryDateTime,
    required this.doctorImage,
  });

  /// 🔹 Safe conversion for both int and string inputs
  factory UnavailableDoctorModel.fromJson(Map<String, dynamic> json) {
    int parseInt(dynamic value) {
      if (value == null) return 0;
      if (value is int) return value;
      return int.tryParse(value.toString()) ?? 0;
    }

    return UnavailableDoctorModel(
      duId: parseInt(json['DUId']),
      transId: parseInt(json['TransId']),
      hospitalId: parseInt(json['HospitalId']),
      doctorId: parseInt(json['DoctorId']),
      doctorCode: json['DoctorCode']?.toString() ?? '',
      doctorName: json['DoctorName']?.toString() ?? '',
      scheduleId: parseInt(json['ScheduleId']),
      scheduleName: json['ScheduleName']?.toString() ?? '',
      dispUnavailDate: json['DispUnavailDate']?.toString() ?? '',
      unavailDate: json['UnavailDate']?.toString() ?? '',
      entryDateTime: json['EntryDateTime']?.toString() ?? '',
      doctorImage: json['DoctorImage']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'DUId': duId,
      'TransId': transId,
      'HospitalId': hospitalId,
      'DoctorId': doctorId,
      'DoctorCode': doctorCode,
      'DoctorName': doctorName,
      'ScheduleId': scheduleId,
      'ScheduleName': scheduleName,
      'DispUnavailDate': dispUnavailDate,
      'UnavailDate': unavailDate,
      'EntryDateTime': entryDateTime,
      'DoctorImage': doctorImage,
    };
  }
}

class AppointmentModel {
  final int? appointmentId;
  final int? queueNo;
  final int? patientRegId;
  final String? patientId;
  final String? patientName;
  final String? fatherName;
  final int? age;
  final String? address;
  final String? city;
  final int? pincode;
  final String? stateName;
  final String? gender;
  final String? mobileNo;
  final String? mailId;
  final String? bookingDateTime;
  final String? apptFor;
  final String? apptDateTime;
  final String? dispApptDate;
  final int? doctorId;
  final String? doctorName;
  final int? hospitalId;
  final String? hospitalName;
  final int? dsId;
  final String? schedule;
  final String? isPaid;
  final String? dispIsPaid;
  final String? transactionNo;
  final String? genOPDSlip;
  final String? dispGenOPDSlipDateTime;
  final String? paymode;
  final String? payprefix;
  final double? opdFee;
  final double? labFee;
  final double? discPer;
  final double? discount;
  final double? netFee;
  final String? apprvRejStatus;
  final String? status;
  final String? apprvRejDate;
  final String? dispApprvRejDate;
  final String? apprvRejRemarks;
  final String? appRejButtonDisp;
  final String? firebaseID;
  final double? internetHandleCharge;
  final double? cashbackAmt;
  final double? walletAmount;
  final double? finalPayableAmount;
  final String? regPatientName;

  AppointmentModel({
    this.appointmentId,
    this.queueNo,
    this.patientRegId,
    this.patientId,
    this.patientName,
    this.fatherName,
    this.age,
    this.address,
    this.city,
    this.pincode,
    this.stateName,
    this.gender,
    this.mobileNo,
    this.mailId,
    this.bookingDateTime,
    this.apptFor,
    this.apptDateTime,
    this.dispApptDate,
    this.doctorId,
    this.doctorName,
    this.hospitalId,
    this.hospitalName,
    this.dsId,
    this.schedule,
    this.isPaid,
    this.dispIsPaid,
    this.transactionNo,
    this.genOPDSlip,
    this.dispGenOPDSlipDateTime,
    this.paymode,
    this.payprefix,
    this.opdFee,
    this.labFee,
    this.discPer,
    this.discount,
    this.netFee,
    this.apprvRejStatus,
    this.status,
    this.apprvRejDate,
    this.dispApprvRejDate,
    this.apprvRejRemarks,
    this.appRejButtonDisp,
    this.firebaseID,
    this.internetHandleCharge,
    this.cashbackAmt,
    this.walletAmount,
    this.finalPayableAmount,
    this.regPatientName,
  });

  factory AppointmentModel.fromJson(Map<String, dynamic> json) {
    return AppointmentModel(
      appointmentId: json['AppointmentId'],
      queueNo: json['QueueNo'],
      patientRegId: json['PatientRegId'],
      patientId: json['PatientId'],
      patientName: json['PatientName'],
      fatherName: json['FatherName'],
      age: json['Age'],
      address: json['Address'],
      city: json['City'],
      pincode: json['Pincode'],
      stateName: json['StateName'],
      gender: json['Gender'],
      mobileNo: json['MobileNo']?.toString(),
      mailId: json['MailId'],
      bookingDateTime: json['BookingDateTime'],
      apptFor: json['ApptFor'],
      apptDateTime: json['ApptDateTime'],
      dispApptDate: json['DispApptDate'],
      doctorId: json['DoctorId'],
      doctorName: json['DoctorName'],
      hospitalId: json['HospitalId'],
      hospitalName: json['HospitalName'],
      dsId: json['DSId'],
      schedule: json['Schedule'],
      isPaid: json['IsPaid'],
      dispIsPaid: json['DispIsPaid'],
      transactionNo: json['TransactionNo'],
      genOPDSlip: json['GenOPDSlip'],
      dispGenOPDSlipDateTime: json['DispGenOPDSlipDateTime'],
      paymode: json['Paymode'],
      payprefix: json['Payprefix'],
      opdFee: (json['OPDFee'] ?? 0).toDouble(),
      labFee: (json['LabFee'] ?? 0).toDouble(),
      discPer: (json['DiscPer'] ?? 0).toDouble(),
      discount: (json['Discount'] ?? 0).toDouble(),
      netFee: (json['NetFee'] ?? 0).toDouble(),
      apprvRejStatus: json['ApprvRejStatus'],
      status: json['Status'],
      apprvRejDate: json['ApprvRejDate'],
      dispApprvRejDate: json['DispApprvRejDate'],
      apprvRejRemarks: json['ApprvRejRemarks'],
      appRejButtonDisp: json['AppRejButtonDisp'],
      firebaseID: json['FirebaseID'],
      internetHandleCharge: (json['InternetHandleCharge'] ?? 0).toDouble(),
      cashbackAmt: (json['CashbackAmt'] ?? 0).toDouble(),
      walletAmount: (json['WalletAmount'] ?? 0).toDouble(),
      finalPayableAmount: (json['FinalPayableAmount'] ?? 0).toDouble(),
      regPatientName: json['RegPatientName'],
    );
  }
}


class UserModel {
  String? lId;
  String? hospitalCode;
  String? hospitalId;
  String? hUserId;
  String? userName;
  String? password;
  String? hospitalName;
  String? address;
  String? city;
  String? pincode;
  String? stateName;
  String? mobileNo;
  String? mailId;

  UserModel({
    this.lId,
    this.hospitalCode,
    this.hospitalId,
    this.hUserId,
    this.userName,
    this.password,
    this.hospitalName,
    this.address,
    this.city,
    this.pincode,
    this.stateName,
    this.mobileNo,
    this.mailId,
  });

  // ✅ Create from Map (for SharedPreferences or API response)
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      lId: map['LId'] ?? '',
      hospitalCode: map['HospitalCode'] ?? '',
      hospitalId: map['HospitalId'] ?? '',
      hUserId: map['HUserId'] ?? '',
      userName: map['UserName'] ?? '',
      password: map['Password'] ?? '',
      hospitalName: map['HospitalName'] ?? '',
      address: map['Address'] ?? '',
      city: map['City'] ?? '',
      pincode: map['Pincode'] ?? '',
      stateName: map['StateName'] ?? '',
      mobileNo: map['MobileNo'] ?? '',
      mailId: map['MailId'] ?? '',
    );
  }

  // ✅ Convert to Map (for saving in SharedPreferences or API body)
  Map<String, dynamic> toMap() {
    return {
      'LId': lId ?? '',
      'HospitalCode': hospitalCode ?? '',
      'HospitalId': hospitalId ?? '',
      'HUserId': hUserId ?? '',
      'UserName': userName ?? '',
      'Password': password ?? '',
      'HospitalName': hospitalName ?? '',
      'Address': address ?? '',
      'City': city ?? '',
      'Pincode': pincode ?? '',
      'StateName': stateName ?? '',
      'MobileNo': mobileNo ?? '',
      'MailId': mailId ?? '',
    };
  }

  // ✅ Convert to JSON string
  String toJson() => toMap().toString();

  // ✅ Example: copyWith (for updating single fields easily)
  UserModel copyWith({
    String? lId,
    String? hospitalCode,
    String? hospitalId,
    String? hUserId,
    String? userName,
    String? password,
    String? hospitalName,
    String? address,
    String? city,
    String? pincode,
    String? stateName,
    String? mobileNo,
    String? mailId,
  }) {
    return UserModel(
      lId: lId ?? this.lId,
      hospitalCode: hospitalCode ?? this.hospitalCode,
      hospitalId: hospitalId ?? this.hospitalId,
      hUserId: hUserId ?? this.hUserId,
      userName: userName ?? this.userName,
      password: password ?? this.password,
      hospitalName: hospitalName ?? this.hospitalName,
      address: address ?? this.address,
      city: city ?? this.city,
      pincode: pincode ?? this.pincode,
      stateName: stateName ?? this.stateName,
      mobileNo: mobileNo ?? this.mobileNo,
      mailId: mailId ?? this.mailId,
    );
  }
}