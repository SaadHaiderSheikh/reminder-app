import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app/Auth/login/login_modal.dart';
import 'package:flutter_app/Auth/login/login_reposotory.dart';
import 'package:flutter_app/bottom_navbar/bottom_nav_screen.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'login_controllerL.g.dart';

@riverpod
class LoginController extends _$LoginController {
  // Variables
  late TextEditingController _emailController;
  late TextEditingController _passwordController;

  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  bool isPasswordVisible = false;

  @override
  FutureOr<LoginResponse?> build() {
    // Initialize controllers
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    return null;
  }

  // Getter for controllers
  TextEditingController get emailController => _emailController;
  TextEditingController get passwordController => _passwordController;

  // Validators
  String? validateEmail(String? v) =>
      (v == null || v.isEmpty) ? "Enter email" : null;

  String? validatePassword(String? v) =>
      (v == null || v.isEmpty) ? "Enter password" : null;

  // Toggle password visibility
  void togglePasswordVisibility() {
    isPasswordVisible = !isPasswordVisible;
  }

  // Login method
  Future<void> login(BuildContext context) async {
    if (!formKey.currentState!.validate()) return;

    state = const AsyncLoading();

    try {
      final repo = ref.read(loginRepositoryProvider);

      final request = LoginRequest(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );

      final res = await repo.login(request);

      state = AsyncData(res);

      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Welcome ${res.data.fullName}!"),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
        ),
      );

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (_) => const BottomNavBarScreen(initialIndex: 0),
        ),
        (route) => false,
      );
    } catch (e, st) {
      state = AsyncError(e, st);

      if (!context.mounted) return;

      /// If backend throws readable text → show that
      final errorMessage = e.toString().replaceAll("Exception: ", "");

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(errorMessage),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  // Future<void> login(BuildContext context) async {
  //   if (!formKey.currentState!.validate()) return;

  //   state = const AsyncLoading();

  //   try {
  //     final repo = ref.read(loginRepositoryProvider);

  //     final request = LoginRequest(
  //       email: _emailController.text.trim(),
  //       password: _passwordController.text.trim(),
  //     );

  //     final res = await repo.login(request);

  //     state = AsyncData(res);

  //     if (!context.mounted) return;

  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(content: Text("Login Success: ${res.data.fullName}")),
  //     );

  //     // Navigator.pushReplacement(
  //     //   context,
  //     //   MaterialPageRoute(builder: (_) => const HomeScreen()),
  //     // );
  //     Navigator.pushAndRemoveUntil(
  //       context,
  //       MaterialPageRoute(
  //         builder: (_) => const BottomNavBarScreen(initialIndex: 0),
  //       ),
  //       (route) => false,
  //     );
  //   } catch (e, st) {
  //     state = AsyncError(e, st);

  //     if (!context.mounted) return;

  //     ScaffoldMessenger.of(
  //       context,
  //     ).showSnackBar(SnackBar(content: Text("Login Error: $e")));
  //   }
  // }
}
