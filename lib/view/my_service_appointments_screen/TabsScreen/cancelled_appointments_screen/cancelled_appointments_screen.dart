import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../data/response/status.dart';
import '../../../../res/color/color.dart';
import '../../../../res/image/image.dart';
import '../../../../view_model/controllers/my_service_appointments_controller/my_service_appointments_controller.dart';


class CancelledServicesAppointmentsScreen extends StatefulWidget {
  const CancelledServicesAppointmentsScreen({super.key});

  @override
  State<CancelledServicesAppointmentsScreen> createState() => _CancelledServicesAppointmentsScreenState();
}

class _CancelledServicesAppointmentsScreenState extends State<CancelledServicesAppointmentsScreen> {
  MyAppointmentController myAppointmentController = Get.put(MyAppointmentController());
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height * 1;
    final width = MediaQuery.of(context).size.width * 1;
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackgroundColor,
      body: Obx(() {
        switch (myAppointmentController.rxAppointmentsRequestStatus.value) {
          case Status.LOADING:
            return ListView.builder(
                itemCount: 10,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5),
                    child: Column(
                      children: [
                        Shimmer.fromColors(
                          baseColor: Colors.blueGrey.withOpacity(0.4),
                          highlightColor: Colors.blueGrey.withOpacity(0.06),
                          child: SizedBox(
                            height: height * 0.1,
                            child: Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.only(topRight: Radius.circular(10), bottomRight: Radius.circular(10), bottomLeft: Radius.circular(10)),
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 10,),
                        Shimmer.fromColors(
                          baseColor: Colors.blueGrey.withOpacity(0.4),
                          highlightColor: Colors.blueGrey.withOpacity(0.06),
                          child: SizedBox(
                            height: height * 0.1,
                            child: Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.only(topLeft: Radius.circular(10), topRight: Radius.circular(10), bottomLeft: Radius.circular(10)),
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                });
          case Status.ERROR:
            return Text(myAppointmentController.errorAppointments.value.toString());
          case Status.COMPLETE:
            final data = myAppointmentController.cancelAppointment;
            if(data.isEmpty){
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(AppImages.emptyAppointmentsImg, height: height * 0.25,),
                    SizedBox(height: height * 0.05),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Text(
                        'No Appointments yet',
                        style: GoogleFonts.montserrat(
                          fontSize: 18,
                          color: AppColors.primaryTextTextColor,
                          fontWeight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              );
            } else{
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10),
                child: ListView.builder(
                  itemCount: data.length,
                  shrinkWrap: true,
                  physics: BouncingScrollPhysics(),
                  itemBuilder: (context, index) {
                    final appointments = data[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 15.0),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(horizontal: 3),
                        leading: Container(
                          width: width * 0.25,
                          height: height * 0.15,
                          decoration: BoxDecoration(
                            color: AppColors.grayColor,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: ClipRRect(
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(10),
                              topRight: Radius.circular(10),
                            ),
                            child: Image.asset(
                              AppImages.servicesImg,
                              fit: BoxFit.cover,
                              width: width,
                              height: height * 0.25,
                              errorBuilder: (context, error, stackTrace) =>
                              const Icon(Icons.error),
                            ),
                          ),
                        ),
                        title: RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: "Appointment with ",
                                style: GoogleFonts.montserrat(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.secondaryTextColor,
                                ),
                              ),
                              TextSpan(
                                text: appointments.username,
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.secondaryTextColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                        subtitle: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Icon(Icons.calendar_month, size: 15, color: Color(0xff7A7A7A)),
                                    SizedBox(width: width * 0.005),
                                    Text(
                                      appointments.date,
                                      style: GoogleFonts.montserrat(
                                        fontSize: 12,
                                        color: Color(0xffA6A6A6),
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Icon(Icons.watch_later_outlined, size: 15, color: Color(0xff7A7A7A)),
                                    SizedBox(width: width * 0.005),
                                    Text(
                                      appointments.time,
                                      style: GoogleFonts.montserrat(
                                        fontSize: 12,
                                        color: Color(0xffA6A6A6),
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              );
            }
        }
      }),
    );
  }
}

