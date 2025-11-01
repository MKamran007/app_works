import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../color/color.dart';

class CustomDatePicker extends StatelessWidget {
  final String label;
  final Rx<DateTime?> selectedDate;

  const CustomDatePicker({super.key, required this.label, required this.selectedDate});

  Future<void> _pickDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDate.value ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      selectedDate.value = pickedDate;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _pickDate(context),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.textFieldDefaultBorderColor),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(Icons.date_range_outlined, color: Color(0xffCCCCCC), size: 22),
            const SizedBox(width: 10),
            Obx(() => Text(
              selectedDate.value != null
                  ? "${selectedDate.value!.day}-${selectedDate.value!.month}-${selectedDate.value!.year}"
                  : label,
              style: GoogleFonts.poppins(
                fontSize: 13,
                color: AppColors.secondaryTextColor,
                fontWeight: FontWeight.w400,
              ),
            )),
          ],
        ),
      ),
    );
  }
}
