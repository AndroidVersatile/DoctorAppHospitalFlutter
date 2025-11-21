import 'package:flutter/material.dart';

class DoctorsNotAvailabilityActivity extends StatefulWidget {
  @override
  _DoctorsNotAvailabilityActivityState createState() =>
      _DoctorsNotAvailabilityActivityState();
}

class _DoctorsNotAvailabilityActivityState
    extends State<DoctorsNotAvailabilityActivity> {
  TextEditingController _scheduleController = TextEditingController();
  TextEditingController _notAvailableDatesController = TextEditingController();
  bool _isLoading = false;
  List<String> _scheduleOptions = ['Option 1', 'Option 2', 'Option 3'];
  List<String> _selectedSchedules = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "Doctors Not Availability",
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Color(0xFF0590D1), // Assuming toolbarbg
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  margin: EdgeInsets.fromLTRB(15, 15, 15, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Doctor Name
                      Padding(
                        padding: EdgeInsets.only(top: 15),
                        child: Text(
                          "Doctor Name",
                          style: TextStyle(
                            color: Color(0xFF4CAF50), // Assuming company_green
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Poppins', // Assuming Poppins
                          ),
                        ),
                      ),
                      // Schedule
                      Padding(
                        padding: EdgeInsets.only(top: 15),
                        child: Text(
                          "Schedule",
                          style: TextStyle(
                            color: Color(0xFF666666), // color_666
                            fontSize: 14,
                          ),
                        ),
                      ),
                      Container(
                        height: 50,
                        margin: EdgeInsets.only(top: 5),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey), // bg_edit_text_border
                          borderRadius: BorderRadius.circular(5),
                        ),
                        padding: EdgeInsets.all(5),
                        child: DropdownButton<String>(
                          isExpanded: true,
                          hint: Text("Select Schedule"),
                          value: null,
                          items: _scheduleOptions.map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value),
                            );
                          }).toList(),
                          onChanged: (newValue) {

                          },
                        ),
                      ),
                      // Not Available Date's
                      Padding(
                        padding: EdgeInsets.only(top: 15),
                        child: Text(
                          "Not Available Date's",
                          style: TextStyle(
                            color: Color(0xFF666666),
                            fontSize: 14,
                          ),
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 5),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: TextFormField(
                          controller: _notAvailableDatesController,
                          minLines: 1,
                          maxLines: null,
                          decoration: InputDecoration(
                            hintText: "Not Available Date's",
                            hintStyle: TextStyle(color: Color(0xFFA8000000)),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                          ),
                          style: TextStyle(color: Colors.black, fontSize: 14),
                        ),
                      ),
                      // Submit Button
                      Container(
                        width: 150,
                        margin: EdgeInsets.only(top: 15),
                        child: ElevatedButton(
                          onPressed: () {
                            setState(() {
                              _isLoading = true;
                            });
                            Future.delayed(Duration(seconds: 2), () {
                              setState(() {
                                _isLoading = false;
                              });
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF6CB043),
                            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          ),
                          child: Text(
                            "Submit",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Progress Bar
          if (_isLoading)
            Center(
              child: CircularProgressIndicator(),
            ),
        ],
      ),
    );
  }
}