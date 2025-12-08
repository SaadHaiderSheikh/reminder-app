import 'package:flutter/material.dart';
import 'package:flutter_app/Auth/signup_screen.dart';

import 'package:flutter_app/utlis/app_spacing.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utlis/custom_frame_container.dart';
import '../utlis/custom_textfield.dart';
import 'controller/login_provider.dart';
import 'forget_password_screen.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  late TextEditingController emailController;
  late TextEditingController passwordController;

  @override
  void initState() {
    super.initState();
    final controller = ref.read(loginControllerProvider.notifier);
    emailController = controller.emailController;
    passwordController = controller.passwordController;

    // Add listeners to rebuild UI when text changes
    emailController.addListener(() => setState(() {}));
    passwordController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    emailController.removeListener(() => setState(() {}));
    passwordController.removeListener(() => setState(() {}));
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = ref.read(loginControllerProvider.notifier);
    final loading = ref.watch(loginControllerProvider);
    final isPasswordVisible = controller.isPasswordVisible;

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
                        key: controller.formKey,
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
                              controller: emailController,
                              keyboardType: TextInputType.emailAddress,
                              placeholder: "user name",
                              autovalidateMode:
                                  AutovalidateMode.onUserInteraction,
                              validator: controller.validateEmail,
                              onChanged: (val) => controller.setEmail(val),
                              suffixIcon: emailController.text.isNotEmpty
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

                            // Password Field (eye icon for show/hide)
                            CustomTextField(
                              controller: passwordController,
                              placeholder: "password",
                              obscureText: !isPasswordVisible,
                              autovalidateMode:
                                  AutovalidateMode.onUserInteraction,
                              validator: controller.validatePassword,
                              onChanged: (val) => controller.setPassword(val),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  isPasswordVisible
                                      ? Icons.visibility
                                      : Icons.visibility_off,
                                  color: Colors.grey[600],
                                  size: 20,
                                ),
                                onPressed: () {
                                  controller.togglePasswordVisibility();
                                },
                              ),
                            ),
                            const SizedBox(height: 5.5),

                            // Forget Password
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const ForgetPasswordScreen(),
                                    ),
                                  );
                                },
                                style: TextButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                  minimumSize: const Size(0, 0),
                                  tapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                ),
                                child: const Text(
                                  "Forget Password?",
                                  style: TextStyle(
                                    fontFamily: "Montserrat",
                                    fontSize: 11,
                                    fontWeight: FontWeight.w400,
                                    height: 1.2,
                                    color: Colors.black,
                                    decoration: TextDecoration.underline,
                                    decorationStyle: TextDecorationStyle.solid,
                                    decorationThickness: 1,
                                  ),
                                  textAlign: TextAlign.right,
                                ),
                              ),
                            ),
                            gapH32,

                            // Login Button
                            SizedBox(
                              width: double.infinity,
                              height: 45,
                              child: ElevatedButton(
                                onPressed: loading
                                    ? null
                                    : () => controller.login(context),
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
                                        "SIGN IN",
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
                                  tapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                ),
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const SignupScreen(),
                                    ),
                                  );
                                },
                                child: Text(
                                  "Signup",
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

// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});

//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   late LoginProvider provider;

//   @override
//   void initState() {
//     super.initState();
//     provider = context.read<LoginProvider>();

//     // Add listeners to rebuild UI when text changes
//     provider.emailController.addListener(() => setState(() {}));
//     provider.passwordController.addListener(() => setState(() {}));
//   }

//   @override
//   void dispose() {
//     provider.emailController.removeListener(() => setState(() {}));
//     provider.passwordController.removeListener(() => setState(() {}));
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final providerWatch = context.watch<LoginProvider>();

//     return GestureDetector(
//       onTap: () => FocusScope.of(context).unfocus(),
//       child: Scaffold(
//         backgroundColor: const Color(0xFFF5F6FA),
//         resizeToAvoidBottomInset: true,
//         body: Column(
//           children: [
//             /// 🟦 Top Frame (fixed)
//             const CustomFrameContainer(text: "Sign In"),

//             /// 📝 Scrollable content
//             Expanded(
//               child: SingleChildScrollView(
//                 physics: const BouncingScrollPhysics(),
//                 padding: const EdgeInsets.symmetric(vertical: 20),
//                 child: Column(
//                   children: [
//                     /// 🧱 Login Form Container
//                     Container(
//                       width: double.infinity,
//                       margin: const EdgeInsets.symmetric(horizontal: 20),
//                       padding: const EdgeInsets.all(20),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(12),
//                         boxShadow: const [
//                           BoxShadow(
//                             color: Colors.black12,
//                             blurRadius: 8,
//                             offset: Offset(0, 4),
//                           ),
//                         ],
//                       ),
//                       child: Form(
//                         key: provider.formKey,
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             // User Name
//                             Text(
//                               "User Name",
//                               style: GoogleFonts.poppins(
//                                 fontSize: 14,
//                                 fontWeight: FontWeight.w600,
//                                 color: Colors.black87,
//                               ),
//                             ),
//                             const SizedBox(height: 6),
//                             CustomTextField(
//                               controller: provider.emailController,
//                               keyboardType: TextInputType.emailAddress,
//                               placeholder: "user name",
//                               autovalidateMode: AutovalidateMode.onUserInteraction,
//                               validator: provider.validateEmail,
//                               onChanged: (val) => provider.setEmail(val),
//                               suffixIcon: provider.emailController.text.isNotEmpty
//                                   ? const Icon(Icons.check, color: Colors.green, size: 20)
//                                   : null,
//                             ),
//                             const SizedBox(height: 14),

//                             // Password
//                             Text(
//                               "Password",
//                               style: GoogleFonts.poppins(
//                                 fontSize: 14,
//                                 fontWeight: FontWeight.w600,
//                                 color: Colors.black87,
//                               ),
//                             ),
//                             const SizedBox(height: 6),

// // Password Field (eye icon for show/hide)
//                             CustomTextField(
//                               controller: provider.passwordController,
//                               placeholder: "password",
//                               obscureText: !provider.isPasswordVisible, // toggle obscure
//                               autovalidateMode: AutovalidateMode.onUserInteraction,
//                               validator: provider.validatePassword,
//                               onChanged: (val) => provider.setPassword(val),
//                               suffixIcon: IconButton(
//                                 icon: Icon(
//                                   provider.isPasswordVisible ? Icons.visibility : Icons.visibility_off,
//                                   color: Colors.grey[600],
//                                   size: 20,
//                                 ),
//                                 onPressed: () {
//                                   setState(() {
//                                     provider.isPasswordVisible = !provider.isPasswordVisible;
//                                   });
//                                 },
//                               ),
//                             ),
//                            const SizedBox(height: 5.5),
//                             // Forget Password
//                         Align(
//                           alignment: Alignment.centerRight,
//                           child: TextButton(
//                             onPressed: () {
//                               Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                   builder: (context) => ForgetPasswordScreen(),
//                                 ),
//                               );
//                             },
//                             style: TextButton.styleFrom(
//                               padding: EdgeInsets.zero, // Removes extra padding
//                               minimumSize: Size(0, 0),  // Prevents unwanted height
//                               tapTargetSize: MaterialTapTargetSize.shrinkWrap,
//                             ),
//                             child: const Text(
//                               "Forget Password?",
//                               style: TextStyle(
//                                 fontFamily: "Montserrat",
//                                 fontSize: 11,
//                                 fontWeight: FontWeight.w400, // Regular
//                                 height: 1.2, // line-height 120%
//                                 color: Colors.black,
//                                 decoration: TextDecoration.underline,
//                                 decorationStyle: TextDecorationStyle.solid,
//                                 decorationThickness: 1,
//                                 // letterSpacing: 0 (default)
//                               ),
//                               textAlign: TextAlign.right,
//                             ),
//                           ),
//                         ),
//                         gapH32,
//                         // Login Button
//                             SizedBox(
//                               width: double.infinity,
//                               height: 45,
//                               child: ElevatedButton(
//                                 onPressed: providerWatch.loading
//                                     ? null
//                                     : () => provider.login(context),
//                                 style: ElevatedButton.styleFrom(
//                                   backgroundColor: const Color(0xFF2F80ED),
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(8),
//                                   ),
//                                 ),
//                                 child: providerWatch.loading
//                                     ? const SizedBox(
//                                   height: 22,
//                                   width: 22,
//                                   child: CircularProgressIndicator(
//                                     color: Colors.white,
//                                     strokeWidth: 2.5,
//                                   ),
//                                 )
//                                     : const Text(
//                                   "SIGN IN",
//                                   style: TextStyle(
//                                     fontSize: 16,
//                                     fontWeight: FontWeight.bold,
//                                     color: Colors.white,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 40),

//                     /// Bottom Row: Signup
//                     Center(
//                       child: ConstrainedBox(
//                         constraints: const BoxConstraints(
//                           maxWidth: 300,
//                           maxHeight: 30,
//                         ),
//                         child: FittedBox(
//                           fit: BoxFit.scaleDown,
//                           alignment: Alignment.center,
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               Text(
//                                 "Don't have account?",
//                                 style: GoogleFonts.poppins(
//                                   fontSize: 14,
//                                   fontWeight: FontWeight.w500,
//                                   color: Colors.black87,
//                                 ),
//                               ),
//                               TextButton(
//                                 style: TextButton.styleFrom(
//                                   padding: EdgeInsets.zero,
//                                   minimumSize: Size.zero,
//                                   tapTargetSize: MaterialTapTargetSize.shrinkWrap,
//                                 ),
//                                 onPressed: () {
//                                   Navigator.push(
//                                       context,
//                                       MaterialPageRoute(
//                                           builder: (context) => const SignupScreen()));
//                                 },
//                                 child: Text(
//                                   "Signup",
//                                   style: GoogleFonts.poppins(
//                                     fontSize: 14,
//                                     fontWeight: FontWeight.w500,
//                                     decoration: TextDecoration.underline,
//                                     color: Color(0xFF2F80ED),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 20),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
