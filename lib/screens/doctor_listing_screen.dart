import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../model/HospitalModel.dart';
import '../model/user_model.dart';
import '../providers/loginProvider.dart';
import 'doctor_edit_screen.dart';

class DoctorListingScreen extends StatefulWidget {
  const DoctorListingScreen({super.key});

  @override
  State<DoctorListingScreen> createState() => _DoctorListingScreenState();
}

  class _DoctorListingScreenState extends State<DoctorListingScreen> {
    final Color primaryDarkBlue = const Color(0xFF0E6E8E);
    final Color accentOrange = const Color(0xFFFF7F56);
    final Color textRed = const Color(0xFFE74C3C);
    final Color rowColorEven = Colors.white;
    final Color rowColorOdd = const Color(0xFFF2F9F8);

    List<DocListingModel> doctorList = [];
    List<DocListingModel> filteredList = [];

    int currentPage = 1;
    int rowsPerPage = 10;

    @override
    void initState() {
      super.initState();

      Future.delayed(Duration.zero, () async {
        final provider = Provider.of<LoginProvider>(context, listen: false);
        await provider.loadDoctorList();

        setState(() {
          doctorList = provider.doctorList;
          filteredList = doctorList;
        });
      });
    }

    // SEARCH
    void searchDoctor(String query) {
      query = query.toLowerCase();

      setState(() {
        filteredList = doctorList.where((doc) {
          return doc.doctorName.toLowerCase().contains(query) ||
              doc.doctorCode.toLowerCase().contains(query) ||
              doc.mobileNo.toString().contains(query) ||
              doc.specialityName.toLowerCase().contains(query);
        }).toList();

        currentPage = 1; // reset page on search
      });
    }

    List<DocListingModel> get paginatedList {
      int start = (currentPage - 1) * rowsPerPage;
      int end = start + rowsPerPage;
      return filteredList.sublist(
          start, end > filteredList.length ? filteredList.length : end);
    }

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 1,
          title: const Text(
            "Doctor List",
            style: TextStyle(
              color: Color(0xFF0FABC1),
              fontWeight: FontWeight.bold,
              fontSize: 22,
            ),
          ),
        ),
        body: filteredList.isEmpty
            ? const Center(child: CircularProgressIndicator())
            : Column(
          children: [
            _buildSearchBar(),

            const SizedBox(height: 10),

            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: _buildDoctorTable(),
              ),
            ),

            _buildPaginationControls(), // ⭐ PAGINATION BUTTONS
            const SizedBox(height: 8),
          ],
        ),
      );
    }

    // SEARCH BAR
    Widget _buildSearchBar() {
      return Container(
        padding: const EdgeInsets.all(14),
        margin: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: const Color(0xFFF8F9FA),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Row(
          children: [
            const Icon(Icons.search, color: Colors.grey),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                onChanged: searchDoctor,
                decoration: const InputDecoration(
                  hintText: "Search doctor",
                  border: InputBorder.none,
                ),
              ),
            ),
          ],
        ),
      );
    }

    // DATA TABLE
    Widget _buildDoctorTable() {
      return DataTable(
        headingRowColor: MaterialStateProperty.all(primaryDarkBlue),
        headingTextStyle: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 13,
        ),
        columnSpacing: 24,
        horizontalMargin: 16,
        columns: const [
          DataColumn(label: Text("Action")),
          DataColumn(label: Text("Doctor Code")),
          DataColumn(label: Text("Doctor Name")),
          DataColumn(label: Text("Seq")),
          DataColumn(label: Text("Mobile")),
          DataColumn(label: Text("Type")),
          DataColumn(label: Text("Speciality")),
          DataColumn(label: Text("Availability")),
        ],
        rows: List.generate(paginatedList.length, (index) {
          final doc = paginatedList[index];
          final rowColor = index.isEven ? rowColorOdd : rowColorEven;

          return DataRow(
            color: MaterialStateProperty.all(rowColor),
            cells: [
              DataCell(
                Row(
                  children: [
                    _buildActionIcon(
                      Icons.visibility_off,
                      Colors.red,
                          () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DoctorNotAvailabilityScreen(
                              doctorId: doc.doctorId,   // doctorId pass
                              doctorCode: doc.doctorCode, // doctorCode bhi pass
                            ),
                          ),
                        );
                      },
                    ),

                    const SizedBox(width: 6),
                    _buildActionIcon(
                      Icons.edit,
                      Colors.orange,
                          () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DoctorEditScreen(
                              doctorId: doc.doctorId,       // ← pass doctorId
                              doctorCode: doc.doctorCode,   // ← pass doctorCode
                            ),
                          ),
                        );
                      },
                    ),

                    const SizedBox(width: 6),
                    _buildActionIcon(Icons.delete, Colors.red, () async {
                      final confirm = await showDialog<bool>(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text("Confirm Delete"),
                          content: const Text("Are you sure you want to delete this doctor?"),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context, false),
                              child: const Text("Cancel"),
                            ),
                            TextButton(
                              onPressed: () => Navigator.pop(context, true),
                              child: const Text("Delete"),
                            ),
                          ],
                        ),
                      );

                      if (confirm != null && confirm) {
                        // User confirmed delete
                        final result = await context.read<LoginProvider>().DeleteDoctor(
                          doctorID: doc.doctorId.toString(),
                          context: context,
                        );

                        if (result != null) {
                          // Success, remove doctor from list
                          setState(() {
                            doctorList.removeWhere((d) => d.doctorId == doc.doctorId);
                            filteredList = doctorList;
                          });
                        }
                      }
                    }),
                  ],
                ),
              ),
              DataCell(
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            PatientDetailScreen(patientId: doc.doctorCode,
                            ),
                      ),
                    );
                  },
                  child: Text(
                    doc.doctorCode,
                    style: TextStyle(
                      color: textRed,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ),

              DataCell(Text(
                doc.doctorName,
                style: const TextStyle(
                  color: Colors.blue,
                ),
              )),
              DataCell(Text(doc.docSeqNo.toString())),
              DataCell(Text(doc.mobileNo.toString())),
              DataCell(Text(doc.dispType)),
              DataCell(Text(doc.specialityName)),
              DataCell(
                Row(
                  children: [
                    Icon(
                      Icons.circle,
                      color: doc.todaysAvailability.toLowerCase() == "available"
                          ? Colors.green
                          : Colors.red,
                      size: 14,
                    ),
                    const SizedBox(width: 6),
                    Text(doc.todaysAvailability),
                  ],
                ),
              ),
            ],
          );
        }),
      );
    }

    // PAGINATION (Previous / Next)
    Widget _buildPaginationControls() {
      int totalPages = (filteredList.length / rowsPerPage).ceil();

      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ElevatedButton(
            onPressed: currentPage > 1
                ? () {
              setState(() => currentPage--);
            }
                : null,
            child: const Text("Previous"),
          ),
          const SizedBox(width: 20),
          Text("Page $currentPage of $totalPages",
              style: const TextStyle(fontSize: 16)),
          const SizedBox(width: 20),
          ElevatedButton(
            onPressed: currentPage < totalPages
                ? () {
              setState(() => currentPage++);
            }
                : null,
            child: const Text("Next"),
          ),
        ],
      );
    }

    Widget _buildActionIcon(IconData icon, Color color, VoidCallback onTap) {
      return GestureDetector(
        onTap: onTap,
        child: Icon(
          icon,
          color: color,
          size: 28,
        ),
      );
    }

  }
