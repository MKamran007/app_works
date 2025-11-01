import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:firebase_database/firebase_database.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../data/response/status.dart';
import '../../../model/appointment_model/appointment_model.dart';
import '../../../res/color/color.dart';
import '../../../utils/routes/route_name.dart';
import '../../../utils/utils.dart';
import '../profile_controller/profile_controller.dart';

class AppointmentController extends GetxController {

  ProfileController profileController = Get.put(ProfileController());


  final Rx<DateTime> focusedDay = DateTime.now().obs;
  final Rx<DateTime> selectedDay = DateTime.now().obs;
  final RxString selectedTime = "1:00 pm".obs;

  final RxString formattedDate = "".obs;
  final RxInt selectedDayOfMonth = 0.obs;
  final RxString selectedMonth = "".obs;
  final RxInt selectedYear = 0.obs;


  final RxList<String> availableTimes = ["9:00 am", "11:00 am", "1:00 pm", "3:00 pm"].obs;


  final DatabaseReference _databaseRef = FirebaseDatabase.instance.ref("kami_services");
  RxBool loading = false.obs;


  @override
  void onInit() {
    super.onInit();
    updateDateInfo(DateTime.now());
  }


  void updateSelectedDay(DateTime day) {
    selectedDay.value = day;
    focusedDay.value = day;
    updateDateInfo(day);
  }


  void updateSelectedTime(String time) {
    selectedTime.value = time;
  }


  void updateDateInfo(DateTime date) {
    selectedDayOfMonth.value = date.day;
    selectedMonth.value = _getMonthName(date.month);
    selectedYear.value = date.year;
    formattedDate.value = DateFormat('EEE, d MMM').format(date);
  }

  /// Helper method to get month name
  String _getMonthName(int month) {
    const monthNames = [
      "January", "February", "March", "April", "May", "June",
      "July", "August", "September", "October", "November", "December"
    ];
    return monthNames[month - 1];
  }


  DateTime getAppointmentDateTime() {
    final time = selectedTime.value;
    return DateTime(
      selectedDay.value.year,
      selectedDay.value.month,
      selectedDay.value.day,
      time.contains('pm') ?
      (int.parse(time.split(':')[0]) == 12 ? 12 : int.parse(time.split(':')[0]) + 12) :
      (int.parse(time.split(':')[0]) == 12 ? 0 : int.parse(time.split(':')[0])),
      0, // minutes
    );
  }

  Future<void> bookedAppointment(String serviceId, String image) async {
    loading.value = true;
    try {
      String id = DateTime.now().millisecondsSinceEpoch.toString();
      String userId = FirebaseAuth.instance.currentUser?.uid ?? '';
      /// Prepare appointment data
      final appointmentData = {
        'appointmentId': id,
        'name': profileController.userProfile.value!.name,
        "service_id": serviceId,
        'image': image,
        'date': formattedDate.value,
        'time': selectedTime.value,
        'status': "pending",
        'userId': userId,
      };
      debugPrint("appointmentData: ${appointmentData}");

      await _databaseRef.child('appointments').child(serviceId).child(id).set(appointmentData);

      loading.value = false;
      Get.toNamed(RouteName.bottomBarView);
      Utils.toastMessage("Appointments booked successfully", AppColors.primaryColor);
      await _incrementAppointmentBookedCount(serviceId);
    } catch (error) {
      loading.value = false;
      debugPrint("Error during deleting review: ${error.toString()}");
      Utils.toastMessage(error.toString(), AppColors.redColor);
    }
  }

  final upcomingAppointment = <AppointmentModel>[].obs;
  final pendingAppointment = <AppointmentModel>[].obs;
  final pastAppointment = <AppointmentModel>[].obs;
  final cancelAppointment = <AppointmentModel>[].obs;


  void loadAppointmentData() {
    final appointments = userAppointments;
    upcomingAppointment.value = appointments.where((appointment) => appointment.status == 'upcoming').toList();
    pendingAppointment.value = appointments.where((appointment) => appointment.status == 'pending').toList();
    pastAppointment.value = appointments.where((appointment) => appointment.status == 'completed').toList();
    cancelAppointment.value = appointments.where((appointment) => appointment.status == 'cancel').toList();
  }

  /// Add these to your controller
  RxString errorAppointments = ''.obs;
  final rxAppointmentsRequestStatus = Status.LOADING.obs;
  final RxList<AppointmentModel> userAppointments = <AppointmentModel>[].obs;

