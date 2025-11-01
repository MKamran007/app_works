import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:table_calendar/table_calendar.dart';
import '../../../res/color/color.dart';
import '../../res/components/round_button/round_button.dart';
import '../../res/image/image.dart';
import '../../view_model/controllers/appointments_controller/appointments_controller.dart';

class AppointmentBookingScreen extends StatelessWidget {
  final String serviceId;
  final String image;
  AppointmentBookingScreen({super.key, required this.serviceId, required this.image});

  // Initialize the controller
  final AppointmentController controller = Get.put(AppointmentController());

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
          "Appointment Booking",
          style: GoogleFonts.montserrat(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        elevation: 0,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      spreadRadius: 1,
                      blurRadius: 5,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: _buildCalendar(),
              ),
              SizedBox(height: height * 0.02),

              // Display selected date information
              Obx(() => Text(
                'Selected Date: ${controller.formattedDate.value}',
                style: GoogleFonts.montserrat(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              )),
              SizedBox(height: height * 0.02),

              Text(
                'Available Time',
                style: GoogleFonts.montserrat(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              SizedBox(height: height * 0.01),
              Obx(() => Wrap(
                spacing: 10,
                runSpacing: 10,
                children: controller.availableTimes.map((time) => _buildTimeSlot(time)).toList(),
              )),
              SizedBox(height: height * 0.07),
              /// Confirm button
              RoundButton(
                  title: "Confirm",
                  loading: false,
                  onPress: () {
                    _serviceBookedConformDialog(context, serviceId, image);
                  }
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCalendar() {
    return Obx(() => TableCalendar(
      firstDay: DateTime.now(),
      lastDay: DateTime.utc(2026, 12, 31),
      focusedDay: controller.focusedDay.value,
      calendarFormat: CalendarFormat.month,
      availableCalendarFormats: const {CalendarFormat.month: 'Month'},
      headerStyle: HeaderStyle(
        titleCentered: true,
        formatButtonVisible: false,
        leftChevronIcon: Icon(Icons.chevron_left, color: Colors.grey[700]),
        rightChevronIcon: Icon(Icons.chevron_right, color: Colors.grey[700]),
        titleTextStyle: GoogleFonts.montserrat(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: AppColors.primaryTextTextColor,
        ),
      ),
      calendarStyle: CalendarStyle(
        selectedDecoration: BoxDecoration(
          gradient: AppColors.textGradient,
          shape: BoxShape.circle,
        ),
        todayDecoration: BoxDecoration(
          color: Colors.purple.withOpacity(0.2),
          shape: BoxShape.circle,
        ),
        todayTextStyle: GoogleFonts.montserrat(
          color: Colors.black,
          fontWeight: FontWeight.bold,
        ),
      ),
      daysOfWeekStyle: DaysOfWeekStyle(
        weekdayStyle: TextStyle(
          color: Colors.grey[500],
          fontWeight: FontWeight.w500,
          fontSize: 12,
        ),
        weekendStyle: TextStyle(
          color: Colors.grey[500],
          fontWeight: FontWeight.w500,
          fontSize: 12,
        ),
      ),
      selectedDayPredicate: (day) => isSameDay(controller.selectedDay.value, day),
      enabledDayPredicate: (day) {
        return day.isAtSameMomentAs(DateTime.now()) || day.isAfter(DateTime.now());
      },
      onDaySelected: (selectedDay, focusedDay) {
        controller.updateSelectedDay(selectedDay);
      },
      onPageChanged: (focusedDay) {
        controller.focusedDay.value = focusedDay;
      },
    ));
  }

  Widget _buildTimeSlot(String time) {
    return Obx(() {
      bool isSelected = time == controller.selectedTime.value;
      return GestureDetector(
        onTap: () {
          controller.updateSelectedTime(time);
        },
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6),
              decoration: BoxDecoration(
                gradient: isSelected ? AppColors.textGradient : AppColors.textGradientTrans,
                borderRadius: BorderRadius.circular(7),
                border: Border.all(color: Color(0xffCACACA)),
              ),
              child: Text(
                time,
                style: GoogleFonts.montserrat(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: isSelected ? Colors.white : Colors.black87,
                ),
              ),
            ),
          ],
        ),
      );
    });
  }

  void _serviceBookedConformDialog(BuildContext context, String serviceId, String image) {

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
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                  child: Align(
                    alignment: Alignment.topRight,
                    child: Icon(Icons.cancel, color: Color(0xff808080), size: 27,),
                  ),
                ),
                Image.asset(AppImages.doneIcon, height: height * 0.12,),
                SizedBox(height: height * 0.01),
                // Display the booking information using GetX
                // Obx(() => Text(
                //   "Booking ID - ${DateTime.now().millisecondsSinceEpoch.toString().substring(0, 8)}",
                //   textAlign: TextAlign.center,
                //   style: GoogleFonts.urbanist(
                //     fontSize: 14,
                //     color: AppColors.primaryColor,
                //     fontWeight: FontWeight.w600,
                //   ),
                // )),
                SizedBox(height: height * 0.01),
                Text("Appointment Pending",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.montserrat(
                    fontSize: 20,
                    color: AppColors.primaryTextTextColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: height * 0.01),
                // Show selected date and time in confirmation
                Obx(() => Text(
                  "Your appointment for ${controller.formattedDate.value} at ${controller.selectedTime.value} is waiting for confirmation",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.montserrat(
                    fontSize: 13,
                    color: AppColors.primaryTextTextColor,
                    fontWeight: FontWeight.w400,
                  ),
                )),
                SizedBox(height: height * 0.023),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () {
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
                        controller.bookedAppointment(serviceId, image);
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

