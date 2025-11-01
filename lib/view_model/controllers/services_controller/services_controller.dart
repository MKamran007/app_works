import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../res/color/color.dart';
import '../../../utils/routes/route_name.dart';
import '../../../utils/utils.dart';


class ServicesController extends GetxController {

  DatabaseReference ref = FirebaseDatabase.instance.ref("kami_services");

  List<String> get makeupCategoryDropdown => ['Facial','Glow','Hair','Makeup','Massage','Scrub','Nails','Threading','Waxing'];

  RxBool loading = false.obs;
  RxBool appointmentAvailable = false.obs;

  ///***************************Add profile text data*****************///

  TextEditingController nameController = TextEditingController();
  TextEditingController desController = TextEditingController();
  TextEditingController addressController = TextEditingController();

  final nameFocusNode = FocusNode();
  final desFocusNode = FocusNode();
  final addressFocusNode = FocusNode();

  ///***************************Add primary service data*****************///

  RxBool isPrimaryExpanded = false.obs;
  void togglePrimary() => isPrimaryExpanded.toggle();
  RxString selectedPrimaryCategoryValue = ''.obs;

  TextEditingController primaryDesController = TextEditingController();
  TextEditingController priceController = TextEditingController();
  TextEditingController discountController = TextEditingController();

  final primaryDesFocusNode = FocusNode();
  final priceFocusNode = FocusNode();
  final discountFocusNode = FocusNode();

  ///***************************Add sub-services data*****************///

  // List to store all sub-services
  RxList<SubService> primarySubServices = <SubService>[].obs;

  // Add a new sub-service
  void addPrimarySubService() {
    SubService newSubService = SubService(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      index: primarySubServices.length + 1,
    );
    primarySubServices.add(newSubService);
  }

  // Remove a sub-service by index
  void removePrimarySubService(int index) {
    if (index >= 0 && index < primarySubServices.length) {
      primarySubServices.removeAt(index);

      // Update indexes for remaining sub-services
      for (int i = 0; i < primarySubServices.length; i++) {
        primarySubServices[i].index = i + 1;
      }
    }
  }

  // Check if all required fields are filled for primary service
  bool isPrimaryServiceComplete() {
    return selectedPrimaryCategoryValue.value.isNotEmpty &&
        priceController.text.isNotEmpty &&
        primaryDesController.text.isNotEmpty &&
        discountController.text.isNotEmpty;
  }

  // Check if all sub-services are complete
  bool arePrimarySubServicesComplete() {
    if (primarySubServices.isEmpty) return true;

    for (var subService in primarySubServices) {
      if (subService.category.isEmpty ||
          subService.priceController.text.isEmpty ||
          subService.discountController.text.isEmpty) {
        return false;
      }
    }
    return true;
  }

  ///***************************Add secondary service data*****************///

  RxBool isSecondaryExpanded = false.obs;
  void toggleSecondary() => isSecondaryExpanded.toggle();

  RxString selectedSecondaryCategoryValue = ''.obs;
  TextEditingController secondaryDesController = TextEditingController();
  TextEditingController secondaryPriceController = TextEditingController();
  TextEditingController secondaryDiscountController = TextEditingController();

  final secondaryPriceFocusNode = FocusNode();
  final secondaryDesFocusNode = FocusNode();
  final secondaryDiscountFocusNode = FocusNode();

  // List to store all sub-services for secondary service
  RxList<SubService> secondarySubServices = <SubService>[].obs;

  // Add a new sub-service for secondary service
  void addSecondarySubService() {
    SubService newSubService = SubService(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      index: secondarySubServices.length + 1,
    );
    secondarySubServices.add(newSubService);
  }

  // Remove a sub-service by index for secondary service
  void removeSecondarySubService(int index) {
    if (index >= 0 && index < secondarySubServices.length) {
      secondarySubServices.removeAt(index);

      // Update indexes for remaining sub-services
      for (int i = 0; i < secondarySubServices.length; i++) {
        secondarySubServices[i].index = i + 1;
      }
    }
  }

  // Check if all required fields are filled for secondary service
  bool isSecondaryServiceComplete() {
    return selectedSecondaryCategoryValue.value.isNotEmpty &&
        secondaryPriceController.text.isNotEmpty &&
        secondaryDesController.text.isNotEmpty &&
        secondaryDiscountController.text.isNotEmpty;
  }

