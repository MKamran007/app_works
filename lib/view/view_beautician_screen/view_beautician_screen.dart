import 'package:cached_network_image/cached_network_image.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:app_works/res/app_urls/app_url.dart';
import 'package:app_works/view/view_beautician_screen/view_services_screen/view_services_screen.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';
import '../../../res/color/color.dart';
import '../../data/response/status.dart';
import '../../res/image/image.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import '../../utils/routes/route_name.dart';
import '../../utils/utils.dart';
import '../../view_model/controllers/fetch_service_controller/fetch_service_controller.dart';
import '../appointment_booking_screen/appointment_booking_screen.dart';
import '../chat_screen/chat_screen.dart';

class ViewBeauticianScreen extends StatelessWidget {
  final int index;
  const ViewBeauticianScreen({super.key, required this.index});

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
          "View Beautician",
          style: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.primaryTextTextColor,
          ),
        ),
        elevation: 0,
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10),
              child: SingleChildScrollView(
                child: Obx(() {
                  switch (fetchServicesController.rxRequestStatus.value) {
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
                      return Text(fetchServicesController.error.value.toString());
                    case Status.COMPLETE:
                      final data = fetchServicesController.allServices[index];
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: AppColors.whiteColor,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: Color(0xffDCDCDC)),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  spreadRadius: 1,
                                  blurRadius: 5,
                                  offset: Offset(2, 2),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                ListTile(
                                  contentPadding: const EdgeInsets.symmetric(horizontal: 3),
                                  leading: Container(
                                    width: width * 0.25,
                                    height: height * 0.15,
                                    decoration: BoxDecoration(
                                      color: AppColors.grayColor,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: ClipRRect(
                                      borderRadius:  BorderRadius.circular(8),
                                      child: Image.asset(
                                        AppImages.servicesImg,
                                        fit: BoxFit.cover,
                                        width: width,
                                        errorBuilder: (context, error, stackTrace) =>
                                        const Icon(Icons.error),
                                      ),
                                    ),
                                  ),
                                  title: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        data.name.toString(),
                                        style: GoogleFonts.inter(
                                          fontSize: 16,
                                          color: AppColors.primaryTextTextColor,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      // Row(
                                      //   children: [
                                      //     Image.asset(AppImages.reportIcon, height: 20),
                                      //     SizedBox(width: width * 0.03),
                                      //     GestureDetector(
                                      //       onTap: (){
                                      //         String fileUrl = "${AppUrl.contentShareApi}${data.id.toString()}}";
                                      //         Utils().shareContent(fileUrl);
                                      //       },
                                      //         child: Image.asset(AppImages.share2Icon, height: 20),
                                      //     ),
                                      //   ],
                                      // )
                                    ],
                                  ),
                                  subtitle: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Specialty: ${data.primaryService.category}",
                                        style: GoogleFonts.inter(
                                          fontSize: 12,
                                          color: AppColors.secondaryTextColor,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                      SizedBox(height: height * 0.015),
                                      Container(
                                        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: data.appointmentAvailable ? Color(0xffADFFA3) : Color(0xffFFBDBD),
                                          borderRadius: BorderRadius.circular(6),
                                        ),
                                        child: Text(
                                          data.appointmentAvailable ? "Appointment Available" : "Appointment Unavailable",
                                          style: GoogleFonts.montserrat(
                                            fontSize: 8,
                                            color: data.appointmentAvailable ? Color(0xff219B10) : Color(0xffFF3F3F),
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: height * 0.01),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Container(
                                        padding: EdgeInsets.all(8),
                                        decoration: ShapeDecoration(
                                          color: Color(0xffEBE1FF),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(6),
                                          ),
                                        ),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              "Appointment Booked",
                                              style: GoogleFonts.inter(
                                                fontSize: 10,
                                                color: AppColors.primaryTextTextColor,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                            const SizedBox(height: 5),
                                            Text(
                                              data.appointmentBooked.toString(),
                                              style: GoogleFonts.inter(
                                                fontSize: 16,
                                                color: AppColors.primaryTextTextColor,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 10), // Space betwee]n the two containers
                                    Expanded(
                                      child: Container(
                                        padding: EdgeInsets.all(8),
                                        decoration: ShapeDecoration(
                                          color: Color(0xffFFEBE1),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(6),
                                          ),
                                        ),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              "Average Ratings",
                                              style: GoogleFonts.inter(
                                                fontSize: 10,
                                                color: AppColors.primaryTextTextColor,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                            const SizedBox(height: 5),
                                            Row(
                                              children: [
                                                Text(
                                                  fetchServicesController.calculateAverageRating(data.reviews).toStringAsFixed(1),
                                                  style: GoogleFonts.inter(
                                                    fontSize: 16,
                                                    color: AppColors.primaryTextTextColor,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                                Icon(Icons.star, color: Color(0xffDB922A))
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: height * 0.015),
                          Container(
                            width: double.infinity,
                            padding: EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: AppColors.whiteColor,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: Color(0xffDCDCDC)),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  spreadRadius: 1,
                                  blurRadius: 5,
                                  offset: Offset(2, 2),
                                ),
                              ],
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 7),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "Description",
                                    style: GoogleFonts.inter(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.primaryTextTextColor,
                                    ),
                                  ),
                                  SizedBox(height: height * 0.006),
                                  Text(
                                    data.description.toString(),
                                    style: GoogleFonts.inter(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.secondaryTextColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: height * 0.015),
                          Container(
                            padding: EdgeInsets.all(6),
                            width: width,
                            decoration: BoxDecoration(
                              color: AppColors.whiteColor,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: Color(0xffDCDCDC)),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  spreadRadius: 1,
                                  blurRadius: 5,
                                  offset: Offset(2, 2),
                                ),
                              ],
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 7),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "My Services",
                                    style: GoogleFonts.inter(
                                      fontSize: 17,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.primaryTextTextColor,
                                    ),
                                  ),
                                  SizedBox(height: height * 0.02),
                                  Text(
                                    "Primary",
                                    style: GoogleFonts.inter(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.primaryTextTextColor,
                                    ),
                                  ),
                                  SizedBox(height: height * 0.01),
                                  ListTile(
                                    onTap: (){
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => ViewServicesScreen(serviceType: "primary" ,bIndex: index),
                                        ),
                                      );
                                      },
                                    contentPadding: const EdgeInsets.symmetric(horizontal: 3),
                                    leading: Container(
                                      width: width * 0.17,
                                      height: height * 0.15,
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
                                    title: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          data.primaryService.category.toString(),
                                          style: GoogleFonts.inter(
                                            fontSize: 15,
                                            color: AppColors.primaryTextTextColor,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        Icon(Icons.arrow_forward_ios_outlined, size: 18),
                                      ],
                                    ),
                                    subtitle: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          data.primaryService.description.toString(),
                                          style: GoogleFonts.inter(
                                            fontSize: 12,
                                            color: AppColors.secondaryTextColor,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                        Divider(color: Color(0xffE8E8E8))
                                      ],
                                    ),
                                  ),
                                  SizedBox(height: height * 0.02),
                                  Text(
                                    "Secondary",
                                    style: GoogleFonts.inter(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.primaryTextTextColor,
                                    ),
                                  ),
                                  SizedBox(height: height * 0.01),
                                  ListView.builder(
                                    itemCount: 1,
                                    shrinkWrap: true,
                                    physics: NeverScrollableScrollPhysics(),
                                    itemBuilder: (context, index) {
                                      return ListTile(
                                        onTap: (){
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) => ViewServicesScreen(serviceType: "secondary", bIndex: index),
                                            ),
                                          );
                                        },
                                        contentPadding: const EdgeInsets.symmetric(horizontal: 3),
                                        leading: Container(
                                          width: width * 0.17,
                                          height: height * 0.15,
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
                                        title: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              data.secondaryService.category.toString(),
                                              style: GoogleFonts.inter(
                                                fontSize: 15,
                                                color: AppColors.primaryTextTextColor,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            Icon(Icons.arrow_forward_ios_outlined, size: 18),
                                          ],
                                        ),
                                        subtitle: Column(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              data.secondaryService.description.toString(),
                                              style: GoogleFonts.inter(
                                                fontSize: 12,
                                                color: AppColors.secondaryTextColor,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                            Divider(color: Color(0xffE8E8E8))
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: height * 0.015),
                          Text(
                            "Reviews (${data.reviews.length})",
                            style: GoogleFonts.inter(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primaryTextTextColor,
                            ),
                          ),
                          SizedBox(height: height * 0.015),
                          ListView.builder(
                            itemCount: data.reviews.length,
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemBuilder: (context, index) {
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 8.0),
                                child: Container(
                                  width: width,
                                  padding: EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                      color: Color(0xffEBE1FF),
                                      borderRadius: BorderRadius.circular(8)
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      RatingBarIndicator(
                                        rating: data.reviews[index].rating,
                                        itemBuilder: (context, index) => Icon(
                                          Icons.star,
                                          color: Color(0xffDB922A),
                                        ),
                                        itemCount: 5,
                                        itemSize: 25,
                                        direction: Axis.horizontal,
                                      ),
                                      SizedBox(height: height * 0.01),
                                      Text(
                                        data.reviews[index].description,
                                        style: GoogleFonts.inter(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w400,
                                          color: AppColors.primaryTextTextColor,
                                        ),
                                      ),
                                      SizedBox(height: height * 0.01),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                          Text(
                                            data.reviews[index].username,
                                            style: GoogleFonts.montserrat(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w400,
                                              color: AppColors.secondaryTextColor,
                                            ),
                                          ),
                                          Text(
                                            Utils().timeAgo(data.reviews[index].timestamp),
                                            style: GoogleFonts.robotoSlab(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w400,
                                              color: AppColors.secondaryTextColor,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                          SizedBox(height: height * 0.015),
                          Visibility(
                            visible: data.reviews.length > 2,
                            child: ShaderMask(
                              shaderCallback: (bounds) => AppColors.textGradient.createShader(bounds),
                              child: Text(
                                "Show older reviews ...",
                                style: GoogleFonts.montserrat(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.secondaryColor,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: height * 0.035),
                          Text(
                            "Add your review!",
                            style: GoogleFonts.montserrat(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primaryTextTextColor,
                            ),
                          ),
                          SizedBox(height: height * 0.015),
                          RatingBar(
                            initialRating: fetchServicesController.userRating.value,
                            minRating: 1,
                            direction: Axis.horizontal,
                            allowHalfRating: true,
                            itemCount: 5,
                            itemSize: 50,
                            ratingWidget: RatingWidget(
                              full: Icon(Icons.star, color: Color(0xffDB922A)),
                              half: Icon(Icons.star_half, color: Color(0xffDB922A)),
                              empty: Icon(Icons.star_border, color: Color(0xffC9BCAD)),
                            ),
                            onRatingUpdate: (rating) {
                              fetchServicesController.updateRating(rating);
                            },
                          ),
                          SizedBox(height: height * 0.015),
                          TextFormField(
                            controller: fetchServicesController.desController,
                            focusNode: fetchServicesController.desFocusNode,
                            maxLines: 2,
                            minLines: 2,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.white,
                              contentPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 12),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide.none,
                              ),
                              hintText: "Add your review ...",
                              hintStyle: GoogleFonts.montserrat(
                                fontSize: 13,
                                color: AppColors.secondaryTextColor,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            style: TextStyle(fontSize: 16),
                          ),
                          SizedBox(height: height * 0.04),
                          GestureDetector(
                            onTap: () async{
                              await fetchServicesController.addReviewToService(data.id.toString(), "Kami07",);
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                              decoration: BoxDecoration(
                                gradient: AppColors.textGradient,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    "Submit review",
                                    style: GoogleFonts.montserrat(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white,
                                    ),
                                  ),
                                  SizedBox(width: width * 0.03),
                                  Icon(Icons.arrow_forward, color: AppColors.whiteColor),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: height * 0.02),
                        ],
                      );
                  }
                }),
              ),
            ),
          ),

          Visibility(
            visible: fetchServicesController.allServices[index].id != FirebaseAuth.instance.currentUser!.uid,
            child: Container(
              color: Colors.grey.shade200,
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 15),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ChatScreen(
                              currentUserId: FirebaseAuth.instance.currentUser!.uid,
                              otherUserId: fetchServicesController.allServices[index].id,
                              otherUserName: fetchServicesController.allServices[index].name,
                              otherUserProfileImage: fetchServicesController.allServices[index].profileImage,
                            ),
                          ),
                        );
                      },
                      child: Container(
                        height: height * 0.063,
                        width: width * 0.35,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Color(0xffBD42DB))
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(AppImages.messageIcon),
                            SizedBox(width: width * 0.02),
                            Text(
                              "Message Me",
                              style: GoogleFonts.montserrat(
                                fontSize: 11,
                                color: AppColors.primaryTextTextColor,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: width * 0.01),
                  Expanded(
                    child: GestureDetector(
                      onTap:fetchServicesController.allServices[index].appointmentAvailable ? () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => AppointmentBookingScreen(serviceId: fetchServicesController.allServices[index].id, image: fetchServicesController.allServices[index].primaryService.image),
                          ),
                        );
                      }: null,
                      child: Container(
                        height: height * 0.063,
                        width: width * 0.35,
                        decoration: BoxDecoration(
                          gradient: fetchServicesController.allServices[index].appointmentAvailable ? AppColors.textGradient : AppColors.textGradientGray,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(AppImages.appointments3Icon),
                            SizedBox(width: width * 0.02),
                            Text(
                              "Book Appointment",
                              style: GoogleFonts.montserrat(
                                fontSize: 10,
                                color: AppColors.whiteColor,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

