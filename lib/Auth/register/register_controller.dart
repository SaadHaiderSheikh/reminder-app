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
  String? validateName(String? v) {
    if (v == null || v.isEmpty) {
      return "Name is required";
    }

    final nameRegExp = RegExp(r'^[a-zA-Z\s]+$');
    if (!nameRegExp.hasMatch(v)) {
      return "Name should contain only alphabets and spaces";
    }

    if (v.trim().length < 2) {
      return "Name must be at least 2 characters";
    }

    if (RegExp(r'\d').hasMatch(v)) {
      return "Name cannot contain numbers";
    }

    return null;
  }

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
      return "Password must contain at least one uppercase letter";
    }

    if (!RegExp(r'[a-z]').hasMatch(v)) {
      return "Password must contain at least one lowercase letter";
    }

    if (!RegExp(r'\d').hasMatch(v)) {
      return "Password must contain at least one number";
    }

    if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(v)) {
      return "Password must contain at least one special character";
    }

    return null;
  }

  String? validateConfirmPassword(String? v) {
    if (v == null || v.isEmpty) {
      return "Please confirm your password";
    }

    if (v != passwordController.text) {
      return "Passwords do not match";
    }

    return null;
  }

  void togglePasswordVisibility() {
    isPasswordVisible = !isPasswordVisible;
    state = const AsyncData(null);
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible = !isConfirmPasswordVisible;
    state = const AsyncData(null);
  }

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

      final userID = res.id;

      final empRepo = EmployeeRepository();

      final empReq = EmployeeRegisterRequest(
        employeeID: 0,
        userID: userID,
        fullName: nameController.text.trim(),
        email: emailController.text.trim(),
        phoneNumber: "string",
        roleID: 0,
        statusID: 0,
      );

      final empSuccess = await empRepo.registerEmployee(empReq);

      if (!empSuccess) {
        throw "Employee registration failed!";
      }

      state = AsyncData(res);

      // SUCCESS MESSAGE
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Welcome ${empReq.fullName}!"),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
        ),
      );

      // Navigate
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
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  // Future<void> signup(BuildContext context) async {
  //   if (!formKey.currentState!.validate()) return;

  //   state = const AsyncLoading();

  //   try {
  //     final repo = ref.read(signupRepositoryProvider);

  //     final req = RegisterRequest(
  //       email: emailController.text.trim(),
  //       password: passwordController.text.trim(),
  //     );

  //     final res = await repo.signup(req);

  //     state = AsyncData(res);

  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(
  //         content: Text("Signup Success! ID: ${res.id}"),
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
