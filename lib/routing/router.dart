import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:my_doctor_app/screens/add_new_doctor_screen.dart';
import 'package:my_doctor_app/screens/appopintment_list_screen.dart';
import 'package:my_doctor_app/screens/notification_screen.dart';
import '../model/user_model.dart';
import '../screens/Appointment_Listing_screen.dart';
import '../screens/appointment_detail_screen.dart';
import '../screens/change_password_screen.dart';
import '../screens/complete_appointment_list_screen.dart';
import '../screens/doctor_add_new_screen.dart';
import '../screens/doctor_edit_screen.dart';
import '../screens/doctor_listing_screen.dart';
import '../screens/edit_profile_screen.dart';
import '../screens/facility_screen.dart';
import '../screens/forgot_password_screen.dart';
import '../screens/home_screen.dart';
import '../screens/login_screen.dart';
import '../screens/new_opd_screen.dart';
import '../screens/qr_display_screen.dart';
import '../screens/rejected_appointment_list_screen.dart';
import '../screens/splash_screen.dart';
import '../screens/unavailable_doctor_screen.dart';
import '../screens/unavailable_doctordetail_screen.dart';
import '../screens/view_profile_screen.dart';
import 'app_pages.dart';

GoRouter buildRouter(BuildContext context, String initialRoute) {
  final router = GoRouter(
    initialLocation: initialRoute,
    debugLogDiagnostics: true,
    routes: [

      GoRoute(
        path: AppPages.splashPath,
        name: AppPages.splashPath,
        builder: (context, state) {
          return SplashScreen();
        },
      ),
      GoRoute(
        path: AppPages.login,
        name: AppPages.login,
        builder: (context, state) {
          return LoginScreen();
        },
      ),
      GoRoute(
        path: AppPages.forgot,
        name: AppPages.forgot,
        builder: (context, state) {
          return ForgotPasswordScreen();
        },
      ),
      GoRoute(
        path: AppPages.homescreen,
        name: AppPages.homescreen,
        builder: (context, state) {
          return HomeScreen();
        },
      ),
      GoRoute(
        path: AppPages.addnewdoctorscreen,
        name: AppPages.addnewdoctorscreen,
        builder: (context, state) {
          return AddNewDocScreen();
        },
      ),
      GoRoute(
        path: AppPages.notificationscreen,
        name: AppPages.notificationscreen,
        builder: (context, state) {
          return NotificationHistoryScreen();
        },
      ),

      GoRoute(
        path: AppPages.appointmentlistscreen,
        name: AppPages.appointmentlistscreen,
        builder: (context, state) {
          return AppointmentListScreen();
        },
      ),

      GoRoute(
        path: AppPages.editprofilescreen,
        name: AppPages.editprofilescreen,
        builder: (context, state) {
          return EditProfileScreen();
        },
      ),
      GoRoute(
        path: AppPages.viewprofilescreen,
        name: AppPages.viewprofilescreen,
        builder: (context, state) {
          return ViewProfileScreen();
        },
      ),
      GoRoute(
        path: AppPages.changePasswordscreen,
        name: AppPages.changePasswordscreen,
        builder: (context, state) {
          return ChangePasswordActivity();
        },
      ),
      GoRoute(
        path: AppPages.qrCodeDisplayScreen,
        name: AppPages.qrCodeDisplayScreen,
        builder: (context, state) {
          return QrCodeDisplayScreen();
        },
      ),
      GoRoute(
        path: AppPages.doctoraddNewscreen,
        name: AppPages.doctoraddNewscreen,
        builder: (context, state) {
          return DoctorAddNewScreen();
        },
      ),
      GoRoute(
        path: AppPages.doctoreditNewscreen,
        name: AppPages.doctoreditNewscreen,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          return DoctorEditScreen(
            doctorId: extra['doctorId'],
            doctorCode: extra['doctorCode'],
          );
        },
      ),

      GoRoute(
        path: AppPages.doctorListingscreen,
        name: AppPages.doctorListingscreen,
        builder: (context, state) {
          return DoctorListingScreen();
        },
      ),


      GoRoute(
        path: AppPages.rejectedListing,
        name: AppPages.rejectedListing,
        builder: (context, state) {
          return RejectedAppointmentListDetailScreen();
        },
      ),
      GoRoute(
        path: AppPages.completedListing,
        name: AppPages.completedListing,
        builder: (context, state) {
          return CompleteAppointmentDetailScreen();
        },
      ),
      GoRoute(
        path: AppPages.appointmentListing,
        name: AppPages.appointmentListing,
        builder: (context, state) {
          return AppointmentListingScreen();
        },
      ),
      GoRoute(
        path: AppPages.facilityscreen,
        name: AppPages.facilityscreen,
        builder: (context, state) {
          return FacilitiesScreen();
        },
      ),
      GoRoute(
        path: AppPages.opdscreen,
        name: AppPages.opdscreen,
        builder: (context, state) {
          return CurrentOPDDetailScreen();
        },
      ),
      GoRoute(
        path: AppPages.appointmentlistdetailscreen,
        name: AppPages.appointmentlistdetailscreen,
        builder: (context, state) {
          final appointment = state.extra as AppointmentModel;
          return AppointmentListDetailScreen(appointment: appointment);
        },
      ),
      GoRoute(
        path: AppPages.unavailabledoctorscreen,
        name: AppPages.unavailabledoctorscreen,
        builder: (context, state) {
          final doctor = state.extra as UnavailableDoctorModel;
          return UnavailableDoctorDetailScreen(doctor: doctor);
        },
      ),
    ],
  );
  return router;
}
