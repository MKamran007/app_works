import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../res/color/color.dart';

class TermsOfUseScreen extends StatelessWidget {
  const TermsOfUseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppColors.primaryTextTextColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Terms of Use",
          style: GoogleFonts.inter(
            fontSize: 20,
            fontWeight: FontWeight.w500,
            color: AppColors.primaryTextTextColor,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Last Updated: ${DateTime.now().year}",
              style: GoogleFonts.poppins(
                fontSize: 12,
                color: AppColors.secondaryTextColor,
                fontWeight: FontWeight.w400,
              ),
            ),
            SizedBox(height: height * 0.02),

            _buildSection(
              "1. Acceptance of Terms",
              "By accessing and using this application, you accept and agree to be bound by the terms and provision of this agreement.",
            ),

            _buildSection(
              "2. Use License",
              "Permission is granted to temporarily use the application for personal, non-commercial transitory viewing only.",
            ),

            _buildSection(
              "3. User Account",
              "You are responsible for maintaining the confidentiality of your account and password and for restricting access to your device.",
            ),

            _buildSection(
              "4. Service Providers",
              "Service providers using this platform agree to provide services professionally and maintain quality standards.",
            ),

            _buildSection(
              "5. Prohibited Uses",
              "You may not use the application for any illegal purpose or to violate any laws in your jurisdiction.",
            ),

            _buildSection(
              "6. Termination",
              "We may terminate or suspend your account and access to the service immediately, without prior notice, for any breach of these Terms.",
            ),

            _buildSection(
              "7. Limitation of Liability",
              "In no event shall the company be liable for any damages arising out of the use or inability to use the service.",
            ),

            _buildSection(
              "8. Changes to Terms",
              "We reserve the right to modify these terms at any time. Continued use of the service constitutes acceptance of modified terms.",
            ),

            SizedBox(height: height * 0.03),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, String content) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryTextTextColor,
            ),
          ),
          SizedBox(height: 8),
          Text(
            content,
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: AppColors.secondaryTextColor,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}