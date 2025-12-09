import 'package:flutter/material.dart';
import 'package:flutter_app/Auth/change_password/change_passeord_controller.dart';
import 'package:flutter_app/export.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../utlis/custom_frame_container.dart';
import '../../utlis/custom_textfield.dart';

class ChangePasswordScreen extends ConsumerStatefulWidget {
  final String email;
  const ChangePasswordScreen({super.key, required this.email});

  @override
  ConsumerState<ChangePasswordScreen> createState() =>
      _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends ConsumerState<ChangePasswordScreen> {
  late ChangePasswordController controller;

  @override
  void initState() {
    super.initState();
    controller = ref.read(changePasswordControllerProvider.notifier);

    // Add listeners to controllers for real-time validation
    controller.passwordController.addListener(() => setState(() {}));
    controller.confirmController.addListener(() => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    final loadingState = ref.watch(changePasswordControllerProvider);
    final loading = loadingState.isLoading;

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F6FA),
        resizeToAvoidBottomInset: true,
        body: Column(
          children: [
            const CustomFrameContainer(text: "Change Password"),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      _PasswordFormCard(
                        email: widget.email,
                        controller: controller,
                        loading: loading,
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PasswordFormCard extends StatefulWidget {
  final String email;
  final ChangePasswordController controller;
  final bool loading;

  const _PasswordFormCard({
    required this.email,
    required this.controller,
    required this.loading,
  });

  @override
  State<_PasswordFormCard> createState() => _PasswordFormCardState();
}

class _PasswordFormCardState extends State<_PasswordFormCard> {
  bool _isPasswordVisible = false;
  bool _isConfirmVisible = false;

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;
    final c = controller;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 8)],
      ),
      child: Form(
        key: c.formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // New Password
            Text(
              "New Password",
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 6),
            CustomTextField(
              controller: c.passwordController,
              placeholder: "Enter new password",
              obscureText: !_isPasswordVisible,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: c.validatePass,
              suffixIcon: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (c.passwordController.text.isNotEmpty &&
                      c.validatePass(c.passwordController.text) == null)
                    const Icon(Icons.check, color: Colors.green, size: 20),
                  IconButton(
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    icon: Icon(
                      _isPasswordVisible
                          ? Icons.visibility
                          : Icons.visibility_off,
                      color: Colors.grey[600],
                      size: 20,
                    ),
                    onPressed: () {
                      setState(() {
                        _isPasswordVisible = !_isPasswordVisible;
                      });
                    },
                  ),
                ],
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
              controller: c.confirmController,
              placeholder: "Re-enter password",
              obscureText: !_isConfirmVisible,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: c.validateConfirm,
              suffixIcon: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (c.confirmController.text.isNotEmpty &&
                      c.validateConfirm(c.confirmController.text) == null)
                    const Icon(Icons.check, color: Colors.green, size: 20),
                  IconButton(
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    icon: Icon(
                      _isConfirmVisible
                          ? Icons.visibility
                          : Icons.visibility_off,
                      color: Colors.grey[600],
                      size: 20,
                    ),
                    onPressed: () {
                      setState(() {
                        _isConfirmVisible = !_isConfirmVisible;
                      });
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 45,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2F80ED),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: widget.loading
                    ? null
                    : () {
                        c.changePassword(context, widget.email);
                      },
                child: widget.loading
                    ? const SizedBox(
                        height: 22,
                        width: 22,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2.5,
                        ),
                      )
                    : const Text(
                        "Change Password",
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
    );
  }
}
////////////
// class ChangePasswordScreen extends ConsumerStatefulWidget {
//   final String email;
//   const ChangePasswordScreen({super.key, required this.email});

//   @override
//   ConsumerState<ChangePasswordScreen> createState() =>
//       _ChangePasswordScreenState();
// }

// class _ChangePasswordScreenState extends ConsumerState<ChangePasswordScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () => FocusScope.of(context).unfocus(),
//       child: Scaffold(
//         backgroundColor: const Color(0xFFF5F6FA),
//         resizeToAvoidBottomInset: true,
//         body: Column(
//           children: [
//             const CustomFrameContainer(text: "Change Password"),
//             Expanded(
//               child: SingleChildScrollView(
//                 physics: const BouncingScrollPhysics(),
//                 padding: const EdgeInsets.symmetric(vertical: 20),
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 20),
//                   child: Column(
//                     children: [
//                       _PasswordFormCard(email: widget.email),
//                       const SizedBox(height: 40),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class _PasswordFormCard extends ConsumerStatefulWidget {
//   final String email;
//   const _PasswordFormCard({required this.email});

//   @override
//   ConsumerState<_PasswordFormCard> createState() => _PasswordFormCardState();
// }

// class _PasswordFormCardState extends ConsumerState<_PasswordFormCard> {
//   bool _isPasswordVisible = false;
//   bool _isConfirmVisible = false;

//   @override
//   Widget build(BuildContext context) {
//     final controller = ref.read(changePasswordControllerProvider.notifier);
//     final loadingState = ref.watch(changePasswordControllerProvider);

//     final loading = loadingState.isLoading;

//     return Container(
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 8)],
//       ),
//       child: Form(
//         key: controller.formKey, // FIXED
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text("New Password", style: GoogleFonts.poppins()),
//             CustomTextField(
//               controller: controller.passwordController,
//               placeholder: "Enter new password",
//               obscureText: !_isPasswordVisible,
//               validator: controller.validatePass,
//               suffixIcon: IconButton(
//                 icon: Icon(
//                   _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
//                 ),
//                 onPressed: () =>
//                     setState(() => _isPasswordVisible = !_isPasswordVisible),
//               ),
//             ),

//             const SizedBox(height: 14),

//             Text("Confirm Password", style: GoogleFonts.poppins()),
//             CustomTextField(
//               controller: controller.confirmController,
//               placeholder: "Re-enter password",
//               obscureText: !_isConfirmVisible,
//               validator: controller.validateConfirm,
//               suffixIcon: IconButton(
//                 icon: Icon(
//                   _isConfirmVisible ? Icons.visibility : Icons.visibility_off,
//                 ),
//                 onPressed: () =>
//                     setState(() => _isConfirmVisible = !_isConfirmVisible),
//               ),
//             ),

//             const SizedBox(height: 20),

//             SizedBox(
//               width: double.infinity,
//               height: 45,
//               child: ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: const Color(0xFF2F80ED),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                 ),
//                 onPressed: loading
//                     ? null
//                     : () {
//                         controller.changePassword(context, widget.email);
//                       },
//                 child: loading
//                     ? const CircularProgressIndicator(color: Colors.white)
//                     : Text(
//                         "Change Password",
//                         style: TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.white,
//                         ),
//                       ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
