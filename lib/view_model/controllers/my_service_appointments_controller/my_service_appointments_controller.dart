import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_database/firebase_database.dart';
import '../../../data/response/status.dart';
import '../../../model/appointment_model/appointment_model.dart';
import '../../../res/color/color.dart';
import '../../../utils/utils.dart';


class MyAppointmentController extends GetxController {
  
  final DatabaseReference _databaseRef = FirebaseDatabase.instance.ref("kami_services");
  RxBool loading = false.obs;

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

  Future<void> fetchServicesAppointments() async {
    try {
      final serviceId = FirebaseAuth.instance.currentUser!.uid;
      DataSnapshot snapshot = await _databaseRef.child('appointments').child(serviceId).get();

      if (snapshot.exists) {
        final Map<dynamic, dynamic> appointmentsMap = snapshot.value as Map<dynamic, dynamic>;
        final List<AppointmentModel> appointments = [];

        appointmentsMap.forEach((appointmentId, appointmentData) {
          if (appointmentData is Map) {
            final data = Map<String, dynamic>.from(appointmentData);
            appointments.add(AppointmentModel.fromMap(data));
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
      await fetchServicesAppointments();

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
      await fetchServicesAppointments();

    } catch (error) {
      loading.value = false;
      debugPrint("Error deleting appointment: ${error.toString()}");
      Utils.toastMessage("Failed to delete appointment", AppColors.redColor);
    }
  }



}