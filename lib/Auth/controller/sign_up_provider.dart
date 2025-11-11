// import 'package:flutter/material.dart';
// import '../../home_screen.dart';
//
// class SignupProvider extends ChangeNotifier {
//   final formKey = GlobalKey<FormState>();
//
//   // 🔹 Controllers
//   final TextEditingController nameController = TextEditingController();
//   final TextEditingController phoneController = TextEditingController();
//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController passwordController = TextEditingController();
//   final TextEditingController confirmPasswordController =
//   TextEditingController();
//
//   // 🔹 Variables
//   String _name = '';
//   String _phone = '';
//   String _email = '';
//   String _password = '';
//   String _confirmPassword = '';
//   bool _loading = false;
//
//   bool get loading => _loading;
//
//   // 🔹 Setters
//   void setName(String value) => _name = value;
//   void setPhone(String value) => _phone = value;
//   void setEmail(String value) => _email = value;
//   void setPassword(String value) => _password = value;
//   void setConfirmPassword(String value) => _confirmPassword = value;
//
//   // 🔹 Signup logic (simulated)
//   Future<void> signup(BuildContext context) async {
//     if (!formKey.currentState!.validate()) return;
//
//     _loading = true;
//     notifyListeners();
//
//     // Simulate API call
//     await Future.delayed(const Duration(seconds: 2));
//
//     _loading = false;
//     notifyListeners();
//
//     debugPrint("✅ Signup successful for $_name ($_email, $_phone)");
//
//     if (context.mounted) {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => const HomeScreen()),
//       );
//
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Signup successful!'),
//           backgroundColor: Colors.green,
//         ),
//       );
//     }
//   }
//
//   // 🔹 VALIDATIONS
//
//   String? validateName(String? value) {
//     if (value == null || value.trim().isEmpty) {
//       return 'Full name is required';
//     }
//     if (value.trim().length < 3) {
//       return 'Name must be at least 3 characters';
//     }
//     return null;
//   }
//
//   String? validatePhone(String? value) {
//     if (value == null || value.trim().isEmpty) {
//       return 'Phone number required';
//     }
//     final regex = RegExp(r'^[0-9]{10,15}$');
//     if (!regex.hasMatch(value)) {
//       return 'Enter a valid phone number';
//     }
//     return null;
//   }
//
//   String? validateEmail(String? value) {
//     if (value == null || value.isEmpty) return 'Email required';
//     final regex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
//     if (!regex.hasMatch(value)) return 'Enter a valid email address';
//     return null;
//   }
//
//   String? validatePassword(String? value) {
//     if (value == null || value.isEmpty) return 'Password required';
//     if (value.length < 6) {
//       return 'Password must be at least 6 characters';
//     }
//     if (!RegExp(r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)').hasMatch(value)) {
//       return 'Password must include uppercase, lowercase & number';
//     }
//     return null;
//   }
//
//   String? validateConfirmPassword(String? value) {
//     if (value == null || value.isEmpty) return 'Please confirm password';
//     if (value != passwordController.text) {
//       return 'Passwords do not match';
//     }
//     return null;
//   }
// }