  // Check if all sub-services are complete for secondary service
  bool areSecondarySubServicesComplete() {
    if (secondarySubServices.isEmpty) return true;

    for (var subService in secondarySubServices) {
      if (subService.category.isEmpty ||
          subService.priceController.text.isEmpty ||
          subService.discountController.text.isEmpty) {
        return false;
      }
    }
    return true;
  }

  // Submit service data to Firebase
  Future<void> userServices() async {
    loading.value = true;
    try {
      String id = FirebaseAuth.instance.currentUser!.uid.toString();

      // Prepare primary sub-services data
      List<Map<String, dynamic>> primarySubServicesData = primarySubServices.map((subService) {
        return {
          'id': subService.id,
          'category': subService.category,
          'price': subService.priceController.text,
          'discount': subService.discountController.text,
        };
      }).toList();

      // Prepare secondary sub-services data
      List<Map<String, dynamic>> secondarySubServicesData = secondarySubServices.map((subService) {
        return {
          'id': subService.id,
          'category': subService.category,
          'price': subService.priceController.text,
          'discount': subService.discountController.text,
        };
      }).toList();

      // Prepare primary and secondary service data
      Map<String, dynamic> primaryServiceData = {
        'category': selectedPrimaryCategoryValue.value,
        'price': priceController.text,
        'description': primaryDesController.text,
        'discount': discountController.text,
        'subServices': primarySubServicesData,
      };

      Map<String, dynamic> secondaryServiceData = {
        'category': selectedSecondaryCategoryValue.value,
        'description': secondaryDesController.text,
        'price': secondaryPriceController.text,
        'discount': secondaryDiscountController.text,
        'subServices': secondarySubServicesData,
      };

      // Prepare data for Firebase
      Map<String, dynamic> servicesData = {
        "id": id,
        'name': nameController.text,
        'description': desController.text,
        'address': addressController.text,
        'appointmentAvailable': appointmentAvailable.value,
        'rating': 0.0,
        'total_review': "0",
        'appointment_booked': "0",
        'primaryService': primaryServiceData,
        'secondaryService': secondaryServiceData,
      };

      await ref.child('services').child(id).set(servicesData);

      clearFields();
      Utils.toastMessage("Services added successfully", AppColors.primaryColor);
      Get.toNamed(RouteName.servicesScreen);
    } catch (error) {
      debugPrint("Error during add services: ${error.toString()}");
      Utils.toastMessage(error.toString(), AppColors.redColor);
    } finally {
      loading.value = false;
    }
  }

  /// Clear all fields after successful submission
  void clearFields() {
    nameController.clear();
    desController.clear();
    addressController.clear();
    selectedPrimaryCategoryValue.value = '';
    priceController.clear();
    discountController.clear();
    primarySubServices.clear();
    primaryDesController.clear();

    selectedSecondaryCategoryValue.value = '';
    secondaryPriceController.clear();
    secondaryDesController.clear();
    secondaryDiscountController.clear();
    secondarySubServices.clear();
  }

  @override
  void onClose() {
    /// Dispose controllers and focus nodes
    nameController.dispose();
    desController.dispose();
    addressController.dispose();
    priceController.dispose();
    discountController.dispose();
    secondaryPriceController.dispose();
    secondaryDesController.dispose();
    secondaryDiscountController.dispose();
    primaryDesController.dispose();

    nameFocusNode.dispose();
    desFocusNode.dispose();
    primaryDesFocusNode.dispose();
    addressFocusNode.dispose();
    priceFocusNode.dispose();
    discountFocusNode.dispose();
    secondaryPriceFocusNode.dispose();
    secondaryDiscountFocusNode.dispose();
    secondaryDesFocusNode.dispose();

    /// Dispose sub-service controllers
    for (var subService in primarySubServices) {
      subService.priceController.dispose();
      subService.discountController.dispose();
    }

    for (var subService in secondarySubServices) {
      subService.priceController.dispose();
      subService.discountController.dispose();
    }

    super.onClose();
  }
}



/// Class to represent a sub-service
class SubService {
  final String id;
  int index;
  String category = '';
  final TextEditingController priceController = TextEditingController();
  final TextEditingController discountController = TextEditingController();
  final Rx<File?> imagePath = Rx<File?>(null);

  SubService({
    required this.id,
    required this.index,
  });
}