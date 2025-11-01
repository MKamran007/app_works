import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../color/color.dart';
import '../../image/image.dart';

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height * 1;
    final width = MediaQuery.of(context).size.width * 1;
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.primaryColor,
          borderRadius: BorderRadius.circular(16),
        ),
        padding: EdgeInsets.symmetric(vertical: 15, horizontal: 10),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children:  [
                  Text(
                    "Welcome Back",
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      color: AppColors.whiteColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: height * 0.008),
                  Text(
                    "Admin",
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: AppColors.whiteColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: height * 0.05),
                  Text(
                    'Online',
                    style: GoogleFonts.poppins(
                      fontSize: 11,
                      color: AppColors.whiteColor,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
            Image.asset(
              AppImages.icAppLogo,
              width: 100,
              height: 100,
            ),
          ],
        ),
      ),
    );
  }
}