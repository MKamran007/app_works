import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../data/response/status.dart';
import '../../../model/service_model/service_model.dart';
import '../../../res/color/color.dart';
import '../../../utils/routes/route_name.dart';
import '../../../utils/utils.dart';

class FetchServicesController extends GetxController {

  final DatabaseReference _ref = FirebaseDatabase.instance.ref("kami_services");


  final TextEditingController searchController = TextEditingController();
  final searchFocusNode = FocusNode();


  TextEditingController desController = TextEditingController();
  final desFocusNode = FocusNode();


  RxBool activeAppointmentAvailable = true.obs;
  var userRating = 0.0.obs;

  void updateRating(double rating) {
    userRating.value = rating;
  }

  RxBool isUserService = false.obs;


  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    fetchAllServices();
  }

  ///********************************Fetch All User Services******************************///

  RxList<ServiceModel> filteredServices = <ServiceModel>[].obs;

  RxString error = ''.obs;
  final rxRequestStatus = Status.LOADING.obs;
  final RxList<ServiceModel> allServices = <ServiceModel>[].obs;

  void setRxRequestStatus(Status _value) => rxRequestStatus.value = _value;
  void setAllServices(List<ServiceModel> _value) => allServices.value = _value;
  void setError(String _value) => error.value = _value;

  Future<void> fetchAllServices() async {
    filteredServices.clear();
    try {

      DataSnapshot snapshot = await _ref.child('services').get();
      if (snapshot.exists) {
        final Map<dynamic, dynamic> data = snapshot.value as Map<dynamic, dynamic>;
        List<ServiceModel> services = [];
        data.forEach((key, value) {
          final Map<String, dynamic> serviceData = (value as Map<dynamic, dynamic>).map((k, v) {
            return MapEntry(k.toString(), v);
          });

          if (serviceData['primaryService'] != null) {
            serviceData['primaryService'] = _convertNestedMap(serviceData['primaryService']);
          }
          if (serviceData['secondaryService'] != null) {
            serviceData['secondaryService'] = _convertNestedMap(serviceData['secondaryService']);
          }
          if (serviceData['reviews'] != null) {
            serviceData['reviews'] = _convertNestedMap(serviceData['reviews']);
          }
          services.add(ServiceModel.fromMap(serviceData));
        });
        setAllServices(services);
        setRxRequestStatus(Status.COMPLETE);

        filteredServices.addAll(services);
      } else {
        setError("No services found");
        setRxRequestStatus(Status.ERROR);
        debugPrint("No services found.");
      }
    } catch (error) {
      debugPrint("eroorr  $error");
      setError(error.toString());
      setRxRequestStatus(Status.ERROR);
    }
  }

  //
  // Future<void> fetchAllServices() async {
  //   try {
  //
  //     DataSnapshot snapshot = await _ref.get();
  //     if (snapshot.exists) {
  //       final Map<dynamic, dynamic> data = snapshot.value as Map<dynamic, dynamic>;
  //
  //       final List<ServiceModel> services = data.values.map((value) {
  //         final Map<String, dynamic> serviceData = _convertNestedMap(value as Map<dynamic, dynamic>);
  //         return ServiceModel.fromMap(serviceData);
  //       }).toList();
  //
  //       debugPrint("Parsed services list: $services");
  //
  //       setAllServices(services);
  //       setRxRequestStatus(Status.COMPLETE);
  //     } else {
  //       setError("No services found");
  //       setRxRequestStatus(Status.ERROR);
  //     }
  //   } catch (error) {
  //     debugPrint("Error fetching services: $error");
  //     setError(error.toString());
  //     setRxRequestStatus(Status.ERROR);
  //   }
  // }




  ///********************************Fetch User Service******************************///

  RxString errorUserService = ''.obs;
  final rxUserServiceRequestStatus = Status.LOADING.obs;
  final Rx<ServiceModel?> userService = Rx<ServiceModel?>(null);

  void setUserServiceRxRequestStatus(Status _value) => rxUserServiceRequestStatus.value = _value;
  void setUserService(ServiceModel? _value) => userService.value = _value;
  void setUserServiceError(String _value) => errorUserService.value = _value;


  Future<void> fetchUserService() async {
    try {

      String userId = FirebaseAuth.instance.currentUser!.uid;
      DataSnapshot snapshot = await _ref.child('services').child(userId).get();

      if (snapshot.exists) {
        final Map<dynamic, dynamic> data = snapshot.value as Map<dynamic, dynamic>;
        final Map<String, dynamic> serviceData = data.map((key, value) {
          return MapEntry(key.toString(), value);
        });

        if (serviceData['primaryService'] != null) {
          serviceData['primaryService'] = _convertNestedMap(serviceData['primaryService']);
        }
        if (serviceData['secondaryService'] != null) {
          serviceData['secondaryService'] = _convertNestedMap(serviceData['secondaryService']);
        }
        if (serviceData['reviews'] != null) {
          serviceData['reviews'] = _convertNestedMap(serviceData['reviews']);
        }
        // Check if service data is not empty
        bool hasServices = serviceData.isNotEmpty &&
            (serviceData['primaryService'] != null ||
                serviceData['secondaryService'] != null);

        isUserService.value = hasServices;

        final ServiceModel service = ServiceModel.fromMap(serviceData);

        setUserService(service);
        setUserServiceRxRequestStatus(Status.COMPLETE);
      } else {
        isUserService.value = false;
        setUserServiceError("No service found for the user");
        setUserServiceRxRequestStatus(Status.ERROR);
        debugPrint("No service found for the user.");
      }
    } catch (error) {
      setUserServiceError(error.toString());
      setUserServiceRxRequestStatus(Status.ERROR);
    }
  }

