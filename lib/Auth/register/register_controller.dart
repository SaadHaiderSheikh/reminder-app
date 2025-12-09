import 'package:flutter/material.dart';
import 'package:flutter_app/Auth/register/register_modal.dart';
import 'package:flutter_app/Auth/register/register_reposotory.dart';
import 'package:flutter_app/bottom_navbar/bottom_nav_screen.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'register_controller.g.dart';

@riverpod
class SignupController extends _$SignupController {
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController passwordController;
  late TextEditingController confirmPasswordController;

  final formKey = GlobalKey<FormState>();

  bool isPasswordVisible = false;
  bool isConfirmPasswordVisible = false;

  @override
  FutureOr<void> build() {
    nameController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
    return null;
  }

  // Validators
  String? validateName(String? v) =>
      (v == null || v.isEmpty) ? "Enter name" : null;

  String? validateEmail(String? v) =>
      (v == null || !v.contains("@")) ? "Invalid email" : null;

  String? validatePassword(String? v) =>
      (v == null || v.length < 6) ? "Min 6 characters" : null;

  String? validateConfirmPassword(String? v) =>
      v != passwordController.text ? "Password mismatch" : null;

  // Toggle visibility
  void togglePasswordVisibility() {
    isPasswordVisible = !isPasswordVisible;
    state = const AsyncData(null);
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible = !isConfirmPasswordVisible;
    state = const AsyncData(null);
  }

  // Signup
  Future<void> signup(BuildContext context) async {
    if (!formKey.currentState!.validate()) return;

    state = const AsyncLoading();

    try {
      final repo = ref.read(signupRepositoryProvider);

      final req = RegisterRequest(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      final res = await repo.signup(req);

      state = AsyncData(res);

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Signup Success ID: ${res.id}")));

      // Navigator.pushReplacement(
      //   context,
      //   MaterialPageRoute(builder: (_) => const ()),
      // );

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (_) => const BottomNavBarScreen(initialIndex: 0),
        ),
        (route) => false,
      );
    } catch (e, st) {
      state = AsyncError(e, st);

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error: $e")));
    }
  }
}
