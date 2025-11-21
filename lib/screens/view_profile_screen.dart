import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import '../model/user_model.dart';
import '../providers/loginProvider.dart';


class ViewProfileScreen extends StatefulWidget {
  const ViewProfileScreen({super.key});

  @override
  State<ViewProfileScreen> createState() => _ViewProfileScreenState();
}

class _ViewProfileScreenState extends State<ViewProfileScreen> {
  late Future<ViewProfileDetailsModel?> _futureProfile;
  String? selectedImage;

  @override
  void initState() {
    super.initState();
    final loginProvider = Provider.of<LoginProvider>(context, listen: false);
    _futureProfile = loginProvider.fetchHospitalDetails();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text(
          'View Profile',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: Colors.teal,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      // ✅ FutureBuilder से Data Load
      body: FutureBuilder<ViewProfileDetailsModel?>(
        future: _futureProfile,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return _buildShimmerLoader(size);
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          if (!snapshot.hasData || snapshot.data == null) {
            return Center(child: Image.asset('assets/noData.png'));
          }

          final data = snapshot.data!;
          List<String> images = [
            data.hospitalPremisesFullImage,
            data.hospitalPremisesFullImage2,
            data.hospitalPremisesFullImage3
          ].where((img) => img.isNotEmpty).toList();

          if (selectedImage == null && images.isNotEmpty) {
            selectedImage = images.first;
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 800),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ---------- Main Image with error handling ----------
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        selectedImage ?? '',
                        width: double.infinity,
                        height: size.height * 0.25,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            height: size.height * 0.25,
                            color: Colors.grey[300],
                            alignment: Alignment.center,
                            child: const Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.broken_image,
                                    size: 50, color: Colors.grey),
                                SizedBox(height: 8),
                                Text(
                                  'No Image Available',
                                  style: TextStyle(
                                      color: Colors.grey, fontSize: 16),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 10),

                    // ---------- Thumbnail Scroll ----------
                    if (images.isNotEmpty)
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: images.map((img) {
                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedImage = img;
                                });
                              },
                              child: Container(
                                margin:
                                const EdgeInsets.symmetric(horizontal: 6),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: selectedImage == img
                                        ? Colors.teal
                                        : Colors.transparent,
                                    width: 2,
                                  ),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.network(
                                    img,
                                    width: 100,
                                    height: 80,
                                    fit: BoxFit.cover,
                                    errorBuilder:
                                        (context, error, stackTrace) {
                                      return Container(
                                        width: 100,
                                        height: 80,
                                        color: Colors.grey[200],
                                        alignment: Alignment.center,
                                        child: const Icon(
                                          Icons.image_not_supported,
                                          color: Colors.grey,
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),

                    const SizedBox(height: 16),

                    // ---------- Hospital Details ----------
                    _buildCard(
                      title: 'Hospital Details',
                      children: [
                        _buildRow('Hospital Code', data.hospitalCode,
                            highlight: true),
                        _buildRow('Hospital Name', data.hospitalName),
                        _buildRow('Address', data.address),
                        _buildRow('City', data.city),
                        _buildRow('State', data.stateName),
                        _buildRow('Pincode', data.pincode.toString()),
                        _buildRow('Administered by', data.administeredBy),
                        _buildRow(
                            'Reception’s Phone', data.mobileNo.toString()),
                        _buildRow('Landline No.', data.phoneNo),
                        _buildRow('Email ID', data.mailId),
                        const SizedBox(height: 16),
                        Wrap(
                          spacing: 10,
                          children: [
                            _buildIdBox('ID : ${data.userName}'),
                            _buildIdBox('Password : ${data.passwd}'),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // ---------- IT Department ----------
                    _buildCard(
                      title: 'IT Department',
                      color: Colors.teal,
                      children: [
                        _buildRow('IT Person', data.itPersonName),
                        _buildRow(
                            'Contact No.', data.itMobileNo.toString()),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // ---------- Owner Details ----------
                    _buildCard(
                      title: 'Owner Details',
                      color: Colors.teal,
                      children: [
                        _buildRow('Owner Name', data.administratorName),
                        _buildRow(
                            'Contact No.', data.administratorContactNo),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // ---------- Helper Widgets ----------

  Widget _buildCard({
    required String title,
    required List<Widget> children,
    Color color = Colors.black87,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 6,
            offset: const Offset(0, 3),
          )
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTitle(title, color: color),
          const SizedBox(height: 8),
          ...children,
        ],
      ),
    );
  }

  Widget _buildTitle(String title, {Color color = Colors.black87}) {
    return Text(
      title,
      style: TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 18,
        color: color,
      ),
    );
  }

  Widget _buildRow(String label, String value, {bool highlight = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value.isEmpty ? '-' : value,
              style: TextStyle(
                color: highlight ? Colors.red : Colors.black87,
                fontWeight:
                highlight ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIdBox(String text) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.teal),
        borderRadius: BorderRadius.circular(8),
        color: Colors.teal.shade50,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.teal,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildShimmerLoader(Size size) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              height: size.height * 0.25,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            const SizedBox(height: 20),
            ...List.generate(
              6,
                  (index) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Container(
                  height: 20,
                  width: double.infinity,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
