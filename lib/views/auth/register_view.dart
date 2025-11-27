import 'package:flutter/material.dart';
import '../../controllers/auth_controller.dart';
import '../../widgets/custom_textfield.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});
  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  final _userController = TextEditingController();
  final _passController = TextEditingController();
  final _authController = AuthController();

  void _handleRegister() {
    if (_userController.text.isNotEmpty && _passController.text.isNotEmpty) {
      _authController.register(_userController.text, _passController.text);
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Register Berhasil, Silakan Login")));
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Register")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            CustomTextField(controller: _userController, label: "Username", icon: Icons.person),
            const SizedBox(height: 12),
            CustomTextField(controller: _passController, label: "Password", icon: Icons.lock, isPassword: true),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _handleRegister, child: const Text("REGISTER")),
          ],
        ),
      ),
    );
  }
}