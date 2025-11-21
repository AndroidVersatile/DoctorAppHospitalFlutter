import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../model/Appointment_model.dart';
import '../providers/dashProvider.dart';

const Color primaryDark = Color(0xFF1B4F72);
const Color primaryLight = Color(0xFF2F6F95);

class PatientDetailScreen extends StatefulWidget {
  final String patientId;

  const PatientDetailScreen({super.key, required this.patientId});

  @override
  State<PatientDetailScreen> createState() => _PatientDetailScreenState();
}

class _PatientDetailScreenState extends State<PatientDetailScreen> {
  PatientDetailModel? patient;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final provider = Provider.of<DashboardProvider>(context, listen: false);
    final result = await provider.loadPatientDetail(widget.patientId);

    if (result["IsSuccess"] == true) {
      setState(() {
        patient = PatientDetailModel.fromJson(result["Data"]);
        isLoading = false;
      });
    } else {
      setState(() => isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result["Message"] ?? "Something went wrong")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: primaryDark,
        title: const Text(
          "Patient Details",
          style: TextStyle(fontWeight: FontWeight.w600, color: Colors.white),
        ),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : patient == null
              ? Center(
                  child: Image.asset(
                  "assets/no-data.png",
                  height: 200,
                ))
              : SingleChildScrollView(
                  child: Column(
                    children: [
                      const SizedBox(height: 20),
                      Center(
                        child: CircleAvatar(
                          radius: 55,
                          backgroundColor: Colors.white,
                          child: CircleAvatar(
                            radius: 50,
                            backgroundImage:
                                NetworkImage(patient!.patientProfileImage),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        patient!.patientName,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: primaryDark,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Patient ID: ${patient!.patientId}",
                        style: const TextStyle(
                          fontSize: 15,
                          color: Colors.black54,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Column(
                            children: [
                              detailTile(Icons.person_outline, "Father Name",
                                  patient!.fatherName),
                              detailTile(Icons.cake_outlined, "Age",
                                  patient!.age.toString()),
                              detailTile(Icons.male, "Gender", patient!.gender),
                              detailTile(Icons.phone_android, "Mobile",
                                  patient!.mobileNo),
                              detailTile(Icons.email_outlined, "Email",
                                  patient!.mailId),
                              detailTile(Icons.location_on_outlined, "Address",
                                  "${patient!.address}, ${patient!.city}"),
                              detailTile(Icons.pin_drop_outlined, "Pincode",
                                  patient!.pincode.toString()),
                              detailTile(Icons.calendar_today_outlined,
                                  "Reg Date", patient!.regDateTime),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 50),
                    ],
                  ),
                ),
    );
  }

  Widget detailTile(IconData icon, String title, String value) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: primaryLight.withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 22, color: primaryDark),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color: Colors.black54),
                ),
                const SizedBox(height: 3),
                Text(
                  value,
                  style: const TextStyle(fontSize: 16, color: Colors.black87),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
