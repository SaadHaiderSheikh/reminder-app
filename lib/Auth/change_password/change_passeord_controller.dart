import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_app/Auth/change_password/change_passeord_modal.dart';
import 'package:flutter_app/Auth/change_password/change_passeord_repo.dart';
import 'package:flutter_app/Auth/login/login_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'change_passeord_controller.g.dart';

@riverpod
class ChangePasswordController extends _$ChangePasswordController {
  final formKey = GlobalKey<FormState>();

  late TextEditingController passwordController;
  late TextEditingController confirmController;

  @override
  FutureOr<bool> build() {
    passwordController = TextEditingController();
    confirmController = TextEditingController();
    return false;
  }

  String? validatePass(String? v) {
    if (v == null || v.isEmpty) return "Password is required";

    if (v.length < 6) return "Password must be at least 6 characters";

    if (!RegExp(r'[A-Z]').hasMatch(v)) {
      return "Must contain at least one uppercase letter";
    }

    if (!RegExp(r'[a-z]').hasMatch(v)) {
      return "Must contain at least one lowercase letter";
    }

    if (!RegExp(r'\d').hasMatch(v)) {
      return "Must contain at least one number";
    }

    if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(v)) {
      return "Must contain at least one special character";
    }

    return null;
  }

  String? validateConfirm(String? v) {
    if (v == null || v.isEmpty) return "Please confirm your password";

    if (v != passwordController.text) return "Passwords do not match";

    return null;
  }

  Future<void> changePassword(BuildContext context, String email) async {
    if (!formKey.currentState!.validate()) return;

    state = const AsyncLoading();

    try {
      final repo = ref.read(changePasswordRepositoryProvider);

      final req = ChangePasswordRequest(
        email: email,
        newPassword: passwordController.text.trim(),
      );

      final res = await repo.changePassword(req);

      state = const AsyncData(true);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(res.data.message),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 3),
        ),
      );

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
        (route) => false,
      );
    } catch (e, st) {
      state = AsyncError(e, st);

      if (!context.mounted) return;

      final errorMessage = e.toString().replaceAll("Exception: ", "");

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(errorMessage),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 3),
          action: SnackBarAction(
            label: 'Dismiss',
            textColor: Colors.white,
            onPressed: () {
              ScaffoldMessenger.of(context).hideCurrentSnackBar();
            },
          ),
        ),
      );
    }
  }
}

// @riverpod
// class ChangePasswordController extends _$ChangePasswordController {
//   final formKey = GlobalKey<FormState>();

//   late TextEditingController passwordController;
//   late TextEditingController confirmController;

//   @override
//   FutureOr<bool> build() {
//     passwordController = TextEditingController();
//     confirmController = TextEditingController();
//     return false; // loading = false
//   }

//   String? validatePass(String? v) {
//     if (v == null || v.isEmpty) return "Password required";
//     if (v.length < 6) return "Minimum 6 characters";
//     return null;
//   }

//   String? validateConfirm(String? v) {
//     if (v != passwordController.text) return "Passwords do not match";
//     return null;
//   }

//   Future<void> changePassword(BuildContext context, String email) async {
//     if (!formKey.currentState!.validate()) return;

//     // state = true; // loading = true
//     state = const AsyncLoading();

//     try {
//       final repo = ref.read(changePasswordRepositoryProvider);

//       final req = ChangePasswordRequest(
//         email: email,
//         newPassword: passwordController.text.trim(),
//       );

//       final res = await repo.changePassword(req);

//       // state = false;
//       state = const AsyncData(true);

//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(res.data.message),
//           backgroundColor: Colors.green,
//         ),
//       );

//       // Go back to login screen
//       // Navigator.popUntil(context, (route) => route.isFirst);
//       Navigator.push(
//         context,
//         MaterialPageRoute(builder: (context) => LoginScreen()),
//       );
//     } catch (e, st) {
//       // state = false;
//       state = AsyncError(e, st);

//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Error: $e"), backgroundColor: Colors.red),
//       );
//     }
//   }
// }
