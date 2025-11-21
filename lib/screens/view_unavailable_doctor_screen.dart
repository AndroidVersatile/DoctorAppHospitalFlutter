import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../model/user_model.dart';
import '../routing/app_pages.dart';

class AllUnavailableDoctorsScreen extends StatefulWidget {
  final List<UnavailableDoctorModel> doctors;

  const AllUnavailableDoctorsScreen({super.key, required this.doctors});

  @override
  State<AllUnavailableDoctorsScreen> createState() =>
      _AllUnavailableDoctorsScreenState();
}

class _AllUnavailableDoctorsScreenState
    extends State<AllUnavailableDoctorsScreen> {
  @override
  Widget build(BuildContext context) {
    const Color primaryDark = Color(0xFF1B4F72);
    const Color primaryLight = Color(0xFF2F6F95);
    final String today = DateFormat('dd/MM/yyyy').format(DateTime.now());

    final List<UnavailableDoctorModel> todaysDoctors =
        widget.doctors.where((doc) {
      return doc.dispUnavailDate.trim() == today.trim();
    }).toList();

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: primaryLight,
        title: const Text(
          "Today's Unavailable Doctors",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: todaysDoctors.isEmpty
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset("assets/no-data.png", height: 180),
                ],
              ),
            )
          : Padding(
              padding: const EdgeInsets.all(12.0),
              child: GridView.builder(
                itemCount: todaysDoctors.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.88,
                ),
                itemBuilder: (context, index) {
                  final doctor = todaysDoctors[index];

                  final bool hasImage = doctor.doctorImage != null &&
                      doctor.doctorImage!.isNotEmpty &&
                      doctor.doctorImage != 'invalid_url';

                  return GestureDetector(
                    onTap: () {
                      context.pushNamed(
                        AppPages.unavailabledoctorscreen,
                        extra: doctor,
                      );
                    },
                    child: Container(
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: primaryDark.withOpacity(0.08),
                          width: 2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.15),
                            spreadRadius: 0,
                            blurRadius: 5,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Stack(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(3),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    gradient: hasImage
                                        ? null
                                        : const LinearGradient(
                                            colors: [primaryLight, primaryDark],
                                            begin: Alignment.bottomLeft,
                                            end: Alignment.topRight,
                                          ),
                                  ),
                                  child: hasImage
                                      ? CircleAvatar(
                                          radius: 30,
                                          backgroundColor:
                                              primaryDark.withOpacity(0.1),
                                          child: ClipOval(
                                            child: Image.network(
                                              doctor.doctorImage!,
                                              fit: BoxFit.cover,
                                              width: 60,
                                              height: 60,
                                              errorBuilder: (_, __, ___) =>
                                                  const Icon(
                                                Icons.person_outline,
                                                color: primaryDark,
                                                size: 34,
                                              ),
                                            ),
                                          ),
                                        )
                                      : const CircleAvatar(
                                          radius: 30,
                                          backgroundColor: Colors.white,
                                          child: Icon(
                                            Icons.person_outline,
                                            color: primaryDark,
                                            size: 32,
                                          ),
                                        ),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  doctor.doctorName,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w800,
                                    fontSize: 15,
                                    color: primaryDark,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const Spacer(),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: primaryLight.withOpacity(0.05),
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                      color: primaryLight.withOpacity(0.2),
                                      width: 1,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(
                                        Icons.event_busy,
                                        size: 14,
                                        color: primaryDark,
                                      ),
                                      const SizedBox(width: 6),
                                      Flexible(
                                        child: Text(
                                          doctor.dispUnavailDate,
                                          style: const TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w600,
                                            color: primaryDark,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Positioned(
                            top: 0,
                            right: 0,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.red.shade700,
                                borderRadius: const BorderRadius.only(
                                  topRight: Radius.circular(16),
                                  bottomLeft: Radius.circular(10),
                                ),
                              ),
                              child: const Text(
                                "UNAVAILABLE",
                                style: TextStyle(
                                  fontSize: 9,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
    );
  }
}
