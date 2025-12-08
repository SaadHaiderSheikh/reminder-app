import 'package:flutter/material.dart';

import '../change_passeord_screen.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'forget_password_controller.g.dart';

@riverpod
class ForgetPasswordController extends _$ForgetPasswordController {
  final formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();

  String _email = '';

  @override
  bool build() {
    return false; // loading state
  }

  void setEmail(String value) {
    _email = value;
  }

  Future<void> submitForgetPassword(BuildContext context) async {
    if (!formKey.currentState!.validate()) return;

    state = true; // loading true

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    state = false; // loading false

    debugPrint("✅ Password reset email sent to $_email");

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Password reset email sent!'),
          backgroundColor: Colors.green,
        ),
      );
      
      Navigator.pop(context);
    }
  }

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) return 'Email required';
    final regex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    if (!regex.hasMatch(value)) return 'Enter a valid email';
    return null;
  }
}

// class ForgetPasswordController extends ChangeNotifier {
//   final formKey = GlobalKey<FormState>();
//   final emailController = TextEditingController();

//   bool loading = false;

//   // ✅ Email validation
//   String? validateEmail(String? value) {
//     if (value == null || value.isEmpty) {
//       return 'Email is required';
//     }
//     final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
//     if (!emailRegex.hasMatch(value)) {
//       return 'Enter a valid email';
//     }
//     return null;
//   }

//   // 🔄 Reset password action
//   Future<void> submitForgetPassword(BuildContext context) async {
//     if (!formKey.currentState!.validate()) return;

//     loading = true;
//     notifyListeners();

//     try {
//       await Future.delayed(const Duration(seconds: 2)); // simulate API call

//       // After successful reset, navigate to Change Password screen
//       Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (_) => const ChangePasswordScreen(),
//         ),
//       );
//     } catch (e) {
//       ScaffoldMessenger.of(context)
//           .showSnackBar(const SnackBar(content: Text('Something went wrong')));
//     } finally {
//       loading = false;
//       notifyListeners();
//     }
//   }
//   void setEmail(String val) {
//     // Update the TextEditingController if needed
//     emailController.text = val;

//     // Notify listeners to update UI (for suffix icon or other UI changes)
//     notifyListeners();
//   }

//   @override
//   void dispose() {
//     emailController.dispose();
//     super.dispose();
//   }

// }
