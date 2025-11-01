import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:app_works/res/image/image.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../data/response/status.dart';
import '../../../../res/color/color.dart';
import '../../../../view_model/controllers/my_service_appointments_controller/my_service_appointments_controller.dart';
import '../../../chat_screen/chat_screen.dart';


class UpcomingServicesAppointmentsScreen extends StatefulWidget {
  const UpcomingServicesAppointmentsScreen({super.key});

  @override
  State<UpcomingServicesAppointmentsScreen> createState() => _UpcomingServicesAppointmentsScreenState();
}

class _UpcomingServicesAppointmentsScreenState extends State<UpcomingServicesAppointmentsScreen> {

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
            final data = myAppointmentController.upcomingAppointment;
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
            }else{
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
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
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
                                      color: AppColors.primaryTextTextColor,
                                    ),
                                  ),
                                  TextSpan(
                                    text: appointments.username,
                                    style: GoogleFonts.poppins(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.primaryColor,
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
                                        Icon(Icons.calendar_month, size: 15,),
                                        SizedBox(width: width * 0.005),
                                        Text(
                                          appointments.date,
                                          style: GoogleFonts.montserrat(
                                            fontSize: 12,
                                            color: AppColors.primaryTextTextColor,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        Icon(Icons.watch_later_outlined, size: 15,),
                                        SizedBox(width: width * 0.005),
                                        Text(
                                          appointments.time,
                                          style: GoogleFonts.montserrat(
                                            fontSize: 12,
                                            color: AppColors.primaryTextTextColor,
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
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => ChatScreen(
                                        currentUserId: FirebaseAuth.instance.currentUser!.uid,
                                        otherUserId: appointments.userId,
                                        otherUserName: appointments.username,
                                        otherUserProfileImage: appointments.image,
                                      ),
                                    ),
                                  );
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                                  decoration: BoxDecoration(
                                    gradient: AppColors.textGradient,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    "Send a message",
                                    style: GoogleFonts.montserrat(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: width * 0.03),
                              GestureDetector(
                                onTap: ()=> _serviceDeleteConformDialog(context, appointments.appointmentId),
                                child: CircleAvatar(
                                  radius: 15,
                                  backgroundColor: Color(0xffFFACAC),
                                  child: Image.asset(AppImages.deleteIcon),
                                ),
                              ),
                            ],
                          ),
                        ],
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

  void _serviceDeleteConformDialog(BuildContext context, String appointmentId) {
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
                Image.asset(AppImages.conformDelIcon, height: height * 0.12,),
                SizedBox(height: height * 0.01),
                Text("Delete?",
                  style: GoogleFonts.montserrat(
                    fontSize: 20,
                    color: AppColors.primaryTextTextColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: height * 0.01),
                Text("Do you want delete this Appointment.",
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
                      onTap: () {
                        Navigator.of(context).pop();
                        myAppointmentController.deleteAppointment(serviceId: FirebaseAuth.instance.currentUser!.uid, appointmentId: appointmentId);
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
                            "Confirm",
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