/// Helper function to convert nested maps
  Map<String, dynamic> _convertNestedMap(Map<dynamic, dynamic> data) {
    return data.map((key, value) {
      if (value is Map<dynamic, dynamic>) {
        return MapEntry(key.toString(), _convertNestedMap(value));
      } else if (value is List<dynamic>) {
        return MapEntry(key.toString(), value.map((item) {
          if (item is Map<dynamic, dynamic>) {
            return _convertNestedMap(item);
          }
          return item;
        }).toList());
      }
      return MapEntry(key.toString(), value);
    });
  }



///************************************Update UpdateAppointmentAvailability status**********************************///

  Future<void> updateAppointmentAvailability(bool isAvailable) async {
    try {
      String userId = FirebaseAuth.instance.currentUser?.uid ?? '';
      await _ref.child('services').child(userId).update({
        'appointmentAvailable': isAvailable,
      });

      activeAppointmentAvailable.value = isAvailable;

      if (userService.value != null) {
        userService.value!.appointmentAvailable = isAvailable;
        userService.refresh();
      }
      Utils.toastMessage("Appointment availability updated successfully", AppColors.primaryColor);
    } catch (error) {
      debugPrint("Error updating appointment availability: ${error.toString()}");
      Utils.toastMessage(error.toString(), AppColors.redColor);
    }
  }

  ///************************************delete User Service**********************************///


  Future<void> deleteUserService(String serviceId) async {

    try {

      DataSnapshot snapshot = await _ref.child(serviceId).get();
      if (snapshot.exists) {
        await _ref.child('services').child(serviceId).remove();
        Utils.toastMessage("Service deleted successfully", AppColors.primaryColor);
        Get.toNamed(RouteName.bottomBarView);
      }

    } catch (error) {

      debugPrint("Error deleting service: ${error.toString()}");
      Utils.toastMessage("Failed to delete service", AppColors.redColor);

    }
  }

  ///************************************add Review Service**********************************///

  Future<void> addReviewToService(String serviceId, String username) async {
    try {
      var time = DateTime.now().toIso8601String();
      String reviewId = _ref.child('services/$serviceId/reviews').push().key!;
      Map<String, dynamic> reviewData = {
        'reviewId': reviewId,
        'username': username,
        'description': desController.text,
        'rating': userRating.value,
        'timestamp': time,
      };

      await _ref.child('services/$serviceId/reviews/$reviewId').set(reviewData);
      desController.clear();
      fetchUserService();
      Utils.toastMessage("Review added successfully", AppColors.primaryColor);
    } catch (error) {
      debugPrint("Error during adding review: ${error.toString()}");
      Utils.toastMessage(error.toString(), AppColors.redColor);
    }
  }

  ///************************************remove Review Service**********************************///

  Future<void> deleteReviewFromService(String serviceId, String reviewId) async {
    try {
      await _ref.child('services/$serviceId/reviews/$reviewId').remove();
      fetchUserService();
      Utils.toastMessage("Review deleted successfully", AppColors.primaryColor);
    } catch (error) {
      debugPrint("Error during deleting review: ${error.toString()}");
      Utils.toastMessage(error.toString(), AppColors.redColor);
    }
  }


  // Add this in your controller class
  double calculateAverageRating(List<ReviewModel> reviews) {
    if (reviews.isEmpty) return 0.0;

    double totalRating = 0;
    for (var review in reviews) {
      totalRating += review.rating;
    }

    return totalRating / reviews.length;
  }



  /// Separate list for category filtering (won't affect home page)
  RxList<ServiceModel> categoryFilteredServices = <ServiceModel>[].obs;

  /// Filter services by category (uses separate list)
  void filterServicesByCategory(String categoryName) {
    final filtered = allServices.where((service) {
      final categoryMatch = service.primaryService.category
          .toLowerCase()
          .contains(categoryName.toLowerCase());
      return categoryMatch;
    }).toList();

    categoryFilteredServices.assignAll(filtered);
  }

  /// Clear category filters
  void clearCategoryFilters() {
    categoryFilteredServices.clear();
  }

}