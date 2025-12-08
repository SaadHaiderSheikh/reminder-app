import 'package:flutter/material.dart';
import 'package:flutter_app/view/home_screen.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utlis/custom_frame_container.dart';
import '../utlis/custom_textfield.dart';
import 'controller/signup_provider.dart';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../utlis/custom_frame_container.dart';
import '../utlis/custom_textfield.dart';
import 'controller/signup_provider.dart';

class SignupScreen extends ConsumerStatefulWidget {
  const SignupScreen({super.key});

  @override
  ConsumerState<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends ConsumerState<SignupScreen> {
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController passwordController;
  late TextEditingController confirmPasswordController;

  @override
  void initState() {
    super.initState();
    final controller = ref.read(signupControllerProvider.notifier);
    nameController = controller.nameController;
    emailController = controller.emailController;
    passwordController = controller.passwordController;
    confirmPasswordController = controller.confirmPasswordController;
    
    // Add listeners
    nameController.addListener(() => setState(() {}));
    emailController.addListener(() => setState(() {}));
    passwordController.addListener(() => setState(() {}));
    confirmPasswordController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    nameController.removeListener(() => setState(() {}));
    emailController.removeListener(() => setState(() {}));
    passwordController.removeListener(() => setState(() {}));
    confirmPasswordController.removeListener(() => setState(() {}));
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = ref.read(signupControllerProvider.notifier);
    final loading = ref.watch(signupControllerProvider);
    final isPasswordVisible = controller.isPasswordVisible;
    final isConfirmPasswordVisible = controller.isConfirmPasswordVisible;

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F6FA),
        resizeToAvoidBottomInset: true,
        body: Column(
          children: [
            /// 🟦 Top Frame (fixed)
            const CustomFrameContainer(text: "Sign Up"),

            /// 📝 Scrollable content
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Column(
                  children: [
                    /// Signup Form Container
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
                        key: controller.formKey,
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
                              controller: nameController,
                              placeholder: "Enter your name",
                              autovalidateMode: AutovalidateMode.onUserInteraction,
                              validator: controller.validateName,
                              onChanged: (val) => controller.setName(val),
                              suffixIcon: nameController.text.isNotEmpty
                                  ? const Icon(Icons.check, color: Colors.green, size: 20)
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
                              controller: emailController,
                              keyboardType: TextInputType.emailAddress,
                              placeholder: "Enter your email",
                              autovalidateMode: AutovalidateMode.onUserInteraction,
                              validator: controller.validateEmail,
                              onChanged: (val) => controller.setEmail(val),
                              suffixIcon: emailController.text.isNotEmpty
                                  ? const Icon(Icons.check, color: Colors.green, size: 20)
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
                            // Password
                            CustomTextField(
                              controller: passwordController,
                              placeholder: "Enter your password",
                              obscureText: !isPasswordVisible,
                              autovalidateMode: AutovalidateMode.onUserInteraction,
                              validator: controller.validatePassword,
                              onChanged: (val) => controller.setPassword(val),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                                  color: Colors.grey[600],
                                  size: 20,
                                ),
                                onPressed: () {
                                  controller.togglePasswordVisibility();
                                },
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
                            // Confirm Password
                            CustomTextField(
                              controller: confirmPasswordController,
                              placeholder: "Re-enter your password",
                              obscureText: !isConfirmPasswordVisible,
                              autovalidateMode: AutovalidateMode.onUserInteraction,
                              validator: controller.validateConfirmPassword,
                              onChanged: (val) => controller.setConfirmPassword(val),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  isConfirmPasswordVisible ? Icons.visibility : Icons.visibility_off,
                                  color: Colors.grey[600],
                                  size: 20,
                                ),
                                onPressed: () {
                                  controller.toggleConfirmPasswordVisibility();
                                },
                              ),
                            ),
                            const SizedBox(height: 20),

                            // Signup Button
                            SizedBox(
                              width: double.infinity,
                              height: 45,
                              child: ElevatedButton(
                                onPressed: loading
                                    ? null
                                    : () => controller.signup(context),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF2F80ED),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                child: loading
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

                    // Bottom Row
                    Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(
                          maxWidth: 300,
                          maxHeight: 30,
                        ),
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.center,
                          child: Row(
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
                                style: TextButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                  minimumSize: Size.zero,
                                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                ),
                                onPressed: () {
                                  Navigator.pop(context);
                                },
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
                        ),
                      ),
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