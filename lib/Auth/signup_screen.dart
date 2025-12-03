import 'package:flutter/material.dart';
import 'package:flutter_app/view/home_screen.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../widgets/utlis/custom_frame_container.dart';
import '../widgets/utlis/custom_textfield.dart';
import 'controller/signup_provider.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  late SignupProvider provider;

  @override
  void initState() {
    super.initState();
    provider = context.read<SignupProvider>();

    // Add listeners to rebuild UI when text changes
    provider.nameController.addListener(() => setState(() {}));
    provider.emailController.addListener(() => setState(() {}));
    provider.passwordController.addListener(() => setState(() {}));
    provider.confirmPasswordController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    provider.nameController.removeListener(() => setState(() {}));
    provider.emailController.removeListener(() => setState(() {}));
    provider.passwordController.removeListener(() => setState(() {}));
    provider.confirmPasswordController.removeListener(() => setState(() {}));
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final providerWatch = context.watch<SignupProvider>();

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
                        key: provider.formKey,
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
                              controller: provider.nameController,
                              placeholder: "Enter your name",
                              autovalidateMode: AutovalidateMode.onUserInteraction,
                              validator: provider.validateName,
                              onChanged: (val) => provider.setName(val),
                              suffixIcon: provider.nameController.text.isNotEmpty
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
                              controller: provider.emailController,
                              keyboardType: TextInputType.emailAddress,
                              placeholder: "Enter your email",
                              autovalidateMode: AutovalidateMode.onUserInteraction,
                              validator: provider.validateEmail,
                              onChanged: (val) => provider.setEmail(val),
                              suffixIcon: provider.emailController.text.isNotEmpty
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
                              controller: provider.passwordController,
                              placeholder: "Enter your password",
                              obscureText: !provider.isPasswordVisible, // toggle obscure
                              autovalidateMode: AutovalidateMode.onUserInteraction,
                              validator: provider.validatePassword,
                              onChanged: (val) => provider.setPassword(val),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  provider.isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                                  color: Colors.grey[600],
                                  size: 20,
                                ),
                                onPressed: () {
                                  setState(() {
                                    provider.isPasswordVisible = !provider.isPasswordVisible;
                                  });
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
                              controller: provider.confirmPasswordController,
                              placeholder: "Re-enter your password",
                              obscureText: !provider.isConfirmPasswordVisible,
                              autovalidateMode: AutovalidateMode.onUserInteraction,
                              validator: provider.validateConfirmPassword,
                              onChanged: (val) => provider.setConfirmPassword(val),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  provider.isConfirmPasswordVisible ? Icons.visibility : Icons.visibility_off,
                                  color: Colors.grey[600],
                                  size: 20,
                                ),
                                onPressed: () {
                                  setState(() {
                                    provider.isConfirmPasswordVisible = !provider.isConfirmPasswordVisible;
                                  });
                                },
                              ),
                            ),
                            const SizedBox(height: 20),

                            // Signup Button
                            SizedBox(
                              width: double.infinity,
                              height: 45,
                              child: ElevatedButton(
                                onPressed: providerWatch.loading
                                    ? null
                                    : () => provider.signup(context),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF2F80ED),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                child: providerWatch.loading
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
                                  Navigator.pop(context); // Go back to Login
                                },
                                child: Text(
                                  "Login",
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    decoration: TextDecoration.underline,
                                    color: Color(0xFF2F80ED),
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
