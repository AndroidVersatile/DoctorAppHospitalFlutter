import 'package:flutter/material.dart';

// Custom Colors based on the Android XML
class CustomColors {
  static const Color primaryBlue = Color(0xFF34BBF5);
  static const Color darkGray = Color(0xFF666666);
  static const Color accentOrange = Color(0xFFECBB18);
  static const Color textBlack = Color(0xFF000000);
  static const Color lightGrayBg = Color(0xFFEEEEEE);
  static const Color companyBlue = Colors.blue; // Assuming a distinct blue for OPD
  static const Color approveGreen = Color(0xFF4CAF50);
  static const Color rejectRed = Color(0xFFF44336);
}
class AppoitmentItemExportScreen  extends StatelessWidget {
  const AppoitmentItemExportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColors.lightGrayBg,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(5.0),
          child: Card(
            // XML: app:cardCornerRadius="10dp", app:cardElevation="5dp"
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.0),
            ),
            elevation: 5,
            child: Container(
              // XML: android:background="@drawable/editbg" (simulated by Card styling)
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- TOP SECTION (Avatar, Info, Controls) ---
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Avatar Card (Fixed size 60x60, radius 30)
                      Card(
                        margin: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30.0),
                        ),
                        child: Container(
                          width: 60,
                          height: 60,
                          alignment: Alignment.center,
                          decoration: const BoxDecoration(
                            color: CustomColors.primaryBlue,
                            shape: BoxShape.circle,
                          ),
                          child: const Text(
                            'A',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 35,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),

                      // Patient Info (Expanded to take remaining space)
                      const SizedBox(width: 8.0),
                      Expanded(
                        // XML: android:layout_weight="1"
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Patient Name
                            const Text(
                              "Patient Name",
                              style: TextStyle(
                                color: CustomColors.darkGray,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 5.0),

                            // Date Row (Clock icon)
                            Row(
                              children: [
                                const Icon(
                                  Icons.access_time_filled,
                                  size: 20,
                                  color: CustomColors.accentOrange,
                                ),
                                const SizedBox(width: 5.0),
                                const Expanded(
                                  child: Text(
                                    "DD-MM-YYYY",
                                    style: TextStyle(
                                      color: CustomColors.accentOrange,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 5.0),

                            // Mobile No and Patient ID Row (Simulating RelativeLayout)
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Icon(
                                  Icons.call,
                                  size: 20,
                                  color: Colors.black, // Placeholder for icon color
                                ),
                                const SizedBox(width: 5.0),
                                const Text(
                                  "9**********",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 12,
                                  ),
                                ),
                                const Spacer(), // Pushes the ID box to the right

                                // Patient ID Tag
                                Container(
                                  // XML: android:background="@drawable/dash_rounded_orange"
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: CustomColors.accentOrange,
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: const Text(
                                    "ID : 000000",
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

                      // OPD or Approval/Reject Controls (Visibility controlled by state)
                      _buildControlSection(
                          opdVisible: false, approveRejectVisible: true),
                    ],
                  ),

                  // --- BOTTOM SECTION (Father Name, Age, Txn Date, Amount) ---
                  const SizedBox(height: 10.0),

                  // Father Name
                  const Text(
                    "Father Name",
                    style: TextStyle(
                      color: CustomColors.textBlack,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 5.0),

                  // Labels Row
                  const Row(
                    children: [
                      SizedBox(width: 5), // Match padding/margin start
                      SizedBox(
                        width: 30,
                        child: Text("Age",
                            style: TextStyle(
                                color: CustomColors.textBlack, fontSize: 12)),
                      ),
                      SizedBox(width: 5),
                      Expanded(
                        child: Text("Booking Date",
                            style: TextStyle(
                                color: CustomColors.textBlack, fontSize: 12)),
                      ),
                      SizedBox(
                        width: 100,
                        child: Text("Amount",
                            style: TextStyle(
                                color: CustomColors.textBlack, fontSize: 12)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5.0),

                  // Values Row
                  const Row(
                    children: [
                      SizedBox(width: 5), // Match padding/margin start
                      SizedBox(
                        width: 30,
                        child: Text("Age",
                            style: TextStyle(
                                color: CustomColors.textBlack, fontSize: 12)),
                      ),
                      SizedBox(width: 5),
                      Expanded(
                        child: Text("Txn Date",
                            style: TextStyle(
                                color: CustomColors.textBlack, fontSize: 12)),
                      ),
                      SizedBox(
                        width: 100,
                        child: Text("Amount",
                            style: TextStyle(
                                color: CustomColors.textBlack, fontSize: 12)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Helper function to build the right-side control section based on visibility flags
  Widget _buildControlSection(
      {required bool opdVisible, required bool approveRejectVisible}) {
    if (opdVisible) {
      // XML: ll_opd
      return Container(
        margin: const EdgeInsets.only(top: 5, right: 10),
        alignment: Alignment.topRight,
        child: Container(
          padding: const EdgeInsets.all(3.0),
          decoration: BoxDecoration(
            color: CustomColors.companyBlue.withOpacity(0.1),
            borderRadius: BorderRadius.circular(5),
            border: Border.all(color: CustomColors.companyBlue),
          ),
          child: Text(
            "OPD",
            style: TextStyle(
              color: CustomColors.companyBlue,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      );
    } else if (approveRejectVisible) {
      // XML: ll_approve_reject
      return Container(
        width: 44,
        margin: const EdgeInsets.only(top: 5),
        alignment: Alignment.center,
        child: Column(
          children: [
            // Approve Icon
            Container(
              width: 30,
              height: 30,
              margin: const EdgeInsets.only(bottom: 5),
              decoration: BoxDecoration(
                color: CustomColors.approveGreen.withOpacity(0.1),
                borderRadius: BorderRadius.circular(5),
              ),
              child: const Icon(
                Icons.check,
                color: CustomColors.approveGreen,
                size: 18,
              ),
            ),
            // Reject Icon
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: CustomColors.rejectRed.withOpacity(0.1),
                borderRadius: BorderRadius.circular(5),
              ),
              child: const Icon(
                Icons.close,
                color: CustomColors.rejectRed,
                size: 18,
              ),
            ),
          ],
        ),
      );
    }
    return const SizedBox.shrink();
  }
}
