import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../res/color/color.dart';


class AddToggleSwitchComponent extends StatelessWidget {
  final String title;
  final RxBool switchValue;
  final ValueChanged<bool> onToggle;

  // Constructor for the custom widget
  const AddToggleSwitchComponent({super.key,
    required this.title,
    required this.switchValue,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 11.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            title,
            style: GoogleFonts.montserrat(
              fontSize: 13,
              color: AppColors.primaryTextTextColor,
              fontWeight: FontWeight.w600,
            ),
          ),
          Obx(() => FlutterSwitch(
            padding: 2,
            height: 20,
            width: 40,
            value: switchValue.value,
            borderRadius: 30.0,
            showOnOff: false,
            activeColor: Color(0xffDFC0EB),
            activeToggleColor: AppColors.primaryColor,
            inactiveToggleColor:  AppColors.primaryColor,
            inactiveColor: const Color(0xff787880).withOpacity(0.16),
            onToggle: onToggle,
          ),
          ),
        ],
      ),
    );
  }
}
