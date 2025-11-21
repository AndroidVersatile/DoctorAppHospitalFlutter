import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:my_doctor_app/screens/patient_detail_screen.dart' hide PatientDetailScreen;
import 'package:provider/provider.dart';
import '../model/user_model.dart';

import '../providers/dashProvider.dart';
import 'doctor_listing_screen.dart';

class AppointmentListDetailScreen extends StatefulWidget {
  final AppointmentModel appointment;
  const AppointmentListDetailScreen({super.key, required this.appointment});

  @override
  State<AppointmentListDetailScreen> createState() =>
      _AppointmentListDetailScreenState();
}

class _AppointmentListDetailScreenState
    extends State<AppointmentListDetailScreen> {
  @override
  Widget build(BuildContext context) {
    String? apprvRejStatus;

    final appt = widget.appointment;
    const Color primaryDark = Color(0xFF1B4F72);
    const Color primaryLight = Color(0xFF2F6F95);
    const Color bgColor = Color(0xFFF4F8FB);
    String formatDate(String? dateStr) {
      if (dateStr == null || dateStr.isEmpty) return 'N/A';
      try {
        final msDateRegex = RegExp(r"\/Date\((\d+)(?:[+-]\d+)?\)\/");
        if (msDateRegex.hasMatch(dateStr)) {
          final match = msDateRegex.firstMatch(dateStr);
          if (match != null) {
            final millis = int.parse(match.group(1)!);
            final date = DateTime.fromMillisecondsSinceEpoch(millis);
            return DateFormat('dd-MMM-yyyy hh:mm a').format(date);
          }
        }
        DateTime date;
        if (dateStr.contains('T')) {
          date = DateTime.parse(dateStr);
        } else {
          date = DateFormat('dd-MMM-yyyy hh:mm a').parse(dateStr);
        }
        return DateFormat('dd-MMM-yyyy hh:mm a').format(date);
      } catch (e) {
        return dateStr;
      }
    }
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [primaryDark, primaryLight],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: const Text(
          "Appointment Details",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 160),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader(LucideIcons.user, "Patient Information"),
            _buildDataCard({
              "Patient Id": appt.patientId,
              "Patient Name": appt.patientName,
              "Father Name": appt.fatherName,
              "Age": "${appt.age ?? ''}",
              "Gender": appt.gender,
              "Mobile No": appt.mobileNo,
              "Email": appt.mailId,
              "Address": "${appt.address ?? ''}, ${appt.city ?? ''}",
              "State": appt.stateName,
              "Pincode": "${appt.pincode ?? ''}",
            }),
            const SizedBox(height: 25),
            _buildSectionHeader(LucideIcons.stethoscope, "Doctor & Hospital"),
            _buildDataCard({
              "Doctor Name": appt.doctorName,
              "Hospital Name": appt.hospitalName,
              "Appointment For": appt.apptFor,
              "Appointment Date": formatDate(appt.apptDateTime),
              "Booking Date": formatDate(appt.bookingDateTime),
              "Status": appt.status,
            }),
            const SizedBox(height: 25),
            _buildSectionHeader(LucideIcons.creditCard, "Payment Details"),
            _buildDataCard({
              "Payment Mode": appt.paymode,
              "Transaction No": appt.transactionNo,
              "Paid Status": appt.dispIsPaid,
              "OPD Fee": "₹ ${appt.opdFee?.toStringAsFixed(2) ?? '0.00'}",
              "Lab Fee": "₹ ${appt.labFee?.toStringAsFixed(2) ?? '0.00'}",
              "Discount": "₹ ${appt.discount?.toStringAsFixed(2) ?? '0.00'}",
              "Final Amount":
              "₹ ${appt.finalPayableAmount?.toStringAsFixed(2) ?? '0.00'}",
            }, highlightKey: "Final Amount"),

            const SizedBox(height: 30),
          ],
        ),
      ),
      bottomSheet: (widget.appointment.apprvRejStatus == "P")
          ? Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        padding: const EdgeInsets.fromLTRB(20, 15, 20, 60),
        child: SafeArea(
          top: false,
          child: Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () => _handleApprovalAction("A"),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.check_circle, color: Colors.white),
                      SizedBox(width: 8),
                      Text("Approve", style: TextStyle(color: Colors.white)),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () => _handleApprovalAction("R"),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.cancel, color: Colors.white),
                      SizedBox(width: 8),
                      Text("Reject", style: TextStyle(color: Colors.white)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      )
          : null,

    );
  }
  void _handleApprovalAction(String status) async {
    final provider = Provider.of<DashboardProvider>(context, listen: false);
    final step1 = await provider.approveRejectAppointment(
      appointmentId: widget.appointment.appointmentId.toString(),
      status: status,
      remarks: "",
    );

    final bool step1Success = step1["IsSuccess"] == true;
    final String step1Message = step1["Message"] ?? "No message";

    _showMessageDialog(step1Message, isSuccess: step1Success);

    if (!step1Success) return;
    final step3 = await provider.sendHospitalNotification(
      patientId: widget.appointment.patientId.toString(),
      hospitalName: widget.appointment.hospitalName ?? "",
      notificationType: status ,
      appointmentId: widget.appointment.appointmentId.toString(),
      patientRegId: widget.appointment.patientRegId.toString(),
    );

    final bool step3Success = step3["IsSuccess"] == true;

    if (!step3Success) {
      print("Notification Failed: ${step3["Message"]}");
      return;
    }
    await provider.fetchAppointments();
    print("Appointment list refreshed");

    if (mounted) Navigator.pop(context);
  }

  void _showMessageDialog(String message, {bool isSuccess = true}) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          title: Row(
            children: [
              Icon(
                isSuccess ? Icons.check_circle : Icons.error,
                color: isSuccess ? Colors.green : Colors.red,
              ),
              const SizedBox(width: 10),
              Text(isSuccess ? "Success" : "Error"),
            ],
          ),
          content: Text(
            message,
            style: const TextStyle(fontSize: 15),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // close dialog only
              },
              child: const Text(
                "OK",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        );
      },
    );
  }


  Widget _buildSectionHeader(IconData icon, String title) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF2F6F95), Color(0xFF58A4C9)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 20),
          const SizedBox(width: 10),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildDataCard(Map<String, String?> data, {String? highlightKey}) {
    const Color evenRow = Color(0xFFF9FBFC);
    const Color borderColor = Color(0xFFB0BEC5);
    const Color highlightColor = Color(0xFF1B4F72);
    final entries = data.entries.toList();
    return Container(
      margin: const EdgeInsets.only(top: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor, width: 0.8),
      ),
      child: Table(
        columnWidths: const {
          0: FlexColumnWidth(3),
          1: FlexColumnWidth(4),
        },
        border: TableBorder.symmetric(
          inside: BorderSide(color: borderColor, width: 0.6),
        ),
        children: List.generate(entries.length, (i) {
          final e = entries[i];
          final isEven = i.isEven;
          final isHighlighted = e.key == highlightKey;

          return TableRow(
            decoration: BoxDecoration(
              color: isEven ? evenRow : Colors.white,
            ),
            children: [
              Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                child: Text(
                  e.key,
                  style: const TextStyle(
                    color: Color(0xFF555555),
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                child: GestureDetector(
                  onTap: () {
                    if (e.key == "Patient Id" && (e.value?.isNotEmpty ?? false)) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => PatientDetailScreen(patientId: e.value!),
                        ),
                      );
                    }
                  },
                  child: Text(
                    e.key == "Patient Id" ? (e.value ?? "N/A") : (e.value ?? "N/A"),
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      color: e.key == "Patient Id" ? Colors.blue : Colors.black,
                      fontWeight: e.key == "Patient Id" ? FontWeight.bold : FontWeight.w500,
                      decorationColor: e.key == "Patient Id" ? Colors.blue : Colors.black,
                      fontSize: 13.5,
                      decoration:
                      e.key == "Patient Id" ? TextDecoration.underline : TextDecoration.none,
                    ),
                  ),
                ),

              ),
            ],
          );
        }),
      ),
    );
  }
}


