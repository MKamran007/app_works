import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:app_works/res/image/image.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../res/color/color.dart';
import '../../view_model/controllers/my_service_appointments_controller/my_service_appointments_controller.dart';
import 'TabsScreen/cancelled_appointments_screen/cancelled_appointments_screen.dart';
import 'TabsScreen/past_appointments_screen/past_appointments_screen.dart';
import 'TabsScreen/pending_appointments_screen/pending_appointments_screen.dart';
import 'TabsScreen/upcoming_appointments_screen/upcoming_appointments_screen.dart';

class MyServicesAppointmentsScreen extends StatefulWidget {
  const MyServicesAppointmentsScreen({super.key});

  @override
  State<MyServicesAppointmentsScreen> createState() => _MyServicesAppointmentsScreenState();
}

class _MyServicesAppointmentsScreenState extends State<MyServicesAppointmentsScreen>  with SingleTickerProviderStateMixin{

  MyAppointmentController myAppointmentController = Get.put(MyAppointmentController());



  late TabController _tabController;
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    myAppointmentController.fetchServicesAppointments();

  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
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
          "My Appointments",
          style: GoogleFonts.inter(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: AppColors.primaryTextTextColor,
          ),
        ),
        elevation: 0,
        // actions: [
        //   Padding(
        //     padding: EdgeInsets.only(right: 8),
        //     child: GestureDetector(
        //       onTap: (){},
        //       child: Image.asset(AppImages.bellNotificationIcon, height: 25,),
        //     ),
        //   )
        // ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 15),
        child: Column(
          children: [
            TabBar(
              dividerColor: Colors.transparent,
              controller: _tabController,
              isScrollable: true,
              indicatorColor: AppColors.primaryColor,
              labelColor: AppColors.primaryTextTextColor,
              unselectedLabelColor: AppColors.secondaryTextColor,
              tabAlignment: TabAlignment.start,
              tabs:  [
                Tab(
                  child: Text(
                    "Upcoming",
                    style: GoogleFonts.montserrat(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Tab(
                  child: Text(
                    "Pending",
                    style: GoogleFonts.montserrat(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Tab(
                  child: Text(
                    "Past",
                      style: GoogleFonts.montserrat(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                  ),
                ),
                Tab(
                  child: Text(
                    "Cancelled",
                    style: GoogleFonts.montserrat(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: height * .02),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: const [
                  UpcomingServicesAppointmentsScreen(),
                  PendingServicesAppointmentsScreen(),
                  PastServicesAppointmentsScreen(),
                  CancelledServicesAppointmentsScreen(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
