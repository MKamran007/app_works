import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

import '../../color/color.dart';

class RoundButton extends StatelessWidget {
  final String title;
  final VoidCallback onPress;
  final Color color, textColor;
  final bool loading;

  const RoundButton({
    super.key,
    required this.title,
    required this.onPress,
    this.textColor = AppColors.whiteColor,
    this.color = AppColors.secondaryColor,
    this.loading = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: loading ? null : onPress,
      child: Container(
        height: 50,
        width: double.infinity,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: loading
              ? const SpinKitWave(
            color: AppColors.primaryColor,
            size: 25.0,
          )
              : ShaderMask(
            shaderCallback: (bounds) => AppColors.textGradient.createShader(bounds),
              child: Text(
                title,
                style: GoogleFonts.inter(fontSize: 18, color: textColor, fontWeight: FontWeight.w700),
              ),
            ),
        ),
      ),
    );
  }
}


