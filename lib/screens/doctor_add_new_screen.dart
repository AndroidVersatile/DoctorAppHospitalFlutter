import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:flutter/services.dart';

import '../constants/app_cache.dart';
import '../model/HospitalModel.dart';
import '../model/user_model.dart';
import '../providers/loginProvider.dart';

class DoctorAddNewScreen extends StatefulWidget {
  const DoctorAddNewScreen({super.key});

  @override
  State<DoctorAddNewScreen> createState() => _DoctorAddNewScreenState();
}

// ------------ MAIN SCREEN -------------
class _DoctorAddNewScreenState extends State<DoctorAddNewScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController contactController = TextEditingController();
  final TextEditingController remarkController = TextEditingController();
  final TextEditingController qualificationController = TextEditingController();
  final TextEditingController feesController = TextEditingController();
  final TextEditingController bookingDaysController = TextEditingController();
  final TextEditingController seqController = TextEditingController(text: "3");

  final TextEditingController otherSpecializationController =
      TextEditingController();

  String? visitorType;
  List<SpecializationModel> specializationList = [];
  SpecializationModel? selectedSpeciality;
  List<ScheduleListModel> scheduleList = [];
  List<int> selectedScheduleIds = [];

  bool showOtherField = false;
  bool showOtherScheduleFields = false;
  File? selectedImage;
  String short_uploaded_imagepath = "";

  TimeOfDay? otherFromTime;
  TimeOfDay? otherToTime;

  String uploaded_imagepath = "";
  String resvalue = "";

  Future<TimeOfDay?> pickTime() async {
    return await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false),
          child: child!,
        );
      },
    );
  }

  final List<Map<String, String>> visitorTypes = [
    {"label": "Regular Faculty", "value": "R"},
    {"label": "Visiting Faculty", "value": "V"},
  ];

  @override
  void initState() {
    super.initState();
    loadSpecialization();
    loadSchedule();
    fetchSeqNo();
  }

  Future<void> fetchSeqNo() async {
    final provider = Provider.of<LoginProvider>(context, listen: false);

    final seq = await provider.getNextSeqNo();

    if (seq != null && seq.isNotEmpty) {
      setState(() {
        seqController.text = seq; // <-- UI पर सेट
      });
    }
  }

  // ---------------- LOAD SCHEDULE -----------------
  Future<void> loadSchedule() async {
    final provider = Provider.of<LoginProvider>(context, listen: false);

    scheduleList = await provider.fetchScheduleList();

    // ADD OTHER
    scheduleList.add(
      ScheduleListModel(
        scheduleId: -1,
        scheduleName: "Other",
        remarks: "",
        isActive: true,
        status: Status.ACTIVE,
        typee: Typee.NO,
        alertMessage: AlertMessage.EMPTY,
        scheduleNamee: "Other",
      ),
    );

    setState(() {});
  }

  // ---------------- LOAD SPECIALIZATION ---------------
  Future<void> loadSpecialization() async {
    final provider = Provider.of<LoginProvider>(context, listen: false);
    final data = await provider.fetchSpecializationList();
    setState(() => specializationList = data);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        title: const Text(
          "Add/Edit Doctor",
          style: TextStyle(
              color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF0097A7),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Container(
          padding: const EdgeInsets.all(25),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                buildLabel("Doctor Name"),
                buildTextField(nameController, "Doctor Name"),
                const SizedBox(height: 18),

                buildLabel("Contact No."),
                buildTextField(
                  contactController,
                  "Contact No",
                  isNumber: true,
                  maxLength: 10,
                ),

                const SizedBox(height: 18),

                buildLabel("Specialization"),
                specializationDropdown(),
                otherSpecializationField(),
                const SizedBox(height: 18),

                buildLabel("Seq. No."),
                buildTextField(seqController, "Seq No"),
                const SizedBox(height: 18),

                buildLabel("Visitor Type"),
                visitorTypeDropdown(),
                const SizedBox(height: 18),

                buildLabel("Visitor Remarks"),
                buildTextField(remarkController, "Visitor Remarks"),
                const SizedBox(height: 18),

                buildLabel("Qualification"),
                buildTextField(qualificationController, "Qualification"),
                const SizedBox(height: 18),

                buildLabel("Fees"),
                buildTextField(feesController, "Fees", prefix: "₹"),
                const SizedBox(height: 18),

                buildLabel("Schedule (Multiple Select)"),
                scheduleMultiSelectBox(),

                // ----------- 👇 MOVED "OTHER SCHEDULE" FIELDS HERE -----------
                if (showOtherScheduleFields) ...[
                  const SizedBox(height: 15),
                  buildLabel("Other Schedule From"),
                  const SizedBox(height: 5),
                  buildTimeBox(
                    label: otherFromTime == null
                        ? "Select Time"
                        : otherFromTime!.format(context),
                    onTap: () async {
                      final t = await pickTime();
                      if (t != null) {
                        setState(() => otherFromTime = t);
                      }
                    },
                  ),
                  const SizedBox(height: 12),
                  buildLabel("Other Schedule To"),
                  const SizedBox(height: 5),
                  buildTimeBox(
                    label: otherToTime == null
                        ? "Select Time"
                        : otherToTime!.format(context),
                    onTap: () async {
                      final t = await pickTime();
                      if (t != null) {
                        setState(() => otherToTime = t);
                      }
                    },
                  ),
                ],
                // -------------------------------------------------------------

                const SizedBox(height: 18),

                buildLabel("Booking Days"),
                buildTextField(bookingDaysController, "Booking Days"),
                const SizedBox(height: 30),

                // IMAGE PICK
                Center(
                  child: Column(
                    children: [
                      Container(
                        height: 150,
                        width: 150,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade400),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: selectedImage == null
                            ? const Center(
                                child: Icon(Icons.person_off_outlined,
                                    size: 70, color: Colors.grey),
                              )
                            : ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: uploaded_imagepath.isEmpty
                                    ? Image.file(selectedImage!,
                                        fit: BoxFit.cover)
                                    : Image.network(uploaded_imagepath,
                                        fit: BoxFit.cover),
                              ),
                      ),
                      const SizedBox(height: 5),
                      FloatingActionButton(
                        mini: true,
                        backgroundColor: Colors.orange,
                        onPressed: () {
                          showModalBottomSheet(
                            context: context,
                            builder: (_) => Container(
                              height: 120,
                              child: Column(
                                children: [
                                  ListTile(
                                    leading: Icon(Icons.camera_alt),
                                    title: Text("Camera"),
                                    onTap: () {
                                      Navigator.pop(context);
                                      pickImageFromCamera();
                                    },
                                  ),
                                  ListTile(
                                    leading: Icon(Icons.photo),
                                    title: Text("Gallery"),
                                    onTap: () {
                                      Navigator.pop(context);
                                      pickImage();
                                    },
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                        child: const Icon(Icons.upload),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    buildButton(
                      "Submit",
                      Colors.teal,
                      Colors.white,
                      () async => await validateForm(),
                    ),
                    const SizedBox(width: 20),
                    buildButton(
                      "Cancel",
                      Colors.red,
                      Colors.white,
                      () => Navigator.pop(context),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ------------------------- SPECIALIZATION -------------------------

  Widget specializationDropdown() {
    final otherItem = SpecializationModel(
      specialityId: -1,
      specialityName: "Other",
      remarks: "",
      status: Status.ACTIVE,
      isActive: true,
      lid: 0,
      regDtTime: "",
    );

    final allList = [...specializationList, otherItem];

    return DropdownButtonFormField<SpecializationModel>(
      value: selectedSpeciality,
      isExpanded: true,
      decoration: InputDecoration(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      ),
      hint: const Text("Select Speciality"),
      items: allList.map((s) {
        return DropdownMenuItem(
          value: s,
          child: Text(s.specialityName),
        );
      }).toList(),
      onChanged: (val) {
        setState(() {
          selectedSpeciality = val;
          showOtherField = val?.specialityId == -1;
          if (!showOtherField) otherSpecializationController.clear();
        });
      },
    );
  }

  pickImageFromCamera() async {
    final picker = ImagePicker();
    final XFile? pickedFile =
        await picker.pickImage(source: ImageSource.camera, imageQuality: 60);

    if (pickedFile != null) {
      selectedImage = File(pickedFile.path);
      await uploadSelectedImage(); // <-- upload immediately
    }
  }

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final XFile? pickedFile =
        await picker.pickImage(source: ImageSource.gallery, imageQuality: 60);

    if (pickedFile != null) {
      selectedImage = File(pickedFile.path);
      await uploadSelectedImage(); // <-- upload immediately
    }
  }

  Future<void> uploadSelectedImage() async {
    if (selectedImage == null) return;

    final provider = Provider.of<LoginProvider>(context, listen: false);

    final res = await provider.uploadDoctorImage(selectedImage!);

    if (res != null) {
      setState(() {
        short_uploaded_imagepath = res["ImagePath"] ?? "";
        uploaded_imagepath = res["ImageFullPath"] ?? "";
      });

      showMsg("Image Uploaded Successfully");
    } else {
      showMsg("Failed to upload image");
    }
  }

  Widget otherSpecializationField() {
    if (!showOtherField) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 12),
        buildLabel("Other Specialization"),
        const SizedBox(height: 5),
        TextField(
          controller: otherSpecializationController,
          decoration: InputDecoration(
            hintText: "Enter Specialization",
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ),
      ],
    );
  }

  // ----------------------- VISITOR TYPE -----------------------
  Widget visitorTypeDropdown() {
    return DropdownButtonFormField(
      value: visitorType,
      hint: const Text("--Select--"),
      decoration: InputDecoration(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      ),
      items: visitorTypes.map((type) {
        return DropdownMenuItem(
          value: type["value"],
          child: Text(type["label"]!),
        );
      }).toList(),
      onChanged: (v) => setState(() => visitorType = v),
    );
  }

  // ----------------------- SCHEDULE MULTI SELECT -----------------------
  Widget scheduleMultiSelectBox() {
    return InkWell(
      onTap: () => openScheduleBottomSheet(),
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
                  ? "None selected"
                  : "${selectedScheduleIds.length} Selected",
              style: const TextStyle(fontSize: 14),
            ),
            const Icon(Icons.arrow_drop_down),
          ],
        ),
      ),
    );
  }

  // ----------------------- UPDATED BOTTOM SHEET (OTHER FIELDS REMOVED) -----------------------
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
              height: MediaQuery.of(context).size.height * 0.65,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Schedule",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Expanded(
                    child: ListView.builder(
                      padding: EdgeInsets.zero,
                      itemCount: scheduleList.length,
                      itemBuilder: (context, index) {
                        final item = scheduleList[index];
                        final isSelected =
                            selectedScheduleIds.contains(item.scheduleId);

                        return Column(
                          children: [
                            CheckboxListTile(
                              dense: true,
                              contentPadding:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              title: Text(item.scheduleName),
                              value: isSelected,
                              controlAffinity: ListTileControlAffinity.leading,
                              onChanged: (checked) {
                                setSheetState(() {
                                  if (checked == true) {
                                    if (item.scheduleId == -1) {
                                      selectedScheduleIds.clear();
                                      selectedScheduleIds.add(-1);
                                      showOtherScheduleFields = true;
                                    } else {
                                      selectedScheduleIds.remove(-1);
                                      showOtherScheduleFields = false;
                                      selectedScheduleIds.add(item.scheduleId);
                                    }
                                  } else {
                                    selectedScheduleIds.remove(item.scheduleId);

                                    if (!selectedScheduleIds.contains(-1)) {
                                      showOtherScheduleFields = false;
                                    }
                                  }
                                });

                                setState(() {});
                              },
                            ),
                            const Divider(height: 1),
                          ],
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                        foregroundColor: Colors.white,   // <-- TEXT COLOR WHITE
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

  // ----------------------- TIME BOX -----------------------
  Widget buildTimeBox({required String label, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade400),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(fontSize: 14)),
            const Icon(Icons.access_time),
          ],
        ),
      ),
    );
  }

  // ----------------------- TEXTFIELD + BUTTON -----------------------
  Widget buildLabel(String text) => Text(
        text,
        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
      );

  Widget buildTextField(
    TextEditingController controller,
    String hint, {
    String? prefix,
    bool isNumber = false,
    int? maxLength,
  }) {
    return TextField(
      controller: controller,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      inputFormatters: isNumber
          ? [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(maxLength ?? 10),
            ]
          : [],
      decoration: InputDecoration(
        prefixText: prefix,
        hintText: hint,
        counterText: "", // remove counter
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  Widget buildButton(String text, Color bg, Color fg, VoidCallback onTap) {
    return SizedBox(
      width: 120,
      height: 45,
      child: ElevatedButton(
        style:
            ElevatedButton.styleFrom(backgroundColor: bg, foregroundColor: fg),
        onPressed: onTap,
        child: Text(text),
      ),
    );
  }

  // ----------------------- VALIDATE FORM -----------------------
  Future<void> validateForm() async {
    if (nameController.text.trim().isEmpty) {
      showMsg("Doctor Name is required");
      return;
    }
    if (qualificationController.text.trim().isEmpty) {
      showMsg("Qualification is required");
      return;
    }
    if (feesController.text.trim().isEmpty) {
      showMsg("Fees is required");
      return;
    }
    if (selectedScheduleIds.isEmpty) {
      showMsg("Please select schedule");
      return;
    }
    if (selectedSpeciality == null) {
      showMsg("Please select specialization");
      return;
    }

    final provider = Provider.of<LoginProvider>(context, listen: false);

    // ------------------- NEW SPECIALIZATION -------------------
    if (selectedSpeciality!.specialityId == -1) {
      final name = otherSpecializationController.text.trim();
      if (name.isEmpty) {
        showMsg("Other Specialization is required");
        return;
      }

      final int? newId =
          await provider.addNewSpecialization(specialityName: name);

      if (newId == null) {
        showMsg("Failed to add specialization");
        return;
      }

      final newItem = SpecializationModel(
        specialityId: newId,
        specialityName: name,
        remarks: "",
        status: Status.ACTIVE,
        isActive: true,
        lid: 0,
        regDtTime: "",
      );

      setState(() {
        specializationList.add(newItem);
        selectedSpeciality = newItem;
        showOtherField = false;
        otherSpecializationController.clear();
      });

      showMsg("Specialization added.");
    }

    // ------------------- NEW SCHEDULE -------------------
    if (selectedScheduleIds.contains(-1)) {
      if (otherToTime == null) {
        showMsg("Please select Other Schedule To Time");
        return;
      }

      // Only To Time will be stored as scheduleName (as you required)
      final scheduleName = otherToTime!.format(context);

      final int? newScheduleId =
          await provider.addEditSchedule(scheduleName: scheduleName);

      if (newScheduleId == null) {
        showMsg("Failed to add schedule");
        return;
      }

      // Replace temp id (-1) with actual new ID
      selectedScheduleIds.remove(-1);
      selectedScheduleIds.add(newScheduleId);

      showMsg("Schedule added.");
    }
    await submitDoctorData();
  }

  // ----------------------- SUBMIT DATA -----------------------
// ----------------------- SUBMIT DATA -----------------------
  Future<void> submitDoctorData() async {
    final name = nameController.text.trim();
    final contact = contactController.text.trim();
    final remark = remarkController.text.trim();
    final qualification = qualificationController.text.trim();
    final fees = feesController.text.trim();
    final bookingDays = bookingDaysController.text.trim();
    final visitor = visitorType ?? "";
    final specialityId = selectedSpeciality!.specialityId.toString();
    final scheduleIds = selectedScheduleIds.join(",");
    final hospitalId = await AppCache().getHospitalCode() ?? "";
    final photoImage = short_uploaded_imagepath;

    final provider = Provider.of<LoginProvider>(context, listen: false);

    showMsg("Saving...");

    final success = await provider.addNewDoctor(
      doctorName: name,
      contact: contact,
      qualification: qualification,
      fees: fees,
      visitType: visitor,
      specialityId: specialityId,
      scheduleIds: scheduleIds,
      hospitalId: hospitalId,
      remark: remark,
      bookingDays: bookingDays,
      photoImagePath: photoImage,
      seqNo: seqController.text.trim(), // <-- Correct Value
    );

    if (success) {
      showMsg("Doctor Added Successfully");

      // 🔥 All fields clear hogaye
      clearForm();
    } else {
      showMsg("Failed to Add Doctor");
    }
  }

  void clearForm() {
    nameController.clear();
    contactController.clear();
    remarkController.clear();
    qualificationController.clear();
    feesController.clear();
    bookingDaysController.clear();

    visitorType = null;
    selectedSpeciality = null;

    selectedScheduleIds.clear();

    otherFromTime = null;
    otherToTime = null;

    short_uploaded_imagepath = "";

    setState(() {});
  }

  void showMsg(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }
}
