class ApiUrls {
  // Base URL
    static const String baseUrl = "http://mydoctor.versatileitsolution.com/webpanelapi/service.asmx/";
  static const String loginUrl = "${baseUrl}LoginAtHospitalPanelUsingApp";
  static const String doctorDetailsUrl = "${baseUrl}Load_DoctorDetails";
  static const String changePasswordUrl = "${baseUrl}ChangeHospitalPassword";
  static const String specializationUrl = "${baseUrl}Load_SpecializationDetails";
  static const String scheduleUrl = "${baseUrl}Load_ScheduleDetails";
  static const String appointmentMultiDetailUrl = "${baseUrl}Load_AppointmentMultiDetail";
  static const String doctorUnavailableDetailsUrl = "${baseUrl}Load_DoctorUnAvailabeDetails";
  static const String approveRejectAppointmentUrl = "${baseUrl}Load_ApproveRejectAppointment";
  static const String hospitalDetailsUrl = "${baseUrl}Load_HospitalDetailsNew";
  static const String viewProfileDetailsUrl = "${baseUrl}Load_HospitalDetails";
  static const String dashboardStatsUrl = "${baseUrl}Load_LiveStatisticDetail_Dashboard";
  static const String generateOpdUrl = "${baseUrl}Generate_OPD";
  static const String doctorForEditUrl = "${baseUrl}Load_DoctorForEdit";
  static const String addEditDoctorUnavailableUrl = "${baseUrl}AddEdit_DoctorWiseUnAvailableSchedule";
  static const String doctorScheduleDetailsUrl = "${baseUrl}Load_DoctorScheduleDetails";
  static const String deleteDoctorUrl = "${baseUrl}DeleteDoctor";
  static const String addNewDoctorUrl = "${baseUrl}AddNewDoctors";
  static const String modifyDoctorUrl = "${baseUrl}ModifyDoctors";
  static const String modifyGet_NextSeqNo = "${baseUrl}Get_NextSeqNo";
  static const String forgotPasswordHospitalUrl = "${baseUrl}ForgotPassword_Hospital";
  static const String deleteDoctorUnavailableUrl = "${baseUrl}DeleteDoctorWiseUnAvailableScheduleNew";
  static const String addNewSpecializationUrl = "${baseUrl}AddNewSpecialization";
  static const String addEditScheduleUrl = "${baseUrl}AddEdit_Schedule";
  static const String modifyHospitalDetailUrl = "${baseUrl}ModifyHospitalDetail";
  static const String stateMasterUrl = "${baseUrl}Load_StateMaster";
  static const String sendNotificationUrl = "${baseUrl}SendNotificationForHospitalApp";
  static const String getNotificationUrl = "${baseUrl}GetNotificationForHospital";
  static const String appointmentMultiDetailForAppUrl = "${baseUrl}Load_AppointmentMultiDetailForApp";
  static const String deleteNotificationUrl = "${baseUrl}DeleteNotification";
  static const String readNotificationUrl = "${baseUrl}Read_Notification";

  // Optional / Future Use (placeholders)
  static const String profileUrl = "${baseUrl}";
  static const String updateProfileUrl = "${baseUrl}";
  static const String getStateUrl = "${baseUrl}";
  static const String getCityUrl = "${baseUrl}";
  static const String viewProductUrl = "${baseUrl}";
}
