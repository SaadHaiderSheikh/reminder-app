import 'package:flutter/material.dart';
import 'package:flutter_app/Auth/signup_screen.dart';
import 'package:flutter_app/view/dashboard.dart';
import 'package:flutter_app/view/home_screen.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../widgets/utlis/custom_frame_container.dart';
import '../widgets/utlis/custom_textfield.dart';
import 'controller/login_provider.dart';
import 'forget_password_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late LoginProvider provider;

  @override
  void initState() {
    super.initState();
    provider = context.read<LoginProvider>();

    // Add listeners to rebuild UI when text changes
    provider.emailController.addListener(() => setState(() {}));
    provider.passwordController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    provider.emailController.removeListener(() => setState(() {}));
    provider.passwordController.removeListener(() => setState(() {}));
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final providerWatch = context.watch<LoginProvider>();

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F6FA),
        resizeToAvoidBottomInset: true,
        body: Column(
          children: [
            /// 🟦 Top Frame (fixed)
            const CustomFrameContainer(text: "Sign In"),

            /// 📝 Scrollable content
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Column(
                  children: [
                    /// 🧱 Login Form Container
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
                            // User Name
                            Text(
                              "User Name",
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
                            CustomTextField(
                              controller: provider.passwordController,
                              placeholder: "Enter your password",
                              obscureText: true,
                              autovalidateMode: AutovalidateMode.onUserInteraction,
                              validator: provider.validatePassword,
                              onChanged: (val) => provider.setPassword(val),
                              suffixIcon: provider.passwordController.text.isNotEmpty
                                  ? const Icon(Icons.check, color: Colors.green, size: 20)
                                  : null,
                            ),
                            const SizedBox(height: 10),

                            // Forget Password
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => ForgetPasswordScreen()),
                                  );
                                },
                                child: const Text(
                                  "Forget Password?",
                                  style: TextStyle(
                                    color: Color(0xFF2F80ED),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),

                            // Login Button
                            SizedBox(
                              width: double.infinity,
                              height: 45,
                              child: ElevatedButton(
                                onPressed: providerWatch.loading
                                    ? null
                                    : () => provider.login(context),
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
                                  "LOGIN",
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

                    /// Bottom Row: Signup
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
                                "Don't have account?",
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
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => const SignupScreen()));
                                },
                                child: Text(
                                  "Signup",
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
