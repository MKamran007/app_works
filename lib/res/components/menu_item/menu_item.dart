import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../color/color.dart';

class MenuItem extends StatelessWidget {
  final String title;
  final String image;
  final Color backgroundColor;
  final VoidCallback onPress;

  const MenuItem({
    super.key,
    required this.title,
    required this.image,
    required this.backgroundColor,
    required this.onPress
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPress,
      child: Container(
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(image),
            const SizedBox(height: 8),
            Text(
              title,
              style: GoogleFonts.poppins(
                fontSize: 12,
                color: AppColors.primaryTextTextColor,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}