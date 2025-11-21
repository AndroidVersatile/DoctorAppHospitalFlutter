import 'package:flutter/material.dart';

class CompleteAppointmentDetailsActivity extends StatefulWidget {
  @override
  _CompleteAppointmentDetailsActivityState createState() =>
      _CompleteAppointmentDetailsActivityState();
}

class _CompleteAppointmentDetailsActivityState
    extends State<CompleteAppointmentDetailsActivity> {
  // Sample data - replace with actual data
  String patientName = "Patient Name";
  String fatherName = "Father Name";
  String age = "00";
  String address = "Address";
  String mobileNo = "Mobile No";
  String gender = "Gender";
  String appointmentFor = "Appointment For";
  String doctorName = "Doctor Name";
  String schedule = "00:00:00";
  String appointmentDate = "00:00:00";
  String bookingDateTime = "00:00:00";
  String generateOPDDateTime = "00:00:00";
  String approveDate = "00:00:00";
  String transactionNo = "txn****";
  String actualHospitalFees = "00";
  String discount = "0.0";
  String internetHandleCharge = "00";
  String cashback = "00";
  String walletUsage = "00";
  String paidAmount = "Paid Amount";
  String status = "Approved";
  String id = "******";
  String queueNo = "Queue No";

  // Visibility flags
  bool showQueueNo = false;
  bool showDiscount = false;
  bool showInternetCharge = false;
  bool showCashback = false;
  bool showWalletUsage = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "Complete Appointment Details",
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Color(0xFF0590D1), // Assuming toolbarbg is blue
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.only(bottom: 20),
        child: Column(
          children: [
            // Patient Info Card
            Card(
              margin: EdgeInsets.fromLTRB(15, 10, 15, 10),
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              color: Color(0xFFE4F7FE),
              child: Padding(
                padding: EdgeInsets.all(10),
                child: Row(
                  children: [
                    Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Image.asset(
                        'assets/ic_launcher_round.png', // Replace with your asset
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Patient Name",
                            style: TextStyle(
                              color: Color(0xFF676769),
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 5),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "ID : $id",
                                style: TextStyle(
                                  color: Color(0xFFFB7657),
                                  fontSize: 12,
                                ),
                              ),
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                                decoration: BoxDecoration(
                                  color: Color(0xFF00796B), // Teal for Approved
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  status,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Personal Details
            Container(
              margin: EdgeInsets.fromLTRB(15, 10, 15, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Personal Details",
                    style: TextStyle(
                      color: Color(0xFF0590D1),
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  if (showQueueNo) _buildDetailRow("Queue No", queueNo),
                  _buildDetailRow("Patient Name", patientName),
                  _buildDetailRow("Father Name", fatherName),
                  _buildDetailRow("Age", age),
                  _buildDetailRow("Address", address),
                  _buildDetailRow("Mobile No", mobileNo),
                  _buildDetailRow("Gender", gender),
                ],
              ),
            ),
            // Appointment Details
            Container(
              margin: EdgeInsets.fromLTRB(15, 10, 15, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Appointment Details",
                    style: TextStyle(
                      color: Color(0xFF0590D1),
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  _buildDetailRow("Appointment For", appointmentFor),
                  _buildDetailRow("Doctor Name", doctorName),
                  _buildDetailRow("Schedule", schedule),
                  _buildDetailRow("Appointment Date", appointmentDate),
                  _buildDetailRow("Booking Date Time", bookingDateTime),
                  _buildDetailRow("Generate OPD Date & Time", generateOPDDateTime),
                  _buildDetailRow("Approve Date", approveDate),
                  _buildDetailRow("Transaction No", transactionNo),
                ],
              ),
            ),
            // Transaction Details
            Container(
              margin: EdgeInsets.fromLTRB(15, 10, 15, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Transaction Details",
                    style: TextStyle(
                      color: Color(0xFF0590D1),
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  _buildDetailRow("Actual hospital fees", actualHospitalFees),
                  if (showDiscount) _buildDetailRow("discount", discount),
                  if (showInternetCharge) _buildDetailRow("Internet handle Charge", internetHandleCharge),
                  if (showCashback) _buildDetailRow("Cashback", cashback),
                  if (showWalletUsage) _buildDetailRow("Wallet Usage", walletUsage),
                  _buildDetailRow("Paid Amount", paidAmount),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.only(top: 10),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                color: Color(0xFF666666),
                fontSize: 14,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: TextStyle(
                color: Color(0xFF666666),
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}