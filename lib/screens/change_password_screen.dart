import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../providers/loginProvider.dart';


class ChangePasswordActivity extends StatefulWidget {
  const ChangePasswordActivity({super.key});

  @override
  State<ChangePasswordActivity> createState() => _ChangePasswordActivityState();
}

class _ChangePasswordActivityState extends State<ChangePasswordActivity> {
  final TextEditingController _oldPasswordController = TextEditingController();
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  bool _isOldPasswordVisible = false;
  bool _isNewPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  final Color primaryButtonColor = const Color(0xFF0097A7);
  final Color cancelButtonColor = const Color(0xFF00838F);

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<LoginProvider>(context);
    final isLoading = provider.isLoading;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F6),
      appBar: AppBar(
        title: const Text(
          "Change Password",
          style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
        ),
        backgroundColor: primaryButtonColor,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Change Password",
                    style: TextStyle(
                      color: Colors.teal,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),

                  _buildPasswordField(
                    label: "Old Password",
                    controller: _oldPasswordController,
                    isVisible: _isOldPasswordVisible,
                    onVisibilityChange: () =>
                        setState(() => _isOldPasswordVisible = !_isOldPasswordVisible),
                  ),
                  _buildPasswordField(
                    label: "New Password",
                    controller: _newPasswordController,
                    isVisible: _isNewPasswordVisible,
                    onVisibilityChange: () =>
                        setState(() => _isNewPasswordVisible = !_isNewPasswordVisible),
                  ),
                  _buildPasswordField(
                    label: "Confirm Password",
                    controller: _confirmPasswordController,
                    isVisible: _isConfirmPasswordVisible,
                    onVisibilityChange: () =>
                        setState(() => _isConfirmPasswordVisible = !_isConfirmPasswordVisible),
                  ),

                  const SizedBox(height: 30),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 120,
                        child: ElevatedButton(
                          onPressed: isLoading ? null : () async {
                            final oldPass = _oldPasswordController.text.trim();
                            final newPass = _newPasswordController.text.trim();
                            final confirmPass = _confirmPasswordController.text.trim();

                            if (oldPass.isEmpty || newPass.isEmpty || confirmPass.isEmpty) {
                              Fluttertoast.showToast(msg: "All fields are required");
                              return;
                            }
                            if (newPass != confirmPass) {
                              Fluttertoast.showToast(msg: "Passwords do not match");
                              return;
                            }

                            final success = await provider.changeHospitalPassword(
                              context: context,
                              oldPassword: oldPass,
                              newPassword: newPass,
                            );

                            if (success && context.mounted) {
                              Navigator.pop(context);
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryButtonColor,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                          child: const Text(
                            "Submit",
                            style: TextStyle(fontSize: 15, color: Colors.white),
                          ),
                        ),
                      ),
                      const SizedBox(width: 20),
                      SizedBox(
                        width: 120,
                        child: ElevatedButton(
                          onPressed: () => Navigator.pop(context),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: cancelButtonColor,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                          child: const Text(
                            "Cancel",
                            style: TextStyle(fontSize: 15, color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          if (isLoading)
            const Center(
              child: CircularProgressIndicator(color: Colors.teal),
            ),
        ],
      ),
    );
  }

  Widget _buildPasswordField({
    required String label,
    required TextEditingController controller,
    required bool isVisible,
    required VoidCallback onVisibilityChange,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: Color(0xFFE75500), fontSize: 13)),
          const SizedBox(height: 6),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade400),
              borderRadius: BorderRadius.circular(5),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: controller,
                    obscureText: !isVisible,
                    decoration: InputDecoration(
                      hintText: label,
                      hintStyle: const TextStyle(color: Color(0xFFA8000000)),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                    ),
                    style: const TextStyle(color: Colors.black, fontSize: 14),
                  ),
                ),
                IconButton(
                  icon: Icon(
                    isVisible ? Icons.visibility : Icons.visibility_off,
                    color: const Color(0xFF0097A7),
                  ),
                  onPressed: onVisibilityChange,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
