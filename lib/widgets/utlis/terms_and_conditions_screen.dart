import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TermsAndConditionsScreen extends StatelessWidget {
  const TermsAndConditionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final termsText = [
      "Welcome to [Your System Name] (“we,” “our,” “us”). By accessing or using our Lead Management System (LMS) platform (“Service”), you agree to comply with and be bound by these Terms and Conditions (“Terms”). Please read them carefully before using the Service.",
      "Acceptance of Terms\nBy registering, accessing, or using the Service, you confirm that you have read, understood, and agree to be bound by these Terms. If you do not agree, please do not use the platform.",
      "Description of Service\nOur Lead Management System is a digital platform that helps users manage leads, follow-ups, closed deals, and overall sales activities. We may update, modify, or improve the Service at any time to enhance user experience or add new features.",
      "User Accounts\nYou must create an account with accurate and complete information. You are responsible for maintaining the confidentiality of your login credentials. Any activity performed through your account is your responsibility. You must immediately notify us if you suspect any unauthorized access to your account.",
      "Use of the Service\nYou agree to:\n• Use the Service only for lawful business purposes.\n• Not upload or share any content that is illegal, harmful, or violates third-party rights.\n• Not attempt to hack, modify, or disrupt system operations.\n• Respect data privacy and confidentiality of leads and clients stored within the system.",
      "Data Ownership & Privacy\nAll data you input (leads, client info, tasks, etc.) remains your property. We may access data only for maintenance, technical support, or system improvement. We will not sell, share, or disclose your data to any third party without your consent, except as required by law. (For more details, please see our Privacy Policy.)",
      "Subscription & Payments (if applicable)\nAccess to certain features may require a paid subscription. All fees are billed according to the selected plan and payment schedule. Refunds are processed according to our Refund Policy (if offered).",
      "Termination\nWe reserve the right to suspend or terminate your account if:\n• You violate any of these Terms.\n• You misuse the system or engage in fraudulent activity.\n• Required payments are not made (if applicable).\nUpon termination, your access to the Service will be revoked, but you may request a copy of your stored data (within a reasonable period).",
      "Limitation of Liability\nWe are not responsible for:\n• Any indirect, incidental, or consequential damages arising from the use or inability to use the Service.\n• Loss of data due to user negligence, technical errors, or third-party breaches.\nYou use the Service at your own risk.",
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF2F80ED),
        title: Text(
          'Terms & Conditions',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            fontSize: 20,
            color: Colors.white,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.builder(
          itemCount: termsText.length,
          itemBuilder: (context, index) {
            final parts = termsText[index].split('\n');
            final heading = parts.first;
            final body = parts.length > 1 ? parts.sublist(1).join('\n') : '';

            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Skip number circle for the first item
                  if (index != 0)
                    Container(
                      width: 28,
                      height: 28,
                      decoration: const BoxDecoration(
                        color: Color(0xFF2F80ED),
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        "$index",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  if (index != 0) const SizedBox(width: 12),

                  // Text content
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Heading bold and blue (skip for first item)
                        if (index != 0)
                          Text(
                            heading,
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                              color: const Color(0xFF2F80ED),
                            ),
                          ),
                        if (index != 0) const SizedBox(height: 4),

                        // Body text (for first item or remaining)
                        Text(
                          index == 0 ? termsText[0] : body,
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            height: 1.6,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
