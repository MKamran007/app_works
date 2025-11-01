import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';
import '../../../res/color/color.dart';
import '../../../res/image/image.dart';
import '../../../utils/utils.dart';
import '../../../view_model/controllers/fetch_service_controller/fetch_service_controller.dart';

// Add this helper function at the top of the file, outside the class
int _safeParseInt(String value) {
  try {
    return int.parse(value.trim());
  } catch (e) {
    debugPrint("Error parsing int: $value");
    return 0;
  }
}

class ViewServicesScreen extends StatelessWidget {
  final String serviceType;
  final int bIndex;
  const ViewServicesScreen({super.key, required this.serviceType, required this.bIndex});

  @override
  Widget build(BuildContext context) {
    FetchServicesController fetchServicesController = Get.put(FetchServicesController());

    final height = MediaQuery.of(context).size.height * 1;
    final width = MediaQuery.of(context).size.width * 1;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
          serviceType == "primary" ? "Primary" : "Secondary",
          style: GoogleFonts.montserrat(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppColors.primaryTextTextColor,
          ),
        ),
        elevation: 0,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // PRIMARY SERVICE SECTION
              Visibility(
                visible: serviceType == "primary",
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppColors.whiteColor,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            spreadRadius: 1,
                            blurRadius: 5,
                            offset: Offset(2, 2),
                          ),
                        ],
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(horizontal: 3),
                        leading: Container(
                          width: width * 0.3,
                          height: height * 0.3,
                          decoration: BoxDecoration(
                            color: AppColors.grayColor,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: ClipRRect(
                            borderRadius:  BorderRadius.circular(8),
                            child: Image.asset(
                              AppImages.facialImg,
                              fit: BoxFit.cover,
                              width: width,
                              errorBuilder: (context, error, stackTrace) =>
                              const Icon(Icons.error),
                            ),
                          ),
                        ),
                        title: Text(
                          fetchServicesController.allServices[bIndex].primaryService.category.toString(),
                          style: GoogleFonts.montserrat(
                            fontSize: 14,
                            color: AppColors.primaryTextTextColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        subtitle: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(7),
                                border: Border.all(color: Color(0xffCACACA)),
                              ),
                              child: Text(
                                "${_safeParseInt(fetchServicesController.allServices[bIndex].primaryService.price) - _safeParseInt(fetchServicesController.allServices[bIndex].primaryService.discount)} د.ب ",
                                style: GoogleFonts.montserrat(
                                  fontSize: 15,
                                  color: AppColors.primaryTextTextColor,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                        trailing: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              "upto ${Utils().calculateDiscountPercentage(fetchServicesController.allServices[bIndex].primaryService.price, fetchServicesController.allServices[bIndex].primaryService.discount)}% off",
                              style: GoogleFonts.montserrat(
                                fontSize: 8,
                                color: AppColors.redColor,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              fetchServicesController.allServices[bIndex].primaryService.price,
                              style: GoogleFonts.montserrat(
                                fontSize: 16,
                                color: Color(0xff737373),
                                fontWeight: FontWeight.w600,
                                decoration: TextDecoration.lineThrough,
                                decorationColor: Color(0xff737373),
                                decorationThickness: 2,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: height * 0.015),
                    Text(
                      "Sub services",
                      style: GoogleFonts.montserrat(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryTextTextColor,
                      ),
                    ),
                    SizedBox(height: height * 0.017),
                    ListView.builder(
                      itemCount: fetchServicesController.allServices[bIndex].primaryService.subServices.length,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final data = fetchServicesController.allServices[bIndex].primaryService.subServices[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8.0),
                          child: Container(
                            padding: EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: AppColors.whiteColor,
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  spreadRadius: 1,
                                  blurRadius: 5,
                                  offset: Offset(2, 2),
                                ),
                              ],
                            ),
                            child: ListTile(
                              contentPadding: const EdgeInsets.symmetric(horizontal: 3),
                              leading: Container(
                                width: width * 0.3,
                                height: height * 0.3,
                                decoration: BoxDecoration(
                                  color: AppColors.grayColor,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: ClipRRect(
                                  borderRadius:  BorderRadius.circular(8),
                                  child: Image.asset(
                                    AppImages.facialImg,
                                    fit: BoxFit.cover,
                                    width: width,
                                    errorBuilder: (context, error, stackTrace) =>
                                    const Icon(Icons.error),
                                  ),
                                ),
                              ),
                              title: Text(
                                data.category,
                                style: GoogleFonts.montserrat(
                                  fontSize: 14,
                                  color: AppColors.primaryTextTextColor,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              subtitle: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    padding: EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(7),
                                      border: Border.all(color: Color(0xffCACACA)),
                                    ),
                                    child: Text(
                                      "${_safeParseInt(data.price) - _safeParseInt(data.discount)} د.ب ",
                                      style: GoogleFonts.montserrat(
                                        fontSize: 15,
                                        color: AppColors.primaryTextTextColor,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              trailing: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    "upto ${Utils().calculateDiscountPercentage(data.price, data.discount)}% off",
                                    style: GoogleFonts.montserrat(
                                      fontSize: 8,
                                      color: AppColors.redColor,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  Text(
                                    data.price,
                                    style: GoogleFonts.montserrat(
                                      fontSize: 16,
                                      color: Color(0xff737373),
                                      fontWeight: FontWeight.w600,
                                      decoration: TextDecoration.lineThrough,
                                      decorationColor: Color(0xff737373),
                                      decorationThickness: 2,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),

              // SECONDARY SERVICE SECTION
              Visibility(
                visible: serviceType == "secondary",
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppColors.whiteColor,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            spreadRadius: 1,
                            blurRadius: 5,
                            offset: Offset(2, 2),
                          ),
                        ],
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(horizontal: 3),
                        leading: Container(
                          width: width * 0.3,
                          height: height * 0.3,
                          decoration: BoxDecoration(
                            color: AppColors.grayColor,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: ClipRRect(
                            borderRadius:  BorderRadius.circular(8),
                            child: Image.asset(
                              AppImages.mackupImg,
                              fit: BoxFit.cover,
                              width: width,
                              errorBuilder: (context, error, stackTrace) =>
                              const Icon(Icons.error),
                            ),
                          ),
                        ),
                        title: Text(
                          fetchServicesController.allServices[bIndex].secondaryService.category.toString(),
                          style: GoogleFonts.montserrat(
                            fontSize: 14,
                            color: AppColors.primaryTextTextColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        subtitle: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(7),
                                border: Border.all(color: Color(0xffCACACA)),
                              ),
                              child: Text(
                                // FIXED: Changed from primaryService.discount to secondaryService.discount
                                "${_safeParseInt(fetchServicesController.allServices[bIndex].secondaryService.price) - _safeParseInt(fetchServicesController.allServices[bIndex].secondaryService.discount)} د.ب ",
                                style: GoogleFonts.montserrat(
                                  fontSize: 15,
                                  color: AppColors.primaryTextTextColor,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                        trailing: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              "upto ${Utils().calculateDiscountPercentage(fetchServicesController.allServices[bIndex].secondaryService.price, fetchServicesController.allServices[bIndex].secondaryService.discount)}% off",
                              style: GoogleFonts.montserrat(
                                fontSize: 8,
                                color: AppColors.redColor,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              fetchServicesController.allServices[bIndex].secondaryService.price,
                              style: GoogleFonts.montserrat(
                                fontSize: 16,
                                color: Color(0xff737373),
                                fontWeight: FontWeight.w600,
                                decoration: TextDecoration.lineThrough,
                                decorationColor: Color(0xff737373),
                                decorationThickness: 2,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: height * 0.015),
                    Text(
                      "Sub services",
                      style: GoogleFonts.montserrat(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryTextTextColor,
                      ),
                    ),
                    SizedBox(height: height * 0.017),
                    ListView.builder(
                      itemCount: fetchServicesController.allServices[bIndex].secondaryService.subServices.length,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final data = fetchServicesController.allServices[bIndex].secondaryService.subServices[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8.0),
                          child: Container(
                            padding: EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: AppColors.whiteColor,
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  spreadRadius: 1,
                                  blurRadius: 5,
                                  offset: Offset(2, 2),
                                ),
                              ],
                            ),
                            child: ListTile(
                              contentPadding: const EdgeInsets.symmetric(horizontal: 3),
                              leading: Container(
                                width: width * 0.3,
                                height: height * 0.3,
                                decoration: BoxDecoration(
                                  color: AppColors.grayColor,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: ClipRRect(
                                  borderRadius:  BorderRadius.circular(8),
                                  child: Image.asset(
                                    AppImages.mackupImg,
                                    fit: BoxFit.cover,
                                    width: width,
                                    errorBuilder: (context, error, stackTrace) =>
                                    const Icon(Icons.error),
                                  ),
                                ),
                              ),
                              title: Text(
                                data.category,
                                style: GoogleFonts.montserrat(
                                  fontSize: 14,
                                  color: AppColors.primaryTextTextColor,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              subtitle: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    padding: EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(7),
                                      border: Border.all(color: Color(0xffCACACA)),
                                    ),
                                    child: Text(
                                      "${_safeParseInt(data.price) - _safeParseInt(data.discount)} د.ب ",
                                      style: GoogleFonts.montserrat(
                                        fontSize: 15,
                                        color: AppColors.primaryTextTextColor,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              trailing: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    "upto ${Utils().calculateDiscountPercentage(data.price, data.discount)}% off",
                                    style: GoogleFonts.montserrat(
                                      fontSize: 8,
                                      color: AppColors.redColor,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  Text(
                                    data.price,
                                    style: GoogleFonts.montserrat(
                                      fontSize: 16,
                                      color: Color(0xff737373),
                                      fontWeight: FontWeight.w600,
                                      decoration: TextDecoration.lineThrough,
                                      decorationColor: Color(0xff737373),
                                      decorationThickness: 2,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

