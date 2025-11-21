import 'dart:io';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../model/user_model.dart';
import '../providers/loginProvider.dart';


class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({Key? key}) : super(key: key);

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  bool _isLoading = false;
  late Future<ViewGetEditProfileDetailsModel?> _futureProfile;

  // Controllers
  final _nameController = TextEditingController();
  final _adminController = TextEditingController();
  final _addressController = TextEditingController();
  final _pincodeController = TextEditingController();
  final _cityController = TextEditingController();
  final _mobileController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _ownerController = TextEditingController();
  final _ownerContactController = TextEditingController();
  final _beneficiaryController = TextEditingController();
  final _userNameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _itPersonController = TextEditingController();
  final _itMobileController = TextEditingController();
  final _remarksController = TextEditingController();
  final _opdothertimeController = TextEditingController();
  final _facilitiesController = TextEditingController();

  // Time Controllers
  final _opdMorningFromController = TextEditingController();
  final _opdMorningToController = TextEditingController();
  final _opdEveningFromController = TextEditingController();
  final _opdEveningToController = TextEditingController();

  // Picked images
  File? _panImage;
  File? _chequeImage;
  File? _gstImage;
  File? _hospImg1;
  File? _hospImg2;
  File? _hospImg3;

  @override
  void initState() {
    super.initState();
    final loginProvider = Provider.of<LoginProvider>(context, listen: false);
    _futureProfile = loginProvider.fetchEditViewDetails();
  }

  Future<File?> _pickImage() async {
    final picker = ImagePicker();
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt, color: Colors.teal),
              title: const Text("Camera"),
              onTap: () => Navigator.pop(context, ImageSource.camera),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library, color: Colors.teal),
              title: const Text("Gallery"),
              onTap: () => Navigator.pop(context, ImageSource.gallery),
            ),
          ],
        ),
      ),
    );

    if (source == null) return null;
    final picked = await picker.pickImage(source: source, imageQuality: 75);
    if (picked == null) return null;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Image Selected Successfully"),
        backgroundColor: Colors.teal,
      ),
    );

    return File(picked.path);
  }

  Widget _buildReadOnlyField(String label, TextEditingController controller) {
    return _buildTextField(label, controller, readOnly: true);
  }

  Widget _buildTextField(String label, TextEditingController controller,
      {bool readOnly = false, bool isTimeField = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: const TextStyle(color: Color(0xFFE75500), fontSize: 13)),
          const SizedBox(height: 4),
          TextFormField(
            controller: controller,
            readOnly: readOnly || isTimeField,
            onTap: isTimeField ? () => _selectTime(controller) : null,
            decoration: InputDecoration(
              filled: true,
              fillColor: const Color(0xFFF9F9F9),
              suffixIcon:
              isTimeField ? const Icon(Icons.access_time, color: Colors.teal) : null,
              contentPadding:
              const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(4.0),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _selectTime(TextEditingController controller) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      final formattedTime =
          "${picked.hourOfPeriod == 0 ? 12 : picked.hourOfPeriod}:${picked.minute.toString().padLeft(2, '0')} ${picked.period == DayPeriod.am ? "AM" : "PM"}";
      setState(() {
        controller.text = formattedTime;
      });
    }
  }

  Widget _buildImageTile(
      String title, String? imageUrl, File? pickedFile, Function(File) onPicked) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(color: Color(0xFFE75500), fontSize: 13)),
          const SizedBox(height: 5),
          Stack(
            alignment: Alignment.topRight,
            children: [
              Container(
                height: 120,
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: pickedFile != null
                    ? Image.file(pickedFile, fit: BoxFit.cover)
                    : (imageUrl != null && imageUrl.isNotEmpty)
                    ? Image.network(imageUrl, fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return const Center(
                          child: Icon(Icons.broken_image,
                              color: Colors.grey, size: 40));
                    })
                    : const Center(
                    child: Icon(Icons.broken_image,
                        color: Colors.grey, size: 40)),
              ),
              Positioned(
                right: 6,
                bottom: 6,
                child: GestureDetector(
                  onTap: () async {
                    final file = await _pickImage();
                    if (file != null) onPicked(file);
                  },
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: const BoxDecoration(
                      color: Colors.teal,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.upload,
                        size: 20, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _submitForm() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 2));
    setState(() => _isLoading = false);

    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
      content: Text("Profile Submitted Successfully!"),
      backgroundColor: Colors.green,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.teal,
        iconTheme: const IconThemeData(color: Colors.white), // back arrow white
        title: const Text(
          "My Profile",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white, // title white
          ),
        ),
      ),

      body: FutureBuilder<ViewGetEditProfileDetailsModel?>(
        future: _futureProfile,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
                child: CircularProgressIndicator(color: Colors.teal));
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data == null) {
            return const Center(child: Text("No data found"));
          }

          final data = snapshot.data!;
          _nameController.text = data.hospitalName ?? '';
          _adminController.text = data.administeredBy ?? '';
          _addressController.text = data.address ?? '';
          _pincodeController.text = data.pincode?.toString() ?? '';
          _cityController.text = data.city ?? '';
          _mobileController.text = data.mobileNo?.toString() ?? '';
          _phoneController.text = data.phoneNo ?? '';
          _emailController.text = data.mailId ?? '';
          _ownerController.text = data.administratorName ?? '';
          _ownerContactController.text = data.administratorContactNo ?? '';
          _beneficiaryController.text = data.beneficiaryName ?? '';
          _userNameController.text = data.userName ?? '';
          _passwordController.text = data.passwd ?? '';
          _itPersonController.text = data.itPersonName ?? '';
          _itMobileController.text = data.itMobileNo?.toString() ?? '';
          _opdothertimeController.text = data.opdTimeOther?.toString() ?? '';
          _remarksController.text = data.remarks ?? '';
          _facilitiesController.text = data.facility ?? '';
          _opdMorningFromController.text =
              data.opdTimingMorningFromForApp ?? '';
          _opdMorningToController.text = data.opdTimingMorningToForApp ?? '';
          _opdEveningFromController.text =
              data.opdTimingEveningFromForApp ?? '';
          _opdEveningToController.text = data.opdTimingEveningToForApp ?? '';

          return Stack(
            children: [
              SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 90),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      padding: const EdgeInsets.all(10),
                      decoration:
                      const BoxDecoration(color: Color(0xFFFCF8E3)),
                      child: const Text(
                        "Note: To make changes in your profile, please write us on support@mydoctor.org.in from your registered E-Mail ID.",
                        style: TextStyle(
                            color: Color(0xFF615751),
                            fontSize: 12,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                    _buildReadOnlyField("Name of Hospital", _nameController),
                    _buildReadOnlyField("Administered By", _adminController),
                    _buildReadOnlyField("Address", _addressController),
                    _buildReadOnlyField("Pincode", _pincodeController),
                    _buildReadOnlyField("City", _cityController),
                    _buildReadOnlyField("Hospital Reception Number", _mobileController),
                    _buildReadOnlyField("Reception Landline No.", _phoneController),
                    _buildReadOnlyField("Hospital Email ID", _emailController),
                    _buildReadOnlyField("Name of Owner", _ownerController),
                    _buildReadOnlyField("Owner Contact No.", _ownerContactController),
                    _buildReadOnlyField("Beneficiary Name", _beneficiaryController),
                    _buildReadOnlyField("User Name", _userNameController),
                    _buildReadOnlyField("Password", _passwordController),
                    _buildReadOnlyField("IT Person Name", _itPersonController),
                    _buildReadOnlyField("IT Person Contact", _itMobileController),

                    // ✅ Editable Time Fields
                    _buildTextField("OPD Morning From", _opdMorningFromController,
                        isTimeField: true),
                    _buildTextField("OPD Morning To", _opdMorningToController,
                        isTimeField: true),
                    _buildTextField("OPD Evening From", _opdEveningFromController,
                        isTimeField: true),
                    _buildTextField("OPD Evening To", _opdEveningToController,
                        isTimeField: true),

                    // ✅ Editable fields only for Remarks & Facilities
                    _buildTextField("OPD Other Time", _opdothertimeController),
                    _buildTextField("Remarks", _remarksController),
                    _buildTextField("Facilities", _facilitiesController),

                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 15),
                      child: Text("Hospital Documents",
                          style: TextStyle(
                              color: Color(0xFFE75500), fontSize: 14)),
                    ),
                    _buildImageTile("PAN Card", data.panCardFullImage,
                        _panImage, (f) => setState(() => _panImage = f)),
                    _buildImageTile("Cancelled Cheque",
                        data.cancelChequeFullImage, _chequeImage,
                            (f) => setState(() => _chequeImage = f)),
                    _buildImageTile("GST Registration", data.gstRegFullImage,
                        _gstImage, (f) => setState(() => _gstImage = f)),
                    _buildImageTile("Hospital Image 1",
                        data.hospitalPremisesFullImage, _hospImg1,
                            (f) => setState(() => _hospImg1 = f)),
                    _buildImageTile("Hospital Image 2",
                        data.hospitalPremisesFullImage2, _hospImg2,
                            (f) => setState(() => _hospImg2 = f)),
                    _buildImageTile("Hospital Image 3",
                        data.hospitalPremisesFullImage3, _hospImg3,
                            (f) => setState(() => _hospImg3 = f)),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
              if (_isLoading)
                Container(
                  color: Colors.black.withOpacity(0.3),
                  child: const Center(
                      child: CircularProgressIndicator(color: Colors.white)),
                ),
            ],
          );
        },
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ElevatedButton(
          onPressed: _isLoading ? null : _submitForm,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.teal,
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
          child: const Text("Submit",
              style: TextStyle(color: Colors.white, fontSize: 16)),
        ),
      ),
    );
  }
}