import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../model/user_model.dart';
import '../providers/dashProvider.dart';

import '../routing/app_pages.dart';

class RejectedAppointmentListDetailScreen extends StatefulWidget {
  const RejectedAppointmentListDetailScreen({super.key});

  @override
  State<RejectedAppointmentListDetailScreen> createState() =>
      _RejectedAppointmentListDetailScreenState();
}

class _RejectedAppointmentListDetailScreenState
    extends State<RejectedAppointmentListDetailScreen> {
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
      provider
          .fetchAppointments(
        fromDate: today,
        toDate: today,
        appointmentType: "",
        genOPDSlip: "2",
      )
          .then((_) {
        setState(() {
          filteredList = provider.appointmentList;
        });
        _applySearch();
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
      genOPDSlip: "2",
    )
        .then((_) {
      setState(() {
        filteredList = provider.appointmentList;
      });
      _applySearch();
    });
  }

  void _applySearch() {
    final provider = Provider.of<DashboardProvider>(context, listen: false);
    final originalList = provider.appointmentList;
    final query = searchText.toLowerCase();
    filteredList = originalList
        .where((item) =>
            (item.status?.toLowerCase() ?? "") == "rejected" &&
            ((item.patientName ?? "").toLowerCase().contains(query) ||
                (item.doctorName ?? "").toLowerCase().contains(query) ||
                (item.bookingDateTime ?? "").toLowerCase().contains(query)))
        .toList();

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Rejected Appointments",
            style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF1B4F72),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Consumer<DashboardProvider>(
        builder: (context, provider, _) {
          final isLoading = provider.isLoading;
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: TextField(
                    onChanged: (value) {
                      searchText = value;
                      _applySearch();
                    },
                    decoration: InputDecoration(
                      hintText: "Search by Patient, Doctor or Date",
                      prefixIcon:
                          const Icon(Icons.search, color: Color(0xFF2F6F95)),
                      suffixIcon: searchText.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.close_rounded),
                              onPressed: () {
                                searchText = "";
                                _applySearch();
                              },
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
                Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: _selectFrom,
                        child: _dateBox(
                          DateFormat('dd/MM/yyyy').format(_fromDate!),
                        ),
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Icon(Icons.arrow_forward),
                    ),
                    Expanded(
                      child: InkWell(
                        onTap: _selectTo,
                        child: _dateBox(
                          DateFormat('dd/MM/yyyy').format(_toDate!),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                const Divider(),
                if (isLoading)
                  const Padding(
                    padding: EdgeInsets.only(top: 60),
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (filteredList.isEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 60),
                    child: Image.asset("assets/no-data.png", height: 200),
                  )
                else
                  _buildRejectedList(),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _dateBox(String text) {
    return Container(
      height: 45,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFD1E3EC)),
      ),
      child: Row(
        children: [
          const Icon(Icons.calendar_month_outlined, color: Color(0xFF2F6F95)),
          const SizedBox(width: 8),
          Text(text),
        ],
      ),
    );
  }

  Widget _buildRejectedList() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: filteredList.length,
      itemBuilder: (context, index) {
        final appt = filteredList[index];

        return GestureDetector(
          onTap: () {
            context.pushNamed(
              AppPages.appointmentlistdetailscreen,
              extra: appt,
            );
          },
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
                )
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 6,
                  height: 130,
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(16),
                      bottomLeft: Radius.circular(16),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.person_outline, size: 28),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                appt.patientName ?? "No Name",
                                style: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 5),
                              decoration: BoxDecoration(
                                color: Colors.red.shade100,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                appt.status ?? "",
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.red.shade700,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        _infoRow(Icons.local_hospital_outlined, "Doctor",
                            appt.doctorName),
                        const SizedBox(height: 6),
                        _infoRow(Icons.phone_android, "Mobile", appt.mobileNo),
                        const SizedBox(height: 6),
                        _infoRow(Icons.calendar_month_outlined, "Date",
                            appt.bookingDateTime),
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

  Widget _infoRow(IconData icon, String label, String? value) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.grey),
        const SizedBox(width: 6),
        Text("$label: ", style: const TextStyle(fontWeight: FontWeight.w600)),
        Expanded(
          child: Text(
            value ?? "--",
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
