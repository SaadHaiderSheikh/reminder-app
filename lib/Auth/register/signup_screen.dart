import 'package:flutter/material.dart';
import 'package:flutter_app/Auth/register/register_controller.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../utlis/custom_frame_container.dart';
import '../../utlis/custom_textfield.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

class SignupScreen extends ConsumerStatefulWidget {
  const SignupScreen({super.key});

  @override
  ConsumerState<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends ConsumerState<SignupScreen> {
  late SignupController controller;

  @override
  void initState() {
    super.initState();
    controller = ref.read(signupControllerProvider.notifier);

    controller.nameController.addListener(() => setState(() {}));
    controller.emailController.addListener(() => setState(() {}));
    controller.passwordController.addListener(() => setState(() {}));
    controller.confirmPasswordController.addListener(() => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    final loading = ref.watch(signupControllerProvider);
    final c = controller; // short reference

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F6FA),
        resizeToAvoidBottomInset: true,
        body: Column(
          children: [
            const CustomFrameContainer(text: "Sign Up"),

            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Column(
                  children: [
                    Container(
                      width: double.infinity,
                      margin: const EdgeInsets.symmetric(horizontal: 20),
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 8,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Form(
                        key: c.formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Full Name
                            Text(
                              "Full Name",
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 6),
                            CustomTextField(
                              controller: c.nameController,
                              placeholder: "Enter your name",
                              autovalidateMode:
                                  AutovalidateMode.onUserInteraction,
                              validator: c.validateName,
                              suffixIcon: c.nameController.text.isNotEmpty
                                  ? const Icon(
                                      Icons.check,
                                      color: Colors.green,
                                      size: 20,
                                    )
                                  : null,
                            ),
                            const SizedBox(height: 14),

                            // Email
                            Text(
                              "Email",
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 6),
                            CustomTextField(
                              controller: c.emailController,
                              keyboardType: TextInputType.emailAddress,
                              placeholder: "Enter your email",
                              autovalidateMode:
                                  AutovalidateMode.onUserInteraction,
                              validator: c.validateEmail,
                              suffixIcon: c.emailController.text.isNotEmpty
                                  ? const Icon(
                                      Icons.check,
                                      color: Colors.green,
                                      size: 20,
                                    )
                                  : null,
                            ),
                            const SizedBox(height: 14),

                            // Password
                            Text(
                              "Password",
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 6),
                            CustomTextField(
                              controller: c.passwordController,
                              placeholder: "Enter your password",
                              obscureText: !c.isPasswordVisible,
                              autovalidateMode:
                                  AutovalidateMode.onUserInteraction,
                              validator: c.validatePassword,
                              suffixIcon: IconButton(
                                icon: Icon(
                                  c.isPasswordVisible
                                      ? Icons.visibility
                                      : Icons.visibility_off,
                                  color: Colors.grey[600],
                                  size: 20,
                                ),
                                onPressed: () => c.togglePasswordVisibility(),
                              ),
                            ),
                            const SizedBox(height: 14),

                            // Confirm Password
                            Text(
                              "Confirm Password",
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 6),
                            CustomTextField(
                              controller: c.confirmPasswordController,
                              placeholder: "Re-enter your password",
                              obscureText: !c.isConfirmPasswordVisible,
                              autovalidateMode:
                                  AutovalidateMode.onUserInteraction,
                              validator: c.validateConfirmPassword,
                              suffixIcon: IconButton(
                                icon: Icon(
                                  c.isConfirmPasswordVisible
                                      ? Icons.visibility
                                      : Icons.visibility_off,
                                  color: Colors.grey[600],
                                  size: 20,
                                ),
                                onPressed: () =>
                                    c.toggleConfirmPasswordVisibility(),
                              ),
                            ),
                            const SizedBox(height: 20),

                            // Signup Button
                            SizedBox(
                              width: double.infinity,
                              height: 45,
                              child: ElevatedButton(
                                onPressed: loading.isLoading
                                    ? null
                                    : () => c.signup(context),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF2F80ED),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                child: loading.isLoading
                                    ? const SizedBox(
                                        height: 22,
                                        width: 22,
                                        child: CircularProgressIndicator(
                                          color: Colors.white,
                                          strokeWidth: 2.5,
                                        ),
                                      )
                                    : const Text(
                                        "SIGN UP",
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 40),

                    // Already have account
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Already have an account?",
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.black87,
                          ),
                        ),
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text(
                            "Login",
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              decoration: TextDecoration.underline,
                              color: const Color(0xFF2F80ED),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
