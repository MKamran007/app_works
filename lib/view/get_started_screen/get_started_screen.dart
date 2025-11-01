import 'package:flutter/material.dart';
import 'package:app_works/res/image/image.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../res/color/color.dart';
import '../../res/components/round_button/round_button.dart';
import '../../utils/routes/route_name.dart';

class GetStartedScreen extends StatefulWidget {
  const GetStartedScreen({super.key});

  @override
  _GetStartedScreenState createState() => _GetStartedScreenState();
}

class _GetStartedScreenState extends State<GetStartedScreen> {


  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height * 1;
    final width = MediaQuery.of(context).size.width * 1;
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(color: AppColors.whiteColor),
        child: Column(
          children: [
            Container(
              width: width,
              height: height * 0.4,
              decoration: const BoxDecoration(
                color: AppColors.scaffoldBackgroundColor,
              ),
              child: Stack(
                children: [
                  SizedBox(
                    height: height * 0.4,
                    width: width,
                    child: Image.asset(
                      AppImages.getStartedImg,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    bottom: 0.0,
                    child: Container(
                      width: width,
                      height: height * 0.32,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            AppColors.whiteColor,
                            Colors.transparent,
                          ],
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 7.0, vertical: 10),
                child: Column(
                  children: [
                    Text(
                      "Welcome to Glam and Glow",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.montserrat(
                        fontSize: 24,
                        color: AppColors.primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: height * 0.04),
                    Text(
                      "Manage your salon appointments, explore services, and connect with your favorite beauticians—all in one place.",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.montserrat(
                        fontSize: 15,
                        color: AppColors.primaryTextTextColor,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 10),
              child: RoundButton(
                title: "Get Started",
                loading: false,
                textColor: AppColors.primaryColor,
                onPress: (){
                  Navigator.pushNamed(context, RouteName.loginScreen);
                }
              ),
            ),
            SizedBox(height: height * 0.02),
          ],
        ),
      ),
        );
  }
}