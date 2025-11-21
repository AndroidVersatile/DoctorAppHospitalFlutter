class ScheduleListModel {
  int scheduleId;
  String scheduleName;
  String remarks;
  bool isActive;
  Status status;
  Typee typee;
  AlertMessage alertMessage;
  String scheduleNamee;

  ScheduleListModel({
    required this.scheduleId,
    required this.scheduleName,
    required this.remarks,
    required this.isActive,
    required this.status,
    required this.typee,
    required this.alertMessage,
    required this.scheduleNamee,
  });

  factory ScheduleListModel.fromJson(Map<String, dynamic> json) => ScheduleListModel(
    scheduleId: json["ScheduleId"],
    scheduleName: json["ScheduleName"],
    remarks: json["Remarks"],
    isActive: json["IsActive"],
    status: statusValues.map[json["Status"]]!,
    typee: typeeValues.map[json["Typee"]]!,
    alertMessage: alertMessageValues.map[json["AlertMessage"]]!,
    scheduleNamee: json["ScheduleNamee"],
  );

  Map<String, dynamic> toJson() => {
    "ScheduleId": scheduleId,
    "ScheduleName": scheduleName,
    "Remarks": remarks,
    "IsActive": isActive,
    "Status": statusValues.reverse[status],
    "Typee": typeeValues.reverse[typee],
    "AlertMessage": alertMessageValues.reverse[alertMessage],
    "ScheduleNamee": scheduleNamee,
  };
}

enum AlertMessage {
  APPOINTMENT_FULL,
  APPOINTMENT_NOT_AVAILABLE,
  APP_STOP,
  EMPTY,
  ONLINE_APPOINTMENT_NOT_AVAILABLE
}

final alertMessageValues = EnumValues({
  "Appointment Full": AlertMessage.APPOINTMENT_FULL,
  "Appointment not available": AlertMessage.APPOINTMENT_NOT_AVAILABLE,
  "App Stop": AlertMessage.APP_STOP,
  "": AlertMessage.EMPTY,
  "Online appointment not available": AlertMessage.ONLINE_APPOINTMENT_NOT_AVAILABLE
});

enum Status {
  ACTIVE
}

final statusValues = EnumValues({
  "Active": Status.ACTIVE
});

enum Typee {
  NO,
  YES
}

final typeeValues = EnumValues({
  "No": Typee.NO,
  "Yes": Typee.YES
});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
