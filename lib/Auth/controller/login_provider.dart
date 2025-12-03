import 'package:flutter/material.dart';
import '../../view/dashboard.dart';
import '../../view/home_screen.dart';


class LoginProvider extends ChangeNotifier {
  final formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  String _email = '';
  String _password = '';
  bool _loading = false;
  bool isPasswordVisible = false;


  bool get loading => _loading;

  void setEmail(String value) {
    _email = value;
  }

  void setPassword(String value) {
    _password = value;
  }

  // 🔹 Login logic
  Future<void> login(BuildContext context) async {
    if (!formKey.currentState!.validate()) return;

    _loading = true;
    notifyListeners();

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    _loading = false;
    notifyListeners();

    debugPrint("✅ Login successful with $_email and $_password");

    // ✅ Navigate to HomeScreen after success
    if (context.mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const Dashboard()),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Login successful!'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  // 🔹 Validation logic
  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) return 'Email required';
    final regex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    if (!regex.hasMatch(value)) return 'Enter a valid email';
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Password required';
    if (value.length < 6) return 'Password must be at least 6 characters';
    return null;
  }
}
