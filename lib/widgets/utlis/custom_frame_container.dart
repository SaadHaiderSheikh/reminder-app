import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomFrameContainer extends StatelessWidget {
  final String text; // e.g. "Sign In" or "Sign Up"

  const CustomFrameContainer({
    super.key,
    required this.text
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return
      SizedBox(
      width: MediaQuery.of(context).size.width, // 375 in Figma
      height: 280, // only the visible header height
      child: Stack(
        fit: StackFit.expand,
        children: [
          // 🎨 Gradient background (90° = left → right)
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF011640),
                  Color(0xFF2F80ED),
                ],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
            ),
          ),

          // 🖼 Frame image fills the container
          Image.asset(
            "assets/images/frame.png",
            fit: BoxFit.cover,
            alignment: Alignment.topCenter,
          ),

          // 🧱 Content (logo + text)
          Align(
            alignment: Alignment.center,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // App Logo
                Positioned(
                  top: 84, // 👈 from Figma
                  left: 148, // 👈 from Figma
                  child: Image.asset(
                    "assets/images/logo.png",
                    width: 78, // 👈 fixed width
                    height: 78, // 👈 fixed height
                    fit: BoxFit.contain,
                  ),
                ),


                const SizedBox(height: 16),
                Text(
                  text.toUpperCase(),
                  textAlign: TextAlign.center,
                  style:  GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),

                // Main Title
                Text(
                  "Welcome! Let’s get you started.",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.aBeeZee(
                    color: Colors.white,
                    letterSpacing: 1.2,
                    fontSize: 14
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
