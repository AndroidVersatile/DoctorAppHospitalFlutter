import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:my_doctor_app/screens/view_unavailable_doctor_screen.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import '../constants/app_cache.dart';
import '../model/Appointment_model.dart';
import '../model/user_model.dart';
import '../providers/dashProvider.dart';
import '../routing/app_pages.dart';
import 'all_unavailable_doctor_list.dart';
import 'current_opdlist_screen.dart';
const Color TOOLBAR_COLOR = Color(0xFF2F6F95);
const Color ACCENT_COLOR = Color(0xFFFFB12B);
final Color vibrantOrange = const Color(0xFFE67E22);
const Color WHITE = Colors.white;
const Color kUnavailableHeadingColor = Color(0xFF1E88E5);
const Color kAppointmentHeadingColor = Color(0xFF00695C);
const Color kPrimaryDark = Color(0xFF1B4F72);
final List<Widget> imageSliders = [
  Image.asset('assets/slider1.jpg', fit: BoxFit.cover),
  Image.asset('assets/slider2.jpg', fit: BoxFit.cover),
  Image.asset('assets/slider3.jpg', fit: BoxFit.cover),
];
class DrawerMenuData {
  final String title;
  final IconData icon;
  final List<String>? subItems;
  DrawerMenuData(this.title, this.icon, {this.subItems});
}
final List<DrawerMenuData> drawerMenuItems = [
  DrawerMenuData('Home', Icons.home),
  DrawerMenuData('Appointments', Icons.calendar_today, subItems: [
    'Listing',
    'Completed Listing',
    'Rejected Listing',
  ]),
  DrawerMenuData('Doctors', Icons.health_and_safety, subItems: [
    'Add New',
    'Listing',
    'Unavailable Doctor',
  ]),
  DrawerMenuData('View Profile', Icons.person),
  DrawerMenuData('Edit Profile', Icons.edit),
  DrawerMenuData('Change Password', Icons.password),
  DrawerMenuData('Facility', Icons.business),
  DrawerMenuData('OPD', Icons.business),
  DrawerMenuData('Print QR Code', Icons.qr_code),
  DrawerMenuData('Logout', Icons.logout),
];

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin{
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final PageController _pageController = PageController(initialPage: 0);
  bool isLoading = false;
  int currentPage = 0;
  String? selectedVisitorType;
  bool showNoDataAppointment = false;
  bool showNoDataUnavailable = false;
  DateTime? _fromDate;
  DateTime? _toDate;
  final ScrollController _scrollController = ScrollController();
  String? _selectedAppointmentType;
  Timer? _refreshTimer;
  @override
  void initState() {
    super.initState();

    final todayDateStr = DateFormat('yyyy/MM/dd').format(DateTime.now());
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<DashboardProvider>(context, listen: false);

      // Initial API calls
      provider.loadUnavailableDoctors();
      provider.fetchCurrentOPDDetails();
      provider.fetchAppointments(
        fromDate: todayDateStr,
        toDate: todayDateStr,
        appointmentType: "",
        genOPDSlip: "0",
      );

      // Start timer to refresh every 1 minute
      _refreshTimer = Timer.periodic(const Duration(minutes: 1), (timer) {
        provider.loadUnavailableDoctors();
        provider.fetchCurrentOPDDetails();
        provider.fetchAppointments(
          fromDate: todayDateStr,
          toDate: todayDateStr,
          appointmentType: "",
          genOPDSlip: "0",
        );
      });
    });
  }
  Future<void> _selectFromDate() async {
    if (_selectedAppointmentType == 'T' || _selectedAppointmentType == 'U') {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Date filter disabled for this selection")),
      );
      return;
    }
    final picked = await showDatePicker(
      context: context,
      initialDate: _fromDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked != null && picked != _fromDate) {
      setState(() => _fromDate = picked);
      _fetchFilteredAppointments();
    }
  }
  Future<void> _selectToDate() async {
    if (_selectedAppointmentType == 'T' || _selectedAppointmentType == 'U') {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Date filter disabled for this selection")),
      );
      return;
    }

    final picked = await showDatePicker(
      context: context,
      initialDate: _toDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked != null && picked != _toDate) {
      setState(() => _toDate = picked);
      _fetchFilteredAppointments();
    }
  }
  void _fetchFilteredAppointments() {
    final provider = Provider.of<DashboardProvider>(context, listen: false);
    final fromDateStr =
    _fromDate != null ? DateFormat('yyyy/MM/dd').format(_fromDate!) : '';
    final toDateStr =
    _toDate != null ? DateFormat('yyyy/MM/dd').format(_toDate!) : '';
    provider.fetchAppointments(
      fromDate: _selectedAppointmentType == 'T' ? DateFormat('yyyy/MM/dd').format(DateTime.now()) : fromDateStr,
      toDate: _selectedAppointmentType == 'T' ? DateFormat('yyyy/MM/dd').format(DateTime.now()) : toDateStr,
      appointmentType: _selectedAppointmentType ?? '',
      genOPDSlip: "0",
    );
  }
  Map<String, dynamic> _getGreetingWithIcon() {
    final hour = DateTime.now().hour;

    if (hour >= 5 && hour < 12) {
      return {
        "text": "Good Morning",
        "icon": Icons.wb_sunny_rounded,
      };
    } else if (hour >= 12 && hour < 17) {
      return {
        "text": "Good Afternoon",
        "icon": Icons.cloud_queue_rounded,
      };
    } else if (hour >= 17 && hour < 21) {
      return {
        "text": "Good Evening",
        "icon": Icons.nightlight_round,
      };
    } else {
      return {
        "text": "Good Night",
        "icon": Icons.star_rounded,
      };
    }
  }
  @override
  void dispose() {
    _refreshTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }
  void navigateToViewAllUnavailableDoctors() {
    final provider = Provider.of<DashboardProvider>(context, listen: false);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AllUnavailableDoctorsScreen(
          doctors: provider.unavailableDoctors,
        ),
      ),
    );
  }
  void  navigateAllUnavailableDoctorslist() {
    final provider = Provider.of<DashboardProvider>(context, listen: false);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => UnavailableDoctorListScreen(
          doctors: provider.unavailableDoctors,
        ),
      ),
    );
  }
  void navigateToViewAllAppointments() {
    context.pushNamed(AppPages.appointmentlistscreen);
  }
  void navigateToAppointmentDetails(int index) {
    context.pushNamed(AppPages.appointmentlistdetailscreen);
  }
  @override
  Widget _buildCustomDrawer(BuildContext context) {
    return Drawer(
      child: Container(
        color: TOOLBAR_COLOR,
        child: Column(
          children: <Widget>[
            Container(
              height: 100,
              decoration: const BoxDecoration(color: TOOLBAR_COLOR),
              alignment: Alignment.bottomLeft,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(left: 30.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "Hi, ",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "Customer",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Padding(
                    padding: EdgeInsets.only(top: 10.0),
                    child: Divider(
                      color: Color(0xFFEEEEEE),
                      height: 1,
                      thickness: 1,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: drawerMenuItems.length,
                itemBuilder: (context, index) {
                  final item = drawerMenuItems[index];
                  if (item.subItems != null) {
                    return ExpansionTile(
                      tilePadding: const EdgeInsets.symmetric(horizontal: 16.0),
                      title: Text(item.title,
                          style: const TextStyle(color: WHITE)),
                      leading: Icon(item.icon, color: WHITE),
                      iconColor: WHITE,
                      collapsedIconColor: WHITE,
                      children: item.subItems!.map((subItem) {
                        return Padding(
                          padding: const EdgeInsets.only(left: 20.0),
                          child: ListTile(
                            contentPadding:
                            const EdgeInsets.symmetric(horizontal: 20.0),
                            title: Text(
                              subItem,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                              ),
                            ),
                            onTap: () {
                              Navigator.pop(context);

                              if (subItem == "Listing") {
                                context.pushNamed(AppPages.appointmentListing);
                              } else if (subItem == "Completed Listing") {
                                context.pushNamed(AppPages.completedListing);
                              } else if (subItem == "Rejected Listing") {
                                context.pushNamed(AppPages.rejectedListing);
                              }
                              else if (subItem == "Add New") {
                                context.pushNamed(AppPages.doctoraddNewscreen);

                              } else if (subItem == "Listing") {
                                context.pushNamed(AppPages.doctorListingscreen);

                              } else if (subItem == "Unavailable Doctor") {
                                navigateAllUnavailableDoctorslist();
                              }
                            },

                          ),
                        );
                      }).toList(),
                    );
                  }
                  return ListTile(
                    contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16.0),
                    leading: Icon(item.icon, color: WHITE),
                    title:
                    Text(item.title, style: const TextStyle(color: WHITE)),
                    onTap: () async {
                      Navigator.pop(context);
                      if (item.title == "Logout") {
                        bool isLoggedOut = await AppCache().logout(context);

                        if (isLoggedOut) {
                          Fluttertoast.showToast(
                            msg: "Logout Successful ✅",
                            toastLength: Toast.LENGTH_SHORT,
                            gravity: ToastGravity.BOTTOM,
                          );
                        } else {
                          Fluttertoast.showToast(
                            msg: "Logout Failed ❌ Please try again",
                            toastLength: Toast.LENGTH_SHORT,
                            gravity: ToastGravity.BOTTOM,
                          );
                        }

                        return;
                      }
                      if (item.title == "Home") {
                        context.pushNamed(AppPages.homescreen);
                        return;
                      }


                      if (item.title == "View Profile") {
                        context.pushNamed(AppPages.viewprofilescreen);

                        return;
                      }
                      if (item.title == "Edit Profile") {
                        context.pushNamed(AppPages.editprofilescreen);

                        return;
                      }
                      if (item.title == "Change Password") {
                        context.pushNamed(AppPages.changePasswordscreen);

                        return;
                      }
                      if (item.title == "Print QR Code") {
                        context.pushNamed(AppPages.qrCodeDisplayScreen);

                        return;
                      }
                      if (item.title == "Home") {
                        context.pushNamed(AppPages.homescreen);
                        return;
                      }
                      if (item.title == "Facility") {
                        context.pushNamed(AppPages.facilityscreen);
                        return;
                      }
                      if (item.title == "OPD") {
                        context.pushNamed(AppPages.opdscreen);
                        return;
                      }
                      print("Tapped: ${item.title}");
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: _buildCustomDrawer(context),
      body: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Expanded(
                  child: SingleChildScrollView(
                      controller: _scrollController,
                      child: Column(
                        children: [
                          _buildHeaderSection(),
                          const SizedBox(height: 5),
                          _buildUnavailableDoctorsSection(),
                          const SizedBox(height: 5),
                          _buildCurrentOPDSection(),
                          const SizedBox(height: 5),
                          _buildAppointmentsSection(),
                          const SizedBox(height: 20),
                        ],
                      )
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ] ),
    );
  }
  Widget _buildCurrentOPDSection() {
    return Consumer<DashboardProvider>(
      builder: (context, provider, child) {
        return Container(
          color: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      "Today's Current OPD",
                      style: TextStyle(
                        color: Color(0xFF2F6F95),
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  _buildViewAllButton(() {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CurrentOPDListScreen(
                          opdList: provider.opdList,
                        ),
                      ),
                    );
                  }),
                ],
              ),
              const SizedBox(height: 8),
              provider.isLoading
                  ? _buildCurrentOPDShimmer()
                  : provider.opdList.isEmpty
                  ? _buildNoCurrentOPD()
                  : _buildCurrentOPDList(provider.opdList),

            ],
          ),
        );
      },
    );
  }
  Widget _buildNoCurrentOPD() {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: LinearGradient(
          colors: [
            Color(0xFF2F6F95).withOpacity(0.25),
            Colors.transparent,
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Color(0xFF2F6F95).withOpacity(0.3),
            width: 1.2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                border: Border.all(
                  color: Color(0xFF2F6F95).withOpacity(0.4),
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Color(0xFF2F6F95).withOpacity(0.2),
                    blurRadius: 12,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: const Icon(
                Icons.medical_information_outlined,
                color: Color(0xFF2F6F95),
                size: 36,
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              "No Current OPD",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Color(0xFF2F6F95),
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              "There are no active OPD patients right now.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
  Widget _buildCurrentOPDShimmer() {
    return SizedBox(
      height: 180,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 4,
        itemBuilder: (context, index) {
          return Container(
            width: 220,
            margin: const EdgeInsets.only(right: 18, left: 2, top: 8, bottom: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: Colors.grey.withOpacity(0.1),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12.withOpacity(0.06),
                  blurRadius: 6,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 16,
                    width: 130,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),

                  const SizedBox(height: 12),
                  Container(
                    height: 14,
                    width: 110,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),

                  const SizedBox(height: 12),
                  Container(
                    height: 14,
                    width: 150,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),

                  const SizedBox(height: 12),
                  Container(
                    height: 14,
                    width: 120,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                  const Spacer(),
                  Container(
                    height: 22,
                    width: 100,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
  Widget _buildCurrentOPDList(List<OPDDetailModel> opdList) {
    if (opdList.isEmpty) {
      return SizedBox(
        height: 150,
        child: Center(
          child: Text(
            "No Current OPD Available",
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade600,
            ),
          ),
        ),
      );
    }
    return SizedBox(
      height: 180,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: opdList.length,
        itemBuilder: (context, index) {
          final opd = opdList[index];
          return Container(
            width: 200,
            margin: const EdgeInsets.only(right: 16, top: 10, bottom: 10),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.black12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 4,
                  offset: Offset(0, 3),
                )
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  opd.patientName,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1B4F72),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.person, size: 15, color: Colors.grey),
                    const SizedBox(width: 5),
                    Expanded(
                      child: Text(
                        "Dr. ${opd.doctorName}",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 13),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.phone, size: 15, color: Colors.grey),
                    const SizedBox(width: 5),
                    Text(
                      opd.mobileNo,
                      style: const TextStyle(fontSize: 13),
                    ),
                  ],
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    "OPD: ${opd.opdDateTime}",
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
  Widget _buildHeaderSection() {
    final greetingData = _getGreetingWithIcon();
    final greetingText = greetingData["text"];
    final greetingIcon = greetingData["icon"];
    return Stack(
      children: [
        Container(
          height: 200,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF2F6F95), Color(0xFF1E5A7D)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        Positioned(
          top: 22,
          left: 10,
          right: 10,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () {
                  _scaffoldKey.currentState?.openDrawer();
                },
                child: const Icon(Icons.menu, color: Colors.white, size: 28),
              ),
              Stack(
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.blue,
                    child: Center(
                      child: IconButton(
                        icon: const Icon(Icons.notifications_outlined,
                            color: Colors.white, size: 28),
                        onPressed:(){
                          setState(() {
                            context.pushNamed(AppPages.notificationscreen);
                          });
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 15.0, right: 15, top: 55),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 15,),
              Row(
                children: [
                  Text(
                    greetingText,
                    style: GoogleFonts.nunitoSans(
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      fontSize: 26,
                      letterSpacing: -0.4,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    greetingIcon,
                    color: vibrantOrange,
                    size: 28,
                  ),
                ],
              ),
              const SizedBox(height: 3),
              const Text(
                "Wishing you good health and wellness!",
                style: TextStyle(
                  color: Color(0xFFCCE9F5),
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 12),
              _buildBannerSlider(),
              const SizedBox(height: 5),
              _buildDotIndicators(),
            ],
          ),
        ),
      ],
    );
  }
  Widget _buildBannerSlider() {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: SizedBox(
          height: 180,
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                currentPage = index;
              });
            },
            itemCount: imageSliders.length,
            itemBuilder: (context, index) {
              return imageSliders[index];
            },
          ),
        ),
      ),
    );
  }
  Widget _buildDotIndicators() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        imageSliders.length,
            (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: currentPage == index ? 24 : 8,
          height: 8,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: currentPage == index
                ? const Color(0xFFFFB12B)
                : Colors.white.withOpacity(0.8),
          ),
        ),
      ),
    );
  }
  Widget _buildUnavailableDoctorsSection() {
    return Consumer<DashboardProvider>(
      builder: (context, provider, child) {
        return Container(
          color: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10),
          child: Column(
            children: [
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      "Today's Unavailable Doctor",
                      style: TextStyle(
                        color: Color(0xFF2F6F95),
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  _buildViewAllButton(navigateToViewAllUnavailableDoctors),
                ],
              ),
              const SizedBox(height: 5),
              provider.isLoading
                  ? _buildUnavailableDoctorShimmer()   // Loader
                  : _buildUnavailableDoctorsList(provider.unavailableDoctors), // List or Placeholder
            ],
          ),
        );
      },
    );
  }
  Widget _buildViewAllButton(VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.only(left: 10, top: 2, right: 2, bottom: 2),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF2F6F95), Color(0xFF1E5A7D)],
          ),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'View all',
              style: TextStyle(color: Colors.white, fontSize: 10),
            ),
            const SizedBox(width: 5),
            Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.arrow_forward,
                color: Color(0xFFEBBC1B),
                size: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget _buildUnavailableDoctorsList(List<UnavailableDoctorModel> doctors) {
    final String today = DateFormat('dd/MM/yyyy').format(DateTime.now());
    final List<UnavailableDoctorModel> todaysDoctors = doctors.where((doc) {
      return doc.dispUnavailDate.trim() == today.trim();
    }).toList();
    if (todaysDoctors.isEmpty) {
      return _buildNoUnavailableDoctorsWidget();
    }
    return SizedBox(
      height: 190,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: todaysDoctors.length,
        itemBuilder: (context, index) {
          final doctor = todaysDoctors[index];
          final heroTag = 'unavailable-doctor-${doctor.duId}';

          const Color primaryDark = Color(0xFF1B4F72);
          const Color primaryLight = Color(0xFF2F6F95);
          const Color cardBackground = Colors.white;
          const double avatarRadius = 30;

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
            child: Hero(
              tag: heroTag,
              child: Container(
                width: 170,
                margin: const EdgeInsets.only(right: 18, left: 2, top: 8, bottom: 8),
                decoration: BoxDecoration(
                  color: cardBackground,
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
                              radius: avatarRadius,
                              backgroundColor: primaryDark.withOpacity(0.1),
                              child: ClipOval(
                                child: Image.network(
                                  doctor.doctorImage!,
                                  fit: BoxFit.cover,
                                  width: avatarRadius * 2,
                                  height: avatarRadius * 2,
                                  errorBuilder: (_, __, ___) =>
                                      Icon(Icons.person_outline,
                                          size: avatarRadius + 4,
                                          color: primaryDark),
                                ),
                              ),
                            )
                                : const CircleAvatar(
                              radius: avatarRadius,
                              backgroundColor: Colors.white,
                              child: Icon(
                                Icons.person_outline,
                                size: 32,
                                color: primaryDark,
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            doctor.doctorName,
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: primaryDark,
                            ),
                          ),
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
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
                                const Icon(Icons.event_busy,
                                    size: 14, color: primaryDark),
                                const SizedBox(width: 6),
                                Text(
                                  doctor.dispUnavailDate,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: primaryDark,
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
                        padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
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
                    )
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
  Widget _buildNoUnavailableDoctorsWidget() {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: LinearGradient(
          colors: [
            Color(0xFF2F6F95).withOpacity(0.25),
            Colors.transparent,
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Color(0xFF2F6F95).withOpacity(0.3),
            width: 1.2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                border: Border.all(
                  color: Color(0xFF2F6F95).withOpacity(0.4),
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Color(0xFF2F6F95).withOpacity(0.2),
                    blurRadius: 12,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: const Icon(
                Icons.medical_services_outlined,
                color: Color(0xFF2F6F95),
                size: 36,
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              "No Unavailable Doctors",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Color(0xFF2F6F95),
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              "There are no unavailable doctors right now.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
  Widget _buildAppointmentsSection() {
    return Consumer<DashboardProvider>(
      builder: (context, provider, _) {
        final appointments = provider.appointmentList;
        final isLoading = provider.isLoading;
        return Container(
          color: Colors.white,
          margin: const EdgeInsets.symmetric(vertical: 8),
          padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.only(right: 10),
                      height: 1.5,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.blue, Colors.purple],
                        ),
                      ),
                    ),
                  ),
                  ShaderMask(
                    shaderCallback: (bounds) => LinearGradient(
                      colors: [
                        Colors.red,
                        Colors.green,
                      ],
                    ).createShader(Rect.fromLTWH(0, 0, bounds.width, bounds.height)),
                    child: Text(
                      "Appointments",
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.only(left: 10),
                      height: 1.5,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.purple, Colors.blue],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),
              const Row(
                children: [
                  Icon(Icons.event_note, color: Color(0xFF2F6F95), size: 18),
                  SizedBox(width: 6),
                  Text(
                    "Appointment Type",
                    style: TextStyle(
                      fontSize: 15,
                      color: Color(0xFF2F6F95),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFF7FAFC),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFE0E6ED)),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _selectedAppointmentType,
                    isExpanded: true,
                    hint: const Text(
                      "Select Appointment Type",
                      style: TextStyle(color: Colors.black54, fontSize: 14),
                    ),
                    items: const [
                      DropdownMenuItem(
                        value: 'T',
                        child: Text("Today Appointments"),
                      ),
                      DropdownMenuItem(
                        value: 'U',
                        child: Text("Upcoming Appointments"),
                      ),
                    ],
                    onChanged: (value) {
                      setState(() {
                        _selectedAppointmentType = value;
                        if (value == 'T') {
                          _fromDate = DateTime.now();
                          _toDate = DateTime.now();
                        }
                        if (value == 'U') {
                          _fromDate = DateTime.now();
                          _toDate = DateTime.now();
                        }
                      });
                      _fetchFilteredAppointments();
                    },
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Row(
                children: [
                  Icon(Icons.filter_alt_rounded,
                      color: Color(0xFF2F6F95), size: 18),
                  SizedBox(width: 6),
                  Text(
                    "Filter by Date",
                    style: TextStyle(
                      fontSize: 15,
                      color: Color(0xFF2F6F95),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),
              IgnorePointer(
                ignoring: _selectedAppointmentType == 'T' ||
                    _selectedAppointmentType == 'U',
                child: Opacity(
                  opacity: (_selectedAppointmentType == 'T' ||
                      _selectedAppointmentType == 'U')
                      ? 0.6
                      : 1,
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF7FAFC),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFE0E6ED)),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: InkWell(
                            borderRadius: BorderRadius.circular(10),
                            onTap: _selectFromDate,
                            child: Container(
                              height: 45,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10),
                                border:
                                Border.all(color: const Color(0xFFD1E3EC)),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.1),
                                    blurRadius: 3,
                                    offset: const Offset(1, 2),
                                  ),
                                ],
                              ),
                              padding:
                              const EdgeInsets.symmetric(horizontal: 10),
                              child: Row(
                                children: [
                                  const Icon(Icons.calendar_month_outlined,
                                      color: Color(0xFF2F6F95), size: 18),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      DateFormat('dd/MM/yyyy')
                                          .format(_fromDate ?? DateTime.now()),
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        color: Colors.black,
                                        fontSize: 13.5,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8),
                          child: Icon(Icons.arrow_forward_rounded,
                              size: 18, color: Colors.grey),
                        ),
                        Expanded(
                          child: InkWell(
                            borderRadius: BorderRadius.circular(10),
                            onTap: _selectToDate,
                            child: Container(
                              height: 45,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10),
                                border:
                                Border.all(color: const Color(0xFFD1E3EC)),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.1),
                                    blurRadius: 3,
                                    offset: const Offset(1, 2),
                                  ),
                                ],
                              ),
                              padding:
                              const EdgeInsets.symmetric(horizontal: 10),
                              child: Row(
                                children: [
                                  const Icon(Icons.calendar_month_outlined,
                                      color: Color(0xFF2F6F95), size: 18),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      DateFormat('dd/MM/yyyy')
                                          .format(_toDate ?? DateTime.now()),
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        color: Colors.black,
                                        fontSize: 13.5,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              const Divider(color: Color(0xFFE0E0E0), thickness: 0.7),
              if (isLoading)
                _buildAppointmentsShimmer()
              else if (appointments.isEmpty)
                Center(
                  child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Image.asset("assets/no-data.png",height: 150,)
                  ),
                )
              else
                buildAppointmentsList(appointments),
            ],
          ),
        );
      },
    );
  }
  Widget buildAppointmentsList(List<AppointmentModel> appointments) {
    const primary = Color(0xFF1B4F72);
    const primaryLight = Color(0xFFF0F7FF);
    const greyText = Color(0xFF6E7A8A);

    final displayFormat = DateFormat('dd MMM yyyy • hh:mm a');
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: appointments.length,
      itemBuilder: (context, index) {
        final appt = appointments[index];
        String dateTime = "N/A";
        try {
          if (appt.bookingDateTime != null && appt.bookingDateTime!.isNotEmpty) {
            final d = DateFormat("dd-MMM-yyyy hh:mm a").parse(appt.bookingDateTime!);
            dateTime = displayFormat.format(d);
          }
        } catch (_) {}
        Color statusColor;
        switch ((appt.status ?? '').toLowerCase()) {
          case 'confirmed':
            statusColor = Colors.green;
            break;
          case 'rejected':
            statusColor = Colors.red;
            break;
          default:
            statusColor = Colors.orange.shade700;
        }
        return GestureDetector(
          onTap: () => context.pushNamed(AppPages.appointmentlistdetailscreen, extra: appt),
          child: Container(
            margin: const EdgeInsets.only(bottom: 18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(.06),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                            colors: [Color(0xFF1B4F72), Color(0xFF2F6F95)],
                          ),
                        ),
                        child: const Icon(Icons.person, color: Colors.white, size: 26),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              appt.doctorName ?? "Doctor Name",
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                                color: primary,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              appt.patientName ?? "Patient Name",
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 14,
                                color: greyText,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: statusColor.withOpacity(.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          appt.status ?? "Pending",
                          style: TextStyle(
                            fontSize: 12,
                            color: statusColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: primaryLight,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.access_time_filled, size: 18, color: primary),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            dateTime,
                            style: const TextStyle(
                              fontSize: 15,
                              color: primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Consultation Fee",
                        style: TextStyle(
                          fontSize: 14,
                          color: greyText,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                        decoration: BoxDecoration(
                          color: primaryLight,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          "₹ ${appt.finalPayableAmount?.toStringAsFixed(2) ?? '0'}",
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
  Widget _buildUnavailableDoctorShimmer() {
    return SizedBox(
      height: 190,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 3,
        itemBuilder: (context, index) {
          return Shimmer.fromColors(
            baseColor: Colors.grey.shade300,
            highlightColor: Colors.grey.shade100,
            child: Container(
              width: 170,
              margin: const EdgeInsets.only(right: 18, left: 2, top: 8, bottom: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(height: 12, width: 100, color: Colors.white),
                    const SizedBox(height: 8),
                    Container(height: 10, width: 60, color: Colors.white),
                    const Spacer(),
                    Container(height: 20, width: 100, color: Colors.white),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
  Widget _buildAppointmentsShimmer() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 3,
      itemBuilder: (context, index) {
        return Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(height: 14, width: 150, color: Colors.white),
                const SizedBox(height: 10),
                Container(height: 12, width: 200, color: Colors.white),
                const SizedBox(height: 10),
                Container(height: 12, width: 250, color: Colors.white),
                const SizedBox(height: 10),
                Container(height: 20, width: double.infinity, color: Colors.white),
              ],
            ),
          ),
        );
      },
    );
  }
}