  void setAppointmentsRxRequestStatus(Status _value) => rxAppointmentsRequestStatus.value = _value;
  void setUserAppointments(List<AppointmentModel> _value) => userAppointments.value = _value;
  void setAppointmentsError(String _value) => errorAppointments.value = _value;


  Future<void> fetchUserAppointments() async {
    try {

      final userId = FirebaseAuth.instance.currentUser?.uid;
      if (userId == null) {
        setAppointmentsError("User not logged in");
        setAppointmentsRxRequestStatus(Status.ERROR);
        return;
      }
      DataSnapshot snapshot = await _databaseRef.child('appointments').get();

      if (snapshot.exists) {
        final Map<dynamic, dynamic> servicesMap = snapshot.value as Map<dynamic, dynamic>;
        final List<AppointmentModel> appointments = [];

        servicesMap.forEach((serviceId, serviceAppointments) {
          if (serviceAppointments is Map) {
            serviceAppointments.forEach((appointmentId, appointmentData) {
              final data = Map<String, dynamic>.from(appointmentData);
              if (data['userId'] == userId) {
                appointments.add(AppointmentModel.fromMap(data));
              }
            });
          }
        });

        setUserAppointments(appointments);
        loadAppointmentData();
        setAppointmentsRxRequestStatus(Status.COMPLETE);
      } else {
        setUserAppointments([]);
        setAppointmentsRxRequestStatus(Status.COMPLETE);
      }

    } catch (error) {
      setAppointmentsError(error.toString());
      setAppointmentsRxRequestStatus(Status.ERROR);
      debugPrint("Error fetching appointments: ${error.toString()}");
    }
  }


  Future<void> updateAppointmentStatus({
    required String serviceId,
    required String appointmentId,
    required String newStatus,
  }) async {
    try {
      loading.value = true;

      await _databaseRef.child('appointments').child(serviceId).child(appointmentId).update({
        'status': newStatus,
      });

      loading.value = false;
      Utils.toastMessage("Status updated successfully", AppColors.primaryColor);

      // Optional: Refresh appointments list after update
      await fetchUserAppointments();

    } catch (error) {
      loading.value = false;
      debugPrint("Error updating appointment status: ${error.toString()}");
      Utils.toastMessage("Failed to update status", AppColors.redColor);
    }
  }


  Future<void> deleteAppointment({
    required String serviceId,
    required String appointmentId,
  }) async {
    try {
      loading.value = true;
      // Delete the appointment from Firebase
      await _databaseRef.child('appointments').child(serviceId).child(appointmentId).remove();



      loading.value = false;
      Utils.toastMessage("Appointment deleted successfully", AppColors.primaryColor);

      // Refresh the appointments list after deletion
      await fetchUserAppointments();

      // Decrement appointment count
      await _decrementAppointmentBookedCount(serviceId);
    } catch (error) {
      loading.value = false;
      debugPrint("Error deleting appointment: ${error.toString()}");
      Utils.toastMessage("Failed to delete appointment", AppColors.redColor);
    }
  }



  Future<void> _incrementAppointmentBookedCount(String serviceId) async {
    try {
      // Get current count
      DataSnapshot snapshot = await _databaseRef.child('services').child(serviceId).child('appointment_booked').get();

      int currentCount = 0;
      if (snapshot.exists && snapshot.value != null) {
        currentCount = int.parse(snapshot.value.toString());
      }
      int newCount = currentCount + 1;

      // Update count in Firebase
      await _databaseRef.child('services').child(serviceId).update({
        'appointment_booked': newCount.toString(),
      });

      debugPrint("Appointment count incremented to $newCount");
    } catch (error) {
      debugPrint("Error incrementing appointment count: ${error.toString()}");
    }
  }

  Future<void> _decrementAppointmentBookedCount(String serviceId) async {
    try {
      DataSnapshot snapshot = await _databaseRef.child('services').child(serviceId).child('appointment_booked').get();

      int currentCount = 0;
      if (snapshot.exists && snapshot.value != null) {
        currentCount = int.parse(snapshot.value.toString());
        if (currentCount > 0) {
          int newCount = currentCount - 1;
          await _databaseRef.child('services').child(serviceId).update({
            'appointment_booked': newCount.toString(),
          });
          debugPrint("Appointment count decremented to $newCount");
        }
      }
    } catch (error) {
      debugPrint("Error decrementing appointment count: ${error.toString()}");
    }
  }
}