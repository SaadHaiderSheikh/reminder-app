import 'package:flutter/material.dart';
import 'package:flutter_app/Auth/change_password/change_passeord_screen.dart';
import 'package:flutter_app/Auth/forgot_pass/forgot_pass_repo.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'forgot_pass_controller.g.dart';

@riverpod
class ForgetPasswordController extends _$ForgetPasswordController {
  final formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();

  // ignore: unused_field
  String _email = '';

  @override
  bool build() {
    return false; // loading = false
  }

  void setEmail(String value) {
    _email = value;
  }

  Future<void> submitForgetPassword(BuildContext context) async {
    if (!formKey.currentState!.validate()) return;

    state = true;

    try {
      final email = emailController.text.trim();
      final repo = ref.read(verifyEmailRepositoryProvider);

      final response = await repo.verifyEmail(email);

      state = false;

      if (response.data.exists) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Email Verified!"),
            backgroundColor: Colors.green,
          ),
        );

        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => ChangePasswordScreen(email: email)),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Email Not Found!"),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      state = false;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e"), backgroundColor: Colors.red),
      );
    }
  }

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) return 'Email required';
    final regex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    if (!regex.hasMatch(value)) return 'Enter a valid email';
    return null;
  }
}
