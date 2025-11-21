import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../model/user_model.dart';
import '../providers/dashProvider.dart';

import '../routing/app_pages.dart';

class AppointmentListingScreen extends StatefulWidget {
  const AppointmentListingScreen({super.key});

  @override
  State<AppointmentListingScreen> createState() => _AppointmentListingScreenState();
}

class _AppointmentListingScreenState extends State<AppointmentListingScreen> {
  DateTime? _fromDate;
  DateTime? _toDate;

  String searchText = "";
  List<AppointmentModel> filteredList = [];

  @override
  void initState() {
    super.initState();

    _fromDate = DateTime.now();
    _toDate = DateTime.now();

    final today = DateFormat('yyyy/MM/dd').format(DateTime.now());

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<DashboardProvider>(context, listen: false);

      provider.fetchAppointments(
        fromDate: today,
        toDate: today,
        appointmentType: "",
        genOPDSlip: "0",
      ).then((_) {
        setState(() {
          filteredList = provider.appointmentList;
        });
      });
    });
  }

  Future<void> _selectFrom() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _fromDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() => _fromDate = picked);
      _fetchFiltered();
    }
  }

  Future<void> _selectTo() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _toDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() => _toDate = picked);
      _fetchFiltered();
    }
  }

  void _fetchFiltered() {
    final provider = Provider.of<DashboardProvider>(context, listen: false);

    provider
        .fetchAppointments(
      fromDate: DateFormat('yyyy/MM/dd').format(_fromDate!),
      toDate: DateFormat('yyyy/MM/dd').format(_toDate!),
      appointmentType: "",
      genOPDSlip: "0",
    )
        .then((_) {
      setState(() {
        filteredList = provider.appointmentList;
        _applySearch();
      });
    });
  }

  void _applySearch() {
    final provider = Provider.of<DashboardProvider>(context, listen: false);
    final list = provider.appointmentList;

    final query = searchText.toLowerCase();

    setState(() {
      filteredList = list.where((item) {
        final pName = (item.patientName ?? "").toLowerCase();
        final dName = (item.doctorName ?? "").toLowerCase();
        final date = (item.bookingDateTime ?? "").toLowerCase();

        return pName.contains(query) ||
            dName.contains(query) ||
            date.contains(query);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Appointments List",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Color(0xFF1B4F72),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Consumer<DashboardProvider>(
        builder: (context, provider, _) {
          final isLoading = provider.isLoading;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25),
                    border: Border.all(
                      color: Colors.grey.shade300,
                      width: 1.2,
                    ),

                  ),
                  child: TextField(
                    onChanged: (value) {
                      searchText = value;
                      _applySearch();
                    },
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                    decoration: InputDecoration(
                      hintText: "Search Here...",
                      hintStyle: TextStyle(
                        color: Colors.grey.shade500,
                        fontSize: 14,
                      ),

                      prefixIcon: const Padding(
                        padding: EdgeInsets.only(left: 12, right: 6),
                        child: Icon(
                          Icons.search,
                          color: Color(0xFF2F6F95),
                          size: 24,
                        ),
                      ),

                      suffixIcon: searchText.isNotEmpty
                          ? GestureDetector(
                        onTap: () {
                          setState(() {
                            searchText = "";
                            _applySearch();
                          });
                        },
                        child: const Icon(
                          Icons.close_rounded,
                          size: 22,
                          color: Colors.grey,
                        ),
                      )
                          : null,

                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 14,
                      ),
                    ),
                  ),
                ),


                const SizedBox(height: 20),

                const Text(
                  "Filter by Date",
                  style: TextStyle(
                    fontSize: 15,
                    color: Color(0xFF2F6F95),
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: _selectFrom,
                        child: Container(
                          height: 45,
                          padding:
                          const EdgeInsets.symmetric(horizontal: 12),
                          decoration: _boxDecoration(),
                          child: Row(
                            children: [
                              const Icon(Icons.calendar_month_outlined,
                                  color: Color(0xFF2F6F95)),
                              const SizedBox(width: 8),
                              Text(DateFormat('dd/MM/yyyy')
                                  .format(_fromDate!)),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Icon(Icons.arrow_forward_rounded),
                    ),
                    Expanded(
                      child: InkWell(
                        onTap: _selectTo,
                        child: Container(
                          height: 45,
                          padding:
                          const EdgeInsets.symmetric(horizontal: 12),
                          decoration: _boxDecoration(),
                          child: Row(
                            children: [
                              const Icon(Icons.calendar_month_outlined,
                                  color: Color(0xFF2F6F95)),
                              const SizedBox(width: 8),
                              Text(DateFormat('dd/MM/yyyy')
                                  .format(_toDate!)),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),
                const Divider(color: Colors.grey, thickness: 0.1),

                if (isLoading)
                  const Center(child: CircularProgressIndicator())
                else if (filteredList.isEmpty)
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 50),
                      child: Image.asset(
                        "assets/no-data.png",
                        height: 200,
                      ),
                    ),
                  )
                else
                  buildAppointmentsList(filteredList),
              ],
            ),
          );
        },
      ),
    );
  }

  BoxDecoration _boxDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(8),
      border: Border.all(color: const Color(0xFFD1E3EC)),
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
          if (appt.bookingDateTime != null &&
              appt.bookingDateTime!.isNotEmpty) {
            final d = DateFormat("dd-MMM-yyyy hh:mm a")
                .parse(appt.bookingDateTime!);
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
          onTap: () => context.pushNamed(
              AppPages.appointmentlistdetailscreen,
              extra: appt),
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
                            colors: [
                              Color(0xFF1B4F72),
                              Color(0xFF2F6F95)
                            ],
                          ),
                        ),
                        child: const Icon(Icons.person,
                            color: Colors.white, size: 26),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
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
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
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
                        const Icon(Icons.access_time_filled,
                            size: 18, color: primary),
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
                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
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
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 7),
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
}