///
const Color primaryDark = Color(0xFF1B4F72);
const Color primaryLight = Color(0xFF2F6F95);

class PatientDetailScreen extends StatefulWidget {
  final String patientId; // this is doctorCode

  const PatientDetailScreen({super.key, required this.patientId});

  @override
  State<PatientDetailScreen> createState() => _PatientDetailScreenState();
}

class _PatientDetailScreenState extends State<PatientDetailScreen> {
  DocDetailsIdModel? patient;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final provider = Provider.of<LoginProvider>(context, listen: false);

    final result = await provider.fetchDocDetailsIdList(widget.patientId);

    setState(() {
      patient = result;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: primaryDark,
        title: const Text("Doctor Profile",
            style: TextStyle(fontWeight: FontWeight.w600, color: Colors.white)),
        iconTheme: IconThemeData(color: Colors.white),
      ),

      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : patient == null
          ? Center(
        child: Image.asset("assets/no-data.png", height: 200),
      )
          : SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),

            // PHOTO
            Center(
              child: CircleAvatar(
                radius: 55,
                backgroundColor: Colors.white,
                child: CircleAvatar(
                  radius: 50,
                  backgroundImage: NetworkImage(
                    patient!.doctorFullImage.isNotEmpty
                        ? patient!.doctorFullImage
                        : "http://mydoctor.versatileitsolution.com/hospitalpanel/design_img/icon-user2.png",
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            // NAME
            Text(
              patient!.doctorName,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: primaryDark,
              ),
            ),

            const SizedBox(height: 4),

            // ID
            Text(
              "Doctor ID: ${patient!.doctorId}",
              style: const TextStyle(
                fontSize: 15,
                color: Colors.black54,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 20),

            // DETAILS CARD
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
                    detailTile(Icons.person_outline, "Doctor Code",
                        patient!.doctorCode),
                    detailTile(Icons.person, "Doctor Name",
                        patient!.doctorName),
                    detailTile(Icons.schedule, "Schedule",
                        patient!.doctorSchedule),
                    detailTile(Icons.phone, "Mobile No",
                        patient!.mobileNo.toString()),
                    detailTile(Icons.email_outlined, "Type",
                        patient!.type),
                    detailTile(Icons.local_hospital, "Speciality",
                        patient!.specialityName),
                    detailTile(Icons.school, "Qualification",
                        patient!.qualification),
                    detailTile(Icons.money, "Fees",
                        patient!.fees.toString()),
                    detailTile(Icons.calendar_today, "Booking Days",
                        patient!.bookingDays.toString()),
                    detailTile(Icons.info, "Status", patient!.status),
                    detailTile(Icons.comment, "Visitor Remarks",
                        patient!.visitorRemarks),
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
                Text(title,
                    style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        color: Colors.black54)),
                const SizedBox(height: 3),
                Text(value,
                    style: const TextStyle(
                        fontSize: 16, color: Colors.black87)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
///



class DoctorNotAvailabilityScreen extends StatefulWidget {
  final int doctorId;       // Model se int aayega
  final String doctorCode;  // Model se String aayega

  const DoctorNotAvailabilityScreen({
    super.key,
    required this.doctorId,
    required this.doctorCode,
  });

  @override
  State<DoctorNotAvailabilityScreen> createState() =>
      _DoctorNotAvailabilityScreenState();
}

class _DoctorNotAvailabilityScreenState
    extends State<DoctorNotAvailabilityScreen> {

  // Dropdown ke liye variable (UI ke liye Code use karenge)
  String? initialDoctorCode;

  List<ScheduleListModel> scheduleList = [];

  /// 🔥 MULTIPLE SELECT LIST (For Schedule IDs)
  List<int> selectedScheduleIds = [];

  /// MULTIPLE DATES
  List<DateTime> selectedDates = [];

  @override
  void initState() {
    super.initState();
    // Widget se data lekar local variable mein set karein
    initialDoctorCode = widget.doctorCode;
    loadScheduleList();
  }

  Future<void> loadScheduleList() async {
    // Listen: false zaroori hai initState mein
    final provider = Provider.of<LoginProvider>(context, listen: false);
    scheduleList = await provider.fetchScheduleList();

    // Ensure UI updates after data loads
    if (mounted) {
      setState(() {});
    }
  }

  /// PICK SINGLE DATE
  Future<void> pickSingleDate(Function(DateTime) onSelected) async {
    final DateTime now = DateTime.now();

    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 1),
    );

    if (picked != null) {
      onSelected(picked);
    }
  }

  /// 🔥 SUBMIT BUTTON
  void submitData(BuildContext context) async {
    // Debug prints
    print("Selected Doctor ID: ${widget.doctorId}");
    print("Selected Schedule IDs: $selectedScheduleIds");
    print("Selected Dates: $selectedDates");

    if (selectedScheduleIds.isEmpty || selectedDates.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select Schedule and Dates")),
      );
      return;
    }

    // Convert int list to string list
    List<String> scheduleIdsStr =
    selectedScheduleIds.map((e) => e.toString()).toList();

    // Convert DateTime list to string list in yyyy-MM-dd format
    List<String> unAvailDatesStr =
    selectedDates.map((e) => e.toIso8601String().split('T').first).toList();

    // Provider call
    // Note: Hum seedha widget.doctorId use kar rahe hain kyunki wo change nahi hua hai
    final result = await context.read<LoginProvider>().saveDoctorUnAvailableSchedule(
      doctorID: widget.doctorId.toString(), // Int ko String mein convert kiya API ke liye
      scheduleIds: scheduleIdsStr,
      unAvailDates: unAvailDatesStr,
      context: context,  // ✅ Required

    );

    if (result != null) {
      // Success
      print("✅ Message: ${result['message']}");
      if(mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Success: ${result['message']}")),
        );
        Navigator.pop(context); // Go back on success
      }
    } else {
      // Failure
      print("❌ Failed to save unavailable schedule");
      if(mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Failed to save data")),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<LoginProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Doctors Not Availability"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.teal,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Card(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // --- DOCTOR DROPDOWN (READ ONLY) ---
                const Text("Doctor List",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 6),
                IgnorePointer(
                  ignoring: true, // User change nahi kar payega
                  child: DropdownButtonFormField<String>(
                    value: initialDoctorCode, // Value widget se aayi hai
                    decoration: _inputDecoration(),
                    // Validation to prevent crash if list is empty or value matches nothing
                    items: provider.doctorList.map((doc) {
                      return DropdownMenuItem(
                        value: doc.doctorCode,
                        child: Text(doc.doctorName),
                      );
                    }).toList(),
                    onChanged: (val) {},
                  ),
                ),

                const SizedBox(height: 20),

                // --- SCHEDULE SELECT ---
                const Text("Schedule",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 6),
                scheduleMultiSelectBox(),

                const SizedBox(height: 20),

                // --- DATE SELECT ---
                const Text("Not Available Date's",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 6),
                dateMultiSelectBox(),

                const SizedBox(height: 35),

                // --- ACTION BUTTONS ---
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 130,
                      child: ElevatedButton(
                        onPressed: () {
                          submitData(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        child: const Text("Submit"),
                      ),
                    ),
                    const SizedBox(width: 16),
                    SizedBox(
                      width: 130,
                      child: ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        child: const Text("Cancel"),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --------------------------------------------------------------------
  // 🔥 MULTI DATE SELECT BOX (Same as your code)
  // --------------------------------------------------------------------
  Widget dateMultiSelectBox() {
    return InkWell(
      onTap: openDateBottomSheet,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey.shade300),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                selectedDates.isEmpty
                    ? "Select Dates"
                    : selectedDates.join(', '), // Shows selected dates
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.black87,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Container(
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(6),
              child: const Icon(
                Icons.calendar_month,
                color: Colors.blue,
                size: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void openDateBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return Container(
              padding: const EdgeInsets.all(16),
              height: MediaQuery.of(context).size.height * 0.60,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Select Dates",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerRight,
                    child: ElevatedButton(
                      onPressed: () {
                        pickSingleDate((date) {
                          setSheetState(() => selectedDates.add(date));
                          setState(() {}); // Main UI update
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal, // Button background color
                        foregroundColor: Colors.white, // Text color
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12), // Rounded corners
                        ),
                        elevation: 4, // Shadow
                      ),
                      child: const Text("Add Date"),
                    )

                  ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: selectedDates.length,
                      itemBuilder: (context, index) {
                        DateTime dt = selectedDates[index];
                        return ListTile(
                          leading: const Icon(Icons.event),
                          title: Text("${dt.day}-${dt.month}-${dt.year}"),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              setSheetState(() {
                                selectedDates.removeAt(index);
                              });
                              setState(() {}); // Main UI update
                            },
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text("Done"),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  // --------------------------------------------------------------------
  // 🔥 SCHEDULE MULTI SELECT BOX
  // --------------------------------------------------------------------
  Widget scheduleMultiSelectBox() {
    return InkWell(
      onTap: openScheduleBottomSheet,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade400),
          borderRadius: BorderRadius.circular(6),
          color: Colors.white,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              selectedScheduleIds.isEmpty
                  ? "Select Schedule"
                  : "${selectedScheduleIds.length} Selected",
              style: const TextStyle(fontSize: 14),
            ),
            const Icon(Icons.arrow_drop_down),
          ],
        ),
      ),
    );
  }

  void openScheduleBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return Container(
              padding: const EdgeInsets.all(16),
              height: MediaQuery.of(context).size.height * 0.60,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Select Schedule",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  scheduleList.isEmpty
                      ? const Center(child: Text("No Schedules Found"))
                      : Expanded(
                    child: ListView.builder(
                      itemCount: scheduleList.length,
                      itemBuilder: (context, index) {
                        final item = scheduleList[index];
                        final isSelected =
                        selectedScheduleIds.contains(item.scheduleId);
                        return CheckboxListTile(
                          value: isSelected,
                          title: Text(item.scheduleName),
                          onChanged: (bool? value) {
                            setSheetState(() {
                              if (value == true) {
                                selectedScheduleIds.add(item.scheduleId);
                              } else {
                                selectedScheduleIds.remove(item.scheduleId);
                              }
                            });
                            setState(() {});
                          },
                        );
                      },
                    ),
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text("Done"),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  InputDecoration _inputDecoration() {
    return InputDecoration(
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(6)),
      contentPadding:
      const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
    );
  }
}





