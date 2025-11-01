import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../res/color/color.dart';
import '../../res/image/image.dart';
import '../../utils/routes/route_name.dart';
import '../../view_model/controllers/services_controller/services_controller.dart';

class StartServicesScreen extends StatefulWidget {
  const StartServicesScreen({super.key});

  @override
  State<StartServicesScreen> createState() => _StartServicesScreenState();
}

class _StartServicesScreenState extends State<StartServicesScreen> {

  ServicesController servicesController = Get.put(ServicesController());


  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height * 1;
    final width = MediaQuery.of(context).size.width * 1;
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
          "Services",
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryTextTextColor,
            ),
        ),
        elevation: 0,
        automaticallyImplyLeading: true,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(AppImages.emptyServicesImg),
                  SizedBox(height: height * 0.05),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Text(
                      'You are not providing any services!',
                      style: GoogleFonts.ubuntu(
                        fontSize: 19,
                        color: AppColors.primaryTextTextColor,
                        fontWeight: FontWeight.w400,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  SizedBox(height: height * 0.04),
                  GestureDetector(
                    onTap: (){
                      _serviceConformDialog(context);
                      //Navigator.pushNamed(context, RouteName.servicesScreen);
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      decoration: BoxDecoration(
                        gradient: AppColors.textGradient,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Text(
                          "Add your own Services",
                          style: GoogleFonts.ubuntu(
                            fontSize: 19,
                            fontWeight: FontWeight.w400,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }


  void _serviceConformDialog(BuildContext context, ) {
    final height = MediaQuery.of(context).size.height * 1;
    final width = MediaQuery.of(context).size.width * 1;
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.white,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  onTap: (){
                    Navigator.of(context).pop();
                  },
                  child: Align(
                    alignment: Alignment.topRight,
                    child: Icon(Icons.cancel, color: Color(0xff808080), size: 27,),
                  ),
                ),
                Image.asset(AppImages.noticeIcon, height: height * 0.12,),
                SizedBox(height: height * 0.01),
                Text("Notice",
                  style: GoogleFonts.montserrat(
                    fontSize: 20,
                    color: AppColors.primaryTextTextColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: height * 0.01),
                Text("We encourage you to offer your services. However, please note that any fraudulent or misleading activity may result in a ban, and your account will be permanently suspended.",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.montserrat(
                    fontSize: 14,
                    color: AppColors.primaryTextTextColor,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(height: height * 0.023),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: (){
                        Navigator.of(context).pop();
                      },
                      child: Container(
                        height: height * 0.055,
                        width: width * 0.35,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Color(0xffBD42DB))
                        ),
                        child: Center(
                          child: Text(
                            "Close",
                            style: GoogleFonts.inter(
                              fontSize: 16,
                              color: AppColors.primaryTextTextColor,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: width * 0.015),
                    GestureDetector(
                      onTap: (){
                        Navigator.of(context).pop();
                        Navigator.pushNamed(context, RouteName.addServicesScreen);
                      },
                      child: Container(
                        height: height * 0.055,
                        width: width * 0.35,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            gradient: AppColors.textGradient,
                        ),
                        child: Center(
                          child: Text(
                            "Agree",
                            style: GoogleFonts.inter(
                              fontSize: 16,
                              color: AppColors.whiteColor,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

              ],
            ),
          ),
        );
      },
    );
  }
}

