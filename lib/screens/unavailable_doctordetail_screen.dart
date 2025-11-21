import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../model/user_model.dart';

import '../providers/dashProvider.dart';
import '../routing/app_pages.dart';

class UnavailableDoctorDetailScreen extends StatefulWidget {
  final UnavailableDoctorModel doctor;

  const UnavailableDoctorDetailScreen({super.key, required this.doctor});

  static const Color primaryText = Color(0xFF263238);
  static const Color lightText = Color(0xFF4A6572);
  static const Color iconColor = Color(0xFF42A5F5);

  @override
  State<UnavailableDoctorDetailScreen> createState() =>
      _UnavailableDoctorDetailScreenState();
}

class _UnavailableDoctorDetailScreenState
    extends State<UnavailableDoctorDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/login_background.jpg',
              fit: BoxFit.cover,
            ),
          ),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.5),
                    Colors.black.withOpacity(0.1),
                    Colors.white.withOpacity(0.9),
                    Colors.white.withOpacity(1.0),
                  ],
                  stops: const [0.0, 0.3, 0.5, 1.0],
                ),
              ),
            ),
          ),
          SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              20.0,
              MediaQuery.of(context).padding.top + kToolbarHeight + 120,
              20.0,
              20.0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  widget.doctor.doctorName,
                  style: const TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.w800,
                    color: UnavailableDoctorDetailScreen.lightText,
                  ),
                ),
                const Divider(height: 30, thickness: 1, color: Colors.black12),
                const Text(
                  'Schedule Details:',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    color: UnavailableDoctorDetailScreen.primaryText,
                  ),
                ),
                const SizedBox(height: 10),
                _buildDetailRow(
                  'Unavailable Date',
                  widget.doctor.dispUnavailDate,
                  Icons.calendar_month,
                  isImportant: true,
                ),
                const Divider(height: 1, thickness: 0.5, color: Colors.black12),
                _buildDetailRow(
                    'Schedule Time', widget.doctor.scheduleName, Icons.event),
                const Divider(height: 1, thickness: 0.5, color: Colors.black12),
                _buildDetailRow('Entry Date/Time', widget.doctor.entryDateTime,
                    Icons.access_time),
                const SizedBox(height: 40),
                _buildDeleteButton(),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDeleteButton() {
    return Align(
      alignment: Alignment.centerRight,
      child: GestureDetector(
        onTap: () {
          showCenterDialog(
            context,
            child: buildDeleteConfirmBox(context, () {
              Navigator.pop(context); // close confirmation box
              _deleteSchedule(context, remark: "Deleted by doctor");
            }),
          );
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: Colors.blue.withOpacity(0.15),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.blue.withOpacity(0.15),
                blurRadius: 12,
                spreadRadius: 1,
                offset: const Offset(0, 4),
              ),
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(0xFF2196F3),
                      Color(0xFF64B5F6),
                    ],
                  ),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.delete_outline_rounded,
                  color: Colors.white,
                  size: 18,
                ),
              ),
              const SizedBox(width: 10),
              const Text(
                "Delete",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void showCenterDialog(BuildContext context, {required Widget child}) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: "Close Dialog", // FIXED ERROR
      barrierColor: Colors.black.withOpacity(0.5),
      transitionDuration: const Duration(milliseconds: 250),
      pageBuilder: (_, __, ___) {
        return Center(
          child: Material(
            color: Colors.transparent,
            child: child,
          ),
        );
      },
    );
  }

  Widget buildDeleteConfirmBox(BuildContext context, VoidCallback onYes) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.80,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 15,
            spreadRadius: 1,
          )
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.delete_forever, color: Colors.red, size: 40),
          const SizedBox(height: 15),
          const Text("Delete Schedule?",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          const Text(
            "Are you sure you want to delete this schedule?",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 15, color: Colors.black54),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("No"),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton(
                  style:
                      ElevatedButton.styleFrom(backgroundColor: Colors.black),
                  onPressed: onYes,
                  child:
                      const Text("Yes", style: TextStyle(color: Colors.white)),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget buildLoaderBox(String message) {
    return Container(
      width: 250,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircularProgressIndicator(),
          const SizedBox(width: 20),
          Text(
            message,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          )
        ],
      ),
    );
  }

  Future<void> _deleteSchedule(BuildContext context,
      {required String remark}) async {
    final provider = Provider.of<DashboardProvider>(context, listen: false);

    showCenterDialog(context, child: buildLoaderBox("Deleting..."));

    bool success = await provider.deleteDoctorUnavailableSchedule(
      transId: widget.doctor.transId.toString(),
      deleteRemarks: remark,
      scheduleId: widget.doctor.scheduleId.toString(),
      unavailDate: widget.doctor.dispUnavailDate.replaceAll('-', '/'),
    );

    Navigator.pop(context);

    if (success) {
      showCenterDialog(context, child: buildLoaderBox("Refreshing..."));

      await provider.loadUnavailableDoctors();

      Navigator.pop(context);

      Future.delayed(const Duration(milliseconds: 300), () {
        context.go(AppPages.homescreen);
      });
    } else {}
  }

  Widget _buildDetailRow(String label, String value, IconData icon,
      {bool isImportant = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            size: 24,
            color: isImportant
                ? Colors.red.shade700
                : UnavailableDoctorDetailScreen.iconColor,
          ),
          const SizedBox(width: 15),
          SizedBox(
            width: 140,
            child: Text(
              "$label:",
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: isImportant
                    ? Colors.red.shade700
                    : UnavailableDoctorDetailScreen.primaryText,
                fontSize: 16,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                color: isImportant ? Colors.red.shade700 : Colors.black87,
                fontWeight: isImportant ? FontWeight.w600 : FontWeight.normal,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
