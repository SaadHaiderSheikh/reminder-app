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
        width: MediaQuery.of(context).size.width,
        height: 280,
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF011640), Color(0xFF2F80ED)],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
          ),
          child: Stack(
            children: [
              // Background frame image (fills width, optional height)
              Positioned.fill(
                child: Image.asset(
                  "assets/images/frame.png",
                  fit: BoxFit.cover,
                  alignment: Alignment.topCenter,
                ),
              ),

              // Centered content (logo + texts)
              Align(
                alignment: Alignment.center,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      "assets/images/logo.png",
                      width: 78,
                      height: 78,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      text.toUpperCase(),
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Welcome! Let’s get you started.",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.aBeeZee(
                        color: Colors.white,
                        fontSize: 14,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );

  }
}
