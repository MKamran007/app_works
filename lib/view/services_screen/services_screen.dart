import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:app_works/utils/utils.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';
import '../../../res/color/color.dart';
import '../../data/response/status.dart';
import '../../res/components/service_card/service_card.dart';
import '../../res/image/image.dart';
import '../../res/toggle_switch_component/toggle_switch_component.dart';
import '../../utils/routes/route_name.dart';
import '../../view_model/controllers/fetch_service_controller/fetch_service_controller.dart';

class ServicesScreen extends StatefulWidget {
  const ServicesScreen({super.key});

  @override
  State<ServicesScreen> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<ServicesScreen> {

  FetchServicesController fetchServicesController = Get.put(FetchServicesController());

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchServicesController.fetchUserService();
  }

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
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 8),
            child: Row(
              children: [
                GestureDetector(
                  onTap:(){
                    Navigator.pushNamed(context, RouteName.messagesMainScreen);
                  },
                    child: Image.asset(AppImages.chatIcon, height: height * 0.038),
                ),
                SizedBox(width: width * 0.04),
                GestureDetector(
                  onTap: (){
                    Navigator.pushNamed(context, RouteName.myServicesAppointmentsScreen);
                  },
                    child: Image.asset(AppImages.appointments2Icon, height: height * 0.038),
                ),
              ],
            ),
          ),
        ],
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10),
        child: Obx(() {
          switch (fetchServicesController.rxUserServiceRequestStatus.value) {
            case Status.LOADING:
              return Shimmer.fromColors(
                baseColor: Colors.blueGrey.withOpacity(0.4),
                highlightColor: Colors.blueGrey.withOpacity(0.06),
                child: SizedBox(
                  height: height * 0.35,
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: Colors.white,
                    ),
                  ),
                ),
              );
            case Status.ERROR:
              return Text(fetchServicesController.errorUserService.value.toString());
            case Status.COMPLETE:
              final data = fetchServicesController.userService.value!;
              return Column(
                children: [
                  ToggleSwitchComponent(
                    title: "Active Services",
                    switchValue: data.appointmentAvailable,
                    onToggle: (value) {
                      fetchServicesController.updateAppointmentAvailability(value);
                    },
                  ),
                  SizedBox(height: height * 0.02),
                  GestureDetector(
                    onTap: (){
                      Navigator.pushNamed(context, RouteName.servicesDetailsScreen);
                    },
                    child: ServiceCard(
                      imageUrl: AppImages.servicesImg,
                      name: data.name.toString(),
                      specialty: data.primaryService.category,
                      serviceRange: "25-100 Dinars",
                      location: data.address,
                      discount: Utils().calculateDiscountPercentage(data.primaryService.price, data.primaryService.discount),
                      rating: double.parse(fetchServicesController.calculateAverageRating(data.reviews).toStringAsFixed(1)),
                      totalReview: data.reviews.length.toString(),
                    ),
                  ),
                ],
              );
          }
        }),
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

