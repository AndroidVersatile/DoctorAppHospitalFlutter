import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/dashProvider.dart';

class CurrentOPDDetailScreen extends StatefulWidget {
  @override
  State<CurrentOPDDetailScreen> createState() => _CurrentOPDDetailScreenState();
}

class _CurrentOPDDetailScreenState extends State<CurrentOPDDetailScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<DashboardProvider>(context, listen: false)
          .fetchCurrentOPDDetails();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Current OPD List",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF1B4F72),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Consumer<DashboardProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.opdList.isEmpty) {
            return Center(
              child: Image.asset("assets/no-data.png", height: 200),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: provider.opdList.length,
            itemBuilder: (context, index) {
              final opd = provider.opdList[index];

              return Container(
                margin: const EdgeInsets.only(bottom: 18),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(.06),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    )
                  ],
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _title(opd.patientName, opd.hospitalName),
                    const SizedBox(height: 12),
                    _row("Doctor", opd.doctorName),
                    _row("Father Name", opd.fatherName),
                    _row("Age", opd.age),
                    _row("Mobile No", opd.mobileNo),
                    _row("OPD Date/Time", opd.opdDateTime),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _title(String title, String subtitle) {
    return Row(
      children: [
        Container(
          height: 50,
          width: 50,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [Color(0xFF1B4F72), Color(0xFF2F6F95)],
            ),
          ),
          child: const Icon(Icons.local_hospital, color: Colors.white),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1B4F72))),
              Text(subtitle,
                  style:
                      const TextStyle(fontSize: 14, color: Color(0xFF6E7A8A))),
            ],
          ),
        )
      ],
    );
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: const TextStyle(
                  fontSize: 15,
                  color: Color(0xFF6E7A8A),
                  fontWeight: FontWeight.w600)),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFFF0F7FF),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              value,
              style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1B4F72)),
            ),
          )
        ],
      ),
    );
  }
}
