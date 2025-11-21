import 'package:flutter/material.dart';
const Color _initialBackgroundColor = Color(0xFF34BBF5);
const Color _patientNameColor = Color(0xFF666666);
const Color _dateColor = Color(0xFFECBB18);
const Color _idBackgroundColor = Color(0xFFFF9800);
const Color _approveColor = Colors.green;
const Color _rejectColor = Colors.red;
const Color _companyBlue = Colors.blue;

class AppointmentItemScreenCard extends StatelessWidget {
  const AppointmentItemScreenCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(5.0),
      elevation: 5.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10.0),
          border: Border.all(color: Colors.grey.shade200),
        ),
        padding: const EdgeInsets.all(10.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInitialPlaceholder(),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Patient Name",
                      style: TextStyle(
                        color: _patientNameColor,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5.0),
                    _buildDateRow(),
                    const SizedBox(height: 5.0),
                    _buildContactAndIdRow(),
                  ],
                ),
              ),
            ),
            _buildOpdBadge(isVisible: false),
            _buildApprovalActions(isVisible: true),
          ],
        ),
      ),
    );
  }
  Widget _buildInitialPlaceholder() {
    return CircleAvatar(
      radius: 30,
      backgroundColor: _initialBackgroundColor,
      child: const Text(
        "A",
        style: TextStyle(
          color: Colors.white,
          fontSize: 35,
          fontWeight: FontWeight.normal,
        ),
      ),
    );
  }
  Widget _buildDateRow() {
    return const Row(
      children: [
        Icon(Icons.access_time, size: 20, color: Colors.grey),
        SizedBox(width: 5.0),
        Text(
          "DD-MM-YYYY",
          style: TextStyle(
            color: _dateColor,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
  Widget _buildContactAndIdRow() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.call, size: 20, color: Colors.grey),
        const SizedBox(width: 5.0),
        const Text(
          "9**********",
          style: TextStyle(
            color: Colors.black,
            fontSize: 12,
          ),
        ),

        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 2.0),
          decoration: BoxDecoration(
            color: _idBackgroundColor,
            borderRadius: BorderRadius.circular(15.0),
          ),
          child: const Text(
            "ID : 000000",
            style: TextStyle(
              color: Colors.white,
              fontSize: 10,
            ),
          ),
        ),
      ],
    );
  }
  Widget _buildOpdBadge({required bool isVisible}) {
    if (!isVisible) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(right: 10.0, top: 5.0),
      child: Container(
        padding: const EdgeInsets.all(3.0),
        decoration: BoxDecoration(
          color: _companyBlue.withOpacity(0.1),
          border: Border.all(color: _companyBlue),
          borderRadius: BorderRadius.circular(5.0),
        ),
        child: Text(
          "OPD",
          style: TextStyle(
            color: _companyBlue,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
  Widget _buildApprovalActions({required bool isVisible}) {
    if (!isVisible) return const SizedBox.shrink();

    return Container(
      width: 44,
      alignment: Alignment.center,
      margin: const EdgeInsets.only(top: 5.0),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Approve Icon
          _ActionIcon(
            icon: Icons.check,
            backgroundColor: _approveColor,
          ),
          SizedBox(height: 5.0),
          _ActionIcon(
            icon: Icons.close,
            backgroundColor: _rejectColor,
          ),
        ],
      ),
    );
  }
}
class _ActionIcon extends StatelessWidget {
  final IconData icon;
  final Color backgroundColor;

  const _ActionIcon({required this.icon, required this.backgroundColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(8.0), // Rounded corners
      ),
      padding: const EdgeInsets.all(4.0),
      child: Icon(
        icon,
        color: Colors.white,
        size: 18,
      ),
    );
  }
}
