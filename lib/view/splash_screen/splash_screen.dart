import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../res/color/color.dart';
import '../../res/image/image.dart';
import '../../view_model/services/splash_service/splash_service.dart';



class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  SplashServices splashServices = SplashServices();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    splashServices.isLogin(context);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image(image: AssetImage(AppImages.icAppLogo), height: 150, width: 150),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Text(
                  'Glam and Go',
                  style: GoogleFonts.poppins(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primaryColor
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
