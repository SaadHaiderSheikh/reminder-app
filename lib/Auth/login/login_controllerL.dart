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
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    return null;
  }

  TextEditingController get emailController => _emailController;
  TextEditingController get passwordController => _passwordController;

  // Validators

  String? validateEmail(String? v) {
    if (v == null || v.isEmpty) {
      return "Email is required";
    }

    final emailRegExp = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );

    if (!emailRegExp.hasMatch(v.trim())) {
      return "Please enter a valid email address";
    }

    // Check ke @ aur . properly hon
    if (!v.contains('@') || !v.contains('.')) {
      return "Invalid email format";
    }

    final parts = v.split('@');
    if (parts.length != 2 || parts[1].isEmpty || !parts[1].contains('.')) {
      return "Invalid email format";
    }

    return null;
  }

  String? validatePassword(String? v) {
    if (v == null || v.isEmpty) {
      return "Password is required";
    }

    if (v.length < 6) {
      return "Password must be at least 6 characters";
    }

    if (!RegExp(r'[A-Z]').hasMatch(v)) {
      return "Must contain uppercase letter";
    }

    if (!RegExp(r'[a-z]').hasMatch(v)) {
      return "Must contain lowercase letter";
    }

    if (!RegExp(r'\d').hasMatch(v)) {
      return "Must contain at least one number";
    }

    if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(v)) {
      return "Must contain special character";
    }

    return null;
  }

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

    print("✅ Login Response in Controller:");
    print("✅ Success: ${res.success}");
    print("✅ Message: ${res.message}");
    print("✅ Error: ${res.error}");
    print("✅ Full Name: ${res.data!.fullName}");

    // Pehle check karo ke kya success hai
    if (!res.success) {
      // Agar success false hai, to error message show karo
      String errorMsg = res.error ?? res.message ?? "Login failed";
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(errorMsg),
          backgroundColor: Colors.red,
        ),
      );
      state = AsyncData(res);
      return;
    }

    // Success case
    state = AsyncData(res);

    if (!context.mounted) return;

    // Check karo ke fullName empty to nahi hai
    final welcomeName = res.data!.fullName.isEmpty 
        ? "User" 
        : res.data!.fullName;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Welcome $welcomeName!"),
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
    print("❌ Controller Catch Error: $e");
    print("❌ Controller Stack Trace: $st");
    
    state = AsyncError(e, st);

    if (!context.mounted) return;

    // Original error message show karo
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(e.toString()),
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
  //       SnackBar(
  //         content: Text("Welcome ${res.data!.fullName}!"),
  //         backgroundColor: Colors.green,
  //         behavior: SnackBarBehavior.floating,
  //       ),
  //     );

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

  //     final errorMessage = e.toString().replaceAll("Exception: ", "");

  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(
  //         content: Text(errorMessage),
  //         backgroundColor: Colors.red,
  //         behavior: SnackBarBehavior.floating,
  //       ),
  //     );
  //   }
  // }


}
