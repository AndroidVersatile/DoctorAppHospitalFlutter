import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/rendering.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../model/user_model.dart';
import '../providers/loginProvider.dart';

class QrCodeDisplayScreen extends StatefulWidget {
  const QrCodeDisplayScreen({super.key});

  @override
  State<QrCodeDisplayScreen> createState() => _QrCodeDisplayScreenState();
}

class _QrCodeDisplayScreenState extends State<QrCodeDisplayScreen> {
  GlobalKey qrKey = GlobalKey();
  String qrText = "";
  bool loading = true;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      loadHospitalData();
    });
  }

  Future<void> loadHospitalData() async {
    final loginProvider = Provider.of<LoginProvider>(context, listen: false);
    final ViewProfileDetailsModel? hospitalDetails =
        await loginProvider.fetchHospitalDetails();

    if (hospitalDetails != null) {
      final hospitalId = hospitalDetails.hospitalId ?? "";
      final hospitalName = hospitalDetails.hospitalName ?? "";
      final hospitalCode = hospitalDetails.hospitalCode ?? "";

      qrText = "${hospitalId}_${hospitalName}_${hospitalCode}";
    } else {
      qrText = "NO_DATA";
    }

    setState(() {
      loading = false;
    });
  }

  // ================= SAVE QR CODE FUNCTION =================
  Future<void> saveQrImage() async {
    try {
      RenderRepaintBoundary boundary =
          qrKey.currentContext!.findRenderObject() as RenderRepaintBoundary;

      final ui.Image image = await boundary.toImage(pixelRatio: 3.0);
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);

      final pngBytes = byteData!.buffer.asUint8List();

      // ✅ App-specific internal directory (No Permission Required)
      final directory = await getApplicationDocumentsDirectory();

      final file = File("${directory.path}/hospital_qr.png");
      await file.writeAsBytes(pngBytes);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("QR saved at: ${file.path}")),
      );
    } catch (e) {
      print("ERROR : $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // =================== APP BAR ===================
      appBar: AppBar(
        elevation: 2,
        backgroundColor: Colors.white,
        centerTitle: true,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: const Icon(Icons.arrow_back, color: Colors.black),
        ),
        title: const Text(
          "QR Code",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      // =================== BODY ===================
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                const SizedBox(height: 40),

                const SizedBox(height: 25),

                // =================== QR CODE CARD ===================
                Center(
                  child: Card(
                    elevation: 8,
                    shadowColor: Colors.black26,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: RepaintBoundary(
                        key: qrKey,
                        child: QrImageView(
                          data: qrText,
                          version: QrVersions.auto,
                          size: 230,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                // =================== DOWNLOAD BUTTON ===================
                ElevatedButton.icon(
                  onPressed: saveQrImage,
                  icon: const Icon(Icons.download),
                  label: const Text(
                    "Download QR Code",
                    style: TextStyle(fontSize: 16),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 28,
                      vertical: 14,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
