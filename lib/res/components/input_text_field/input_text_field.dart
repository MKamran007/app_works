import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../color/color.dart';

class InputTextField extends StatelessWidget {
  final TextEditingController myController;
  final FocusNode focusNode;
  final FormFieldSetter onFieldSubmittedValue;
  final FormFieldValidator onValidator;
  final TextInputType keyBoardType;
  final String hint;
  final Widget? error;
  final String label;
  final bool obscureText;
  final Function(String)? onChanged;
  final String obscuringCharacter;
  final bool enable, autoFocus;
  final IconData? suffixIcon;
  final IconData? prefixIcon;
  final VoidCallback? onSuffixIconPress;

  const InputTextField({
    super.key,
    required this.myController,
    required this.focusNode,
    required this.onFieldSubmittedValue,
    required this.keyBoardType,
    required this.obscureText,
    required this.hint,
    this.onChanged,
    this.error,
    required this.label,
    this.enable = true,
    required this.onValidator,
    this.autoFocus = false,
    this.suffixIcon,
    this.onSuffixIconPress,
    this.prefixIcon,
    this.obscuringCharacter = '●',
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height * 1;
    final width = MediaQuery.of(context).size.width * 1;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 5),
            child: Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 12,
                color: AppColors.primaryTextTextColor,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
         TextFormField(
          controller: myController,
          focusNode: focusNode,
          obscureText: obscureText,
          obscuringCharacter: obscureText ? obscuringCharacter : '*',
          onFieldSubmitted: onFieldSubmittedValue,
          validator: onValidator,
          keyboardType: keyBoardType,
          enabled: enable,
          onChanged: onChanged,
          cursorColor: AppColors.primaryColor,
          style: GoogleFonts.poppins(
            fontSize: 13,
            color: error != null ? Colors.redAccent : AppColors.primaryTextTextColor,
            fontWeight: FontWeight.w400,
          ),
          decoration: InputDecoration(
            error: error,
            errorStyle: GoogleFonts.poppins(
              color: Colors.redAccent,
              fontSize: 11,
              fontWeight: FontWeight.w300,
              height: 0,
            ),
            hintText: hint,
            fillColor: AppColors.whiteColor,
            filled: true,
            isDense: true,
            contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
            hintStyle: GoogleFonts.inter(
              fontSize: 13,
              color: AppColors.secondaryTextColor,
              fontWeight: FontWeight.w400,
            ),
            border: const OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.textFieldDefaultFocus),
              borderRadius: BorderRadius.all(Radius.circular(8)),
            ),
            focusedBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.secondaryColor),
              borderRadius: BorderRadius.all(Radius.circular(8)),
            ),
            errorBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.redColor),
              borderRadius: BorderRadius.all(Radius.circular(8)),
            ),
            enabledBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.textFieldDefaultBorderColor),
              borderRadius: BorderRadius.all(Radius.circular(8)),
            ),
            prefixIcon: prefixIcon != null
                ? Icon(prefixIcon, color: Color(0xffCCCCCC), size: 22)
                : null,
            suffixIcon: suffixIcon != null
                ? GestureDetector(onTap: onSuffixIconPress, child: Icon(suffixIcon, size: 20))
                : null,
          ),
        ),
      ],
    );
  }
}



