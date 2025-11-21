import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../model/user_model.dart';
import '../providers/dashProvider.dart';

import '../routing/app_pages.dart';

class CompleteAppointmentDetailScreen extends StatefulWidget {
  @override
  _CompleteAppointmentDetailScreenState createState() =>
      _CompleteAppointmentDetailScreenState();
}

class _CompleteAppointmentDetailScreenState
    extends State<CompleteAppointmentDetailScreen> {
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
      final provider =
      Provider.of<DashboardProvider>(context, listen: false);

      provider
          .fetchAppointments(
        fromDate: today,
        toDate: today,
        appointmentType: "",
        genOPDSlip: "1",
      )
          .then((_) {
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
    final provider =
    Provider.of<DashboardProvider>(context, listen: false);

    provider
        .fetchAppointments(
      fromDate: DateFormat('yyyy/MM/dd').format(_fromDate!),
      toDate: DateFormat('yyyy/MM/dd').format(_toDate!),
      appointmentType: "",
      genOPDSlip: "1",
    )
        .then((_) {
      setState(() {
        filteredList = provider.appointmentList;
        _applySearch();
      });
    });
  }

  void _applySearch() {
    final provider =
    Provider.of<DashboardProvider>(context, listen: false);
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
          "Complete Appointments List",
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
                    borderRadius: BorderRadius.circular(30),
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
                      hintText: "Search by patient, doctor or date...",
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
                  _buildCompleteList(filteredList),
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
  Widget _buildCompleteList(List<AppointmentModel> list) {
    final approvedList = list
        .where((e) => (e.status?.toLowerCase() ?? "") == "approved")
        .toList();

    if (approvedList.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.only(top: 50),
          child: Image.asset("assets/no-data.png", height: 200),
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: approvedList.length,
      itemBuilder: (context, index) {
        final appt = approvedList[index];
        String status = appt.status?.toString() ?? "";

        return GestureDetector(
          onTap: () => context.pushNamed(
            AppPages.appointmentlistdetailscreen,
            extra: appt,
          ),
          child: Container(
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 6,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 6,
                  height: 130,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(16),
                      bottomLeft: Radius.circular(16),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.person_outline,
                                color: Colors.black87, size: 30),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                appt.patientName ??
                                    "Unknown Patient",
                                style: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 5),
                              decoration: BoxDecoration(
                                color: Colors.green.shade100,
                                borderRadius:
                                BorderRadius.circular(20),
                              ),
                              child: Text(
                                status,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green.shade700,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 12),
                        _detailRow(Icons.local_hospital_outlined,
                            "Doctor", appt.doctorName ?? "--"),
                        const SizedBox(height: 6),
                        _detailRow(Icons.phone_android, "Mobile",
                            appt.mobileNo ?? "--"),
                        const SizedBox(height: 6),
                        _detailRow(Icons.calendar_month_outlined,
                            "Date", appt.bookingDateTime ?? "--"),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _detailRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.grey.shade600),
        const SizedBox(width: 6),
        Text(
          "$label: ",
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(color: Colors.black54),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
