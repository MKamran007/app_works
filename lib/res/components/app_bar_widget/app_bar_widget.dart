import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../color/color.dart';

class AppBarWidget extends StatelessWidget {
  final String title;
  final bool showBackButton;
  final Widget? actionButton;

  const AppBarWidget({
    super.key,
    required this.title,
    this.actionButton,
    this.showBackButton = true,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height * 1;
    final width = MediaQuery.of(context).size.width * 1;
    return Column(
      children: [
        Container(
          height: height * 0.09,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Back Button
              if (showBackButton)
                Padding(
                  padding: EdgeInsets.only(right: width * 0.06),
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      height: 33,
                      width: 33,
                      decoration: BoxDecoration(
                        border: Border.all(color: Color(0xffF3F3F3)),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Center(
                        child: Icon(
                          size: 17,
                          Icons.arrow_back_ios_new_rounded,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                )
              else
                SizedBox(width: width * 0.06),

              /// Title
              Expanded(
                child: Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    color: Color(0xff2E2E2E),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              /// Action Button (Aligned properly)
              if (actionButton != null)
                  Container(
                    alignment: Alignment.center,
                    child: actionButton,
                  )
              else
                SizedBox(width: width * 0.06),
            ],
          ),
        ),
        Divider(color: AppColors.grayColor),
      ],
    );
  }
}
