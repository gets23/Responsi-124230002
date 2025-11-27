import 'package:flutter/material.dart';
import '../../controllers/auth_controller.dart';
import '../../widgets/custom_textfield.dart';
import '../home/home_view.dart';
import 'register_view.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});
  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _userController = TextEditingController();
  final _passController = TextEditingController();
  final _authController = AuthController();

  void _handleLogin() async {
    bool success = await _authController.login(_userController.text, _passController.text);
    if (success && mounted) {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (c) => const HomeView()));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Login Gagal (Cek Register dulu)")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.dining, size: 80, color: Color.fromARGB(255, 255, 133, 4)),
            const SizedBox(height: 20),
            CustomTextField(controller: _userController, label: "Username", icon: Icons.person),
            const SizedBox(height: 12),
            CustomTextField(controller: _passController, label: "Password", icon: Icons.lock, isPassword: true),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _handleLogin, child: const Text("LOGIN")),
            TextButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const RegisterView())),
              child: const Text("Belum punya akun? Register"),
            )
          ],
        ),
      ),
    );
  }
}