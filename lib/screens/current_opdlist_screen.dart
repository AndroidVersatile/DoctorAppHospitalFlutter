import 'package:flutter/material.dart';
import '../model/Appointment_model.dart';

import '../model/user_model.dart';

class CurrentOPDListScreen extends StatelessWidget {
  final List<OPDDetailModel> opdList;

  const CurrentOPDListScreen({
    super.key,
    required this.opdList,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEAF3F8),
      appBar: AppBar(
        title: const Text(
          "Current OPD List",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF2F6F95),
      ),

      body: opdList.isEmpty
          ? Center(
        child: Text(
          "No Current OPD Found!",
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey.shade600,
          ),
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: opdList.length,
        itemBuilder: (context, index) {
          final opd = opdList[index];

          return Container(
            margin: const EdgeInsets.only(bottom: 15),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.black12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 4,
                  offset: const Offset(0, 3),
                )
              ],
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                /// Patient Name
                Text(
                  opd.patientName,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1B4F72),
                  ),
                ),

                const SizedBox(height: 6),

                /// Father Name
                Row(
                  children: [
                    const Icon(Icons.account_circle, size: 18, color: Colors.grey),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        "S/O: ${opd.fatherName}",
                        style: const TextStyle(fontSize: 15),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 6),

                /// Age
                Row(
                  children: [
                    const Icon(Icons.cake, size: 18, color: Colors.grey),
                    const SizedBox(width: 6),
                    Text(
                      "Age: ${opd.age}",
                      style: const TextStyle(fontSize: 15),
                    ),
                  ],
                ),

                const SizedBox(height: 6),

                /// Doctor Name
                Row(
                  children: [
                    const Icon(Icons.person, size: 18, color: Colors.grey),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        "Dr. ${opd.doctorName}",
                        style: const TextStyle(fontSize: 15),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 6),

                /// Mobile Number
                Row(
                  children: [
                    const Icon(Icons.phone, size: 18, color: Colors.grey),
                    const SizedBox(width: 6),
                    Text(
                      opd.mobileNo,
                      style: const TextStyle(fontSize: 15),
                    ),
                  ],
                ),

                const SizedBox(height: 6),

                /// Appointment Date-Time
                Row(
                  children: [
                    const Icon(Icons.calendar_today,
                        size: 18, color: Colors.grey),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        opd.opdDateTime,
                        style: const TextStyle(fontSize: 15),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                /// Hospital Name Tag
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    opd.hospitalName,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.green,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
