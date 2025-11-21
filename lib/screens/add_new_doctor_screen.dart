import 'package:flutter/material.dart';

class AddNewDocScreen extends StatefulWidget {
  const AddNewDocScreen({super.key});

  @override
  State<AddNewDocScreen> createState() => _AddNewDocScreenState();
}

class _AddNewDocScreenState extends State<AddNewDocScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController remarkController = TextEditingController();
  final TextEditingController contactController = TextEditingController();
  final TextEditingController qualificationController = TextEditingController();
  final TextEditingController feesController = TextEditingController();
  final TextEditingController otherSpecialityController = TextEditingController();

  String? selectedVisitorType;
  String? selectedSpeciality;
  String? selectedStatus;
  String? selectedBookingDay;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
        Container(
        height: kToolbarHeight,
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF16668F), // startColor
              Color(0xFF14AEA2), // endColor
            ],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
        ),
        child: Row(
          children: [
            SizedBox(width: 20),
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Icon(Icons.arrow_back, color: Colors.white, size: 28),
            ),
            SizedBox(width: 20),
            Text(
              "Add Doctor",
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      )
      ,
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Profile Image
                  Center(
                    child: Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(50),
                          ),
                          child: Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                              color: const Color(0xFF0073B1), // company_blue
                              borderRadius: BorderRadius.circular(50),
                            ),
                            padding: const EdgeInsets.all(5),
                            child: const Icon(Icons.person, color: Colors.white, size: 60),
                          ),
                        ),
                        Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                          child: Container(
                            width: 30,
                            height: 30,
                            decoration: const BoxDecoration(
                              color: Color(0xFF6CB043), // company_green
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.upload, size: 15, color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 15),
                  _buildLabel("Doctor Name"),
                  _buildInputField("Doctor Name", nameController),

                  _buildLabel("Visitor Type"),
                  _buildDropdown(['Select', 'Type 1', 'Type 2'], (v) {
                    setState(() => selectedVisitorType = v);
                  }),

                  _buildLabel("Visitor Remark"),
                  _buildInputField("Visitor Remark", remarkController),

                  _buildLabel("Contact No"),
                  _buildInputField("Contact No", contactController,
                      keyboardType: TextInputType.number),

                  _buildLabel("Qualification"),
                  _buildInputField("Qualification", qualificationController),

                  _buildLabel("Fees (in Rupees)"),
                  _buildInputField("Fees (in Rupees)", feesController,
                      keyboardType: TextInputType.number),

                  _buildLabel("Speciality"),
                  _buildDropdown(['Cardiology', 'Neurology', 'Other'], (v) {
                    setState(() {
                      selectedSpeciality = v;
                    });
                  }),

                  if (selectedSpeciality == 'Other')
                    _buildInputField("Other Specialization", otherSpecialityController),

                  _buildLabel("Schedule"),
                  _buildDropdown(['Morning', 'Evening', 'Full Day'], (_) {}),

                  _buildLabel("Booking Days"),
                  _buildDropdown(['Mon-Fri', 'Sat-Sun'], (v) {
                    setState(() => selectedBookingDay = v);
                  }),

                  const SizedBox(height: 15),
                  Center(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF6CB043),
                        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
                      ),
                      onPressed: () {},
                      child: const Text(
                        "Add Doctor",
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 5, top: 10),
      child: Text(
        text,
        style: const TextStyle(color: Color(0xFF666666), fontSize: 14),
      ),
    );
  }

  Widget _buildInputField(String hint, TextEditingController controller,
      {TextInputType keyboardType = TextInputType.text}) {
    return Container(
      margin: const EdgeInsets.only(top: 5),
      height: 50,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade400),
        borderRadius: BorderRadius.circular(4),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          hintText: hint,
          contentPadding: const EdgeInsets.symmetric(horizontal: 10),
          border: InputBorder.none,
        ),
      ),
    );
  }

  Widget _buildDropdown(List<String> items, ValueChanged<String?> onChanged) {
    return Container(
      margin: const EdgeInsets.only(top: 5),
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade400),
        borderRadius: BorderRadius.circular(4),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: items.contains(selectedVisitorType) ? selectedVisitorType : null,
          hint: const Text("Select"),
          isExpanded: true,
          items: items
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
