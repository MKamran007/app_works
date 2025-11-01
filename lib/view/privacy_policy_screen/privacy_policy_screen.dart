import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../res/color/color.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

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
          "Privacy Policy",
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
              "1. Information We Collect",
              "We collect information you provide directly to us, including your name, email address, and profile information when you create an account or use our services.",
            ),

            _buildSection(
              "2. How We Use Your Information",
              "We use the information we collect to provide, maintain, and improve our services, to communicate with you, and to personalize your experience.",
            ),

            _buildSection(
              "3. Information Sharing",
              "We do not share your personal information with third parties except as described in this privacy policy or with your consent.",
            ),

            _buildSection(
              "4. Data Security",
              "We implement appropriate security measures to protect your personal information from unauthorized access, alteration, or destruction.",
            ),

            _buildSection(
              "5. Your Rights",
              "You have the right to access, update, or delete your personal information at any time through your account settings.",
            ),

            _buildSection(
              "6. Contact Us",
              "If you have any questions about this Privacy Policy, please contact us at info@appworks.store",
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