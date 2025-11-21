import 'package:flutter/material.dart';

// --- Color Constants (Mapping from previous context and XML intent) ---
const Color TOOLBAR_COLOR = Color(0xFF2F6F95); // Deep Blue/Teal for Toolbar
const Color COMPANY_GREEN = Color(0xFF1B5E20); // Dark Green for labels
const Color BACKGROUND_WHITE = Colors.white;

class DoctorScheduleScreen extends StatefulWidget {
  const DoctorScheduleScreen({super.key});

  @override
  State<DoctorScheduleScreen> createState() => _DoctorScheduleScreenState();
}

class _DoctorScheduleScreenState extends State<DoctorScheduleScreen> {
  // State to control the visibility of the loading indicator (ProgressBar in XML)
  bool _isLoading = false;

  // Placeholder data
  final String _doctorName = "Dr. Eleanor Vance, MD";
  final String _scheduleText = "Monday to Friday: 9:00 AM - 5:00 PM\n"
      "Saturday: 9:00 AM - 12:00 PM\n"
      "Sunday: Closed";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // The overall background color is white, matching android:background="@color/white"
      backgroundColor: BACKGROUND_WHITE,
      appBar: _buildCustomAppBar(context),
      body: Stack(
        // Use Stack to overlay the loading indicator (ProgressBar) on the content
        children: [
          _buildScheduleContent(),
          if (_isLoading)
            const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(TOOLBAR_COLOR),
              ),
            ),
        ],
      ),
    );
  }

  // --- Widget for the Custom AppBar (Toolbar) ---
  PreferredSizeWidget _buildCustomAppBar(BuildContext context) {
    return AppBar(
      // Set properties to mimic the custom Android toolbar
      automaticallyImplyLeading: false, // We handle the back button manually
      toolbarHeight: 56.0,
      backgroundColor: Colors.transparent, // Ensure the container handles the color
      elevation: 0, // Remove shadow
      flexibleSpace: Container(
        // This container acts as the LinearLayout with background="@drawable/toolbarbg"
        decoration: const BoxDecoration(
          color: TOOLBAR_COLOR, // Simulating toolbarbg color
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(left: 20.0), // Matches android:layout_marginLeft="20dp"
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // ImageView img_back (Back button)
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: const Padding(
                    padding: EdgeInsets.only(right: 20.0),
                    child: Icon(
                      Icons.arrow_back,
                      color: Colors.white,
                      size: 30, // Matches 30dp height/size intention
                    ),
                  ),
                ),

                // TextView txt_add_doctor (Title)
                const Text(
                  "Doctor Schedules",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18, // Slightly increased for readability
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --- Widget for the Scrollable Content ---
  Widget _buildScheduleContent() {
    // SingleChildScrollView mimics the Android ScrollView
    return SingleChildScrollView(
      child: Padding(
        // This Padding mimics the layout_marginStart/End/Top="15dp" on the inner LinearLayout
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // TextView txt_doctor_name
            const Padding(
              padding: EdgeInsets.only(top: 15.0), // layout_marginTop="15dp"
              child: Text(
                "Doctor Name",
                style: TextStyle(
                  fontFamily: 'Poppins', // Poppins font family used in XML
                  fontWeight: FontWeight.bold,
                  color: COMPANY_GREEN, // @color/company_green
                  fontSize: 16,
                ),
              ),
            ),

            // Placeholder for the actual doctor name (ID in XML was for this, not the label)
            Padding(
              padding: const EdgeInsets.only(top: 5.0),
              child: Text(
                _doctorName,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                ),
              ),
            ),

            // TextView "Available Schedule :"
            const Padding(
              padding: EdgeInsets.only(top: 15.0),
              child: Text(
                "Available Schedule :",
                style: TextStyle(
                  fontFamily: 'Poppins', // Poppins font family used in XML
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                  fontSize: 14,
                ),
              ),
            ),

            // TextView txt_Available_Schedule (The actual schedule details)
            Padding(
              padding: const EdgeInsets.only(top: 15.0),
              child: Text(
                _scheduleText,
                style: const TextStyle(
                  fontFamily: 'Poppins', // Poppins font family used in XML
                  color: Colors.black,
                  fontSize: 14,
                  height: 1.5, // Better line spacing for schedules
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
