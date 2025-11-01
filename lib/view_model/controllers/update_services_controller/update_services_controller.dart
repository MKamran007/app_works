import 'dart:io';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../res/color/color.dart';
import '../../../utils/routes/route_name.dart';
import '../../../utils/utils.dart';

class EditServicesController extends GetxController {
  // Firebase references
  DatabaseReference ref = FirebaseDatabase.instance.ref("kami_services");
  final FirebaseStorage storage = FirebaseStorage.instance;

  // Service categories dropdown options
  List<String> get makeupCategoryDropdown => ['Facial','Glow','Hair','Makeup','Massage','Scrub','Nails','Threading','Waxing'];

  // Loading and availability states
  RxBool loading = false.obs;
  RxBool appointmentAvailable = false.obs;

  // Service ID to edit
  String serviceId = '';

  ///***************************Profile text data*****************///
  TextEditingController nameController = TextEditingController();
  TextEditingController desController = TextEditingController();
  TextEditingController addressController = TextEditingController();

  final nameFocusNode = FocusNode();
  final desFocusNode = FocusNode();
  final addressFocusNode = FocusNode();

  // Profile image
  Rx<File?> imagePath = Rx<File?>(null);
  RxString existingImageUrl = ''.obs;


  ///***************************Primary service data*****************///
  RxBool isPrimaryExpanded = true.obs;
  void togglePrimary() => isPrimaryExpanded.toggle();
  RxString selectedPrimaryCategoryValue = ''.obs;

  TextEditingController primaryDesController = TextEditingController();
  TextEditingController priceController = TextEditingController();
  TextEditingController discountController = TextEditingController();

  final primaryDesFocusNode = FocusNode();
  final priceFocusNode = FocusNode();
  final discountFocusNode = FocusNode();

  Rx<File?> primaryImagePath = Rx<File?>(null);
  RxString existingPrimaryImageUrl = ''.obs;

  ///***************************Primary sub-services data*****************///
  RxList<EditSubService> primarySubServices = <EditSubService>[].obs;

  void addPrimarySubService() {
    EditSubService newSubService = EditSubService(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      index: primarySubServices.length + 1,
    );
    primarySubServices.add(newSubService);
  }

  void removePrimarySubService(int index) {
    if (index >= 0 && index < primarySubServices.length) {
      primarySubServices.removeAt(index);
      // Update indexes for remaining sub-services
      for (int i = 0; i < primarySubServices.length; i++) {
        primarySubServices[i].index = i + 1;
      }
    }
  }


  ///***************************Secondary service data*****************///
  RxBool isSecondaryExpanded = false.obs;
  void toggleSecondary() => isSecondaryExpanded.toggle();

  RxString selectedSecondaryCategoryValue = ''.obs;
  TextEditingController secondaryDesController = TextEditingController();
  TextEditingController secondaryPriceController = TextEditingController();
  TextEditingController secondaryDiscountController = TextEditingController();

  final secondaryPriceFocusNode = FocusNode();
  final secondaryDesFocusNode = FocusNode();
  final secondaryDiscountFocusNode = FocusNode();

  Rx<File?> secondaryImagePath = Rx<File?>(null);
  RxString existingSecondaryImageUrl = ''.obs;

  ///***************************Secondary sub-services data*****************///
  RxList<EditSubService> secondarySubServices = <EditSubService>[].obs;

  void addSecondarySubService() {
    EditSubService newSubService = EditSubService(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      index: secondarySubServices.length + 1,
    );
    secondarySubServices.add(newSubService);
  }

  void removeSecondarySubService(int index) {
    if (index >= 0 && index < secondarySubServices.length) {
      secondarySubServices.removeAt(index);
      // Update indexes for remaining sub-services
      for (int i = 0; i < secondarySubServices.length; i++) {
        secondarySubServices[i].index = i + 1;
      }
    }
  }

  // Initialize controller with service ID to edit
  void initWithServiceId(String id) {
    serviceId = id;
    fetchServiceData();
  }

  // Fetch service data from Firebase
  Future<void> fetchServiceData() async {
    loading.value = true;
    try {
      final snapshot = await ref.child('services').child(serviceId).get();

      if (snapshot.exists) {
        Map<String, dynamic> data = Map<String, dynamic>.from(snapshot.value as Map);

        // Load personal info
        nameController.text = data['name'] ?? '';
        desController.text = data['description'] ?? '';
        addressController.text = data['address'] ?? '';
        existingImageUrl.value = data['profileImage'] ?? '';
        appointmentAvailable.value = data['appointmentAvailable'] ?? false;

        // Load primary service
        if (data.containsKey('primaryService')) {
          Map<String, dynamic> primaryData = Map<String, dynamic>.from(data['primaryService'] as Map);
          selectedPrimaryCategoryValue.value = primaryData['category'] ?? '';
          primaryDesController.text = primaryData['description'] ?? '';
          priceController.text = primaryData['price'] ?? '';
          discountController.text = primaryData['discount'] ?? '';
          existingPrimaryImageUrl.value = primaryData['image'] ?? '';

          // Load primary sub-services
          primarySubServices.clear();
          if (primaryData.containsKey('subServices') && primaryData['subServices'] is List) {
            List<dynamic> subServicesData = primaryData['subServices'];
            for (int i = 0; i < subServicesData.length; i++) {
              Map<String, dynamic> subData = Map<String, dynamic>.from(subServicesData[i]);
              EditSubService subService = EditSubService(
                id: subData['id'] ?? DateTime.now().millisecondsSinceEpoch.toString(),
                index: i + 1,
              );
              subService.category = subData['category'] ?? '';
              subService.priceController.text = subData['price'] ?? '';
              subService.discountController.text = subData['discount'] ?? '';
              subService.existingImageUrl.value = subData['image'] ?? '';
              primarySubServices.add(subService);
            }
          }
        }

        // Load secondary service
        if (data.containsKey('secondaryService')) {
          isSecondaryExpanded.value = true;
          Map<String, dynamic> secondaryData = Map<String, dynamic>.from(data['secondaryService'] as Map);
          selectedSecondaryCategoryValue.value = secondaryData['category'] ?? '';
          secondaryDesController.text = secondaryData['description'] ?? '';
          secondaryPriceController.text = secondaryData['price'] ?? '';
          secondaryDiscountController.text = secondaryData['discount'] ?? '';
          existingSecondaryImageUrl.value = secondaryData['image'] ?? '';

          // Load secondary sub-services
          secondarySubServices.clear();
          if (secondaryData.containsKey('subServices') && secondaryData['subServices'] is List) {
            List<dynamic> subServicesData = secondaryData['subServices'];
            for (int i = 0; i < subServicesData.length; i++) {
              Map<String, dynamic> subData = Map<String, dynamic>.from(subServicesData[i]);
              EditSubService subService = EditSubService(
                id: subData['id'] ?? DateTime.now().millisecondsSinceEpoch.toString(),
                index: i + 1,
              );
              subService.category = subData['category'] ?? '';
              subService.priceController.text = subData['price'] ?? '';
              subService.discountController.text = subData['discount'] ?? '';
              subService.existingImageUrl.value = subData['image'] ?? '';
              secondarySubServices.add(subService);
            }
          }
        }
      } else {
        Utils.toastMessage("Service not found", AppColors.redColor);
        Get.back();
      }
    } catch (error) {
      debugPrint("Error fetching service data: ${error.toString()}");
      Utils.toastMessage("Failed to load service data", AppColors.redColor);
      Get.back();
    } finally {
      loading.value = false;
    }
  }

  // Upload a new image or return existing URL
  Future<String?> uploadOrReturnExistingImage(File? file, String existingUrl, String folderName) async {
    if (file == null) return existingUrl.isNotEmpty ? existingUrl : null;

    try {
      String fileName = DateTime.now().millisecondsSinceEpoch.toString();
      Reference ref = storage.ref().child('makeup_service/$folderName/$fileName.jpg');
      UploadTask uploadTask = ref.putFile(file);
      TaskSnapshot snapshot = await uploadTask;
      String downloadUrl = await snapshot.ref.getDownloadURL();
      return downloadUrl;
    } catch (e) {
      debugPrint("Upload failed: $e");
      return existingUrl.isNotEmpty ? existingUrl : null;
    }
  }

  // Upload all images or return existing URLs
  Future<Map<String, String>> uploadImages() async {
    Map<String, String> imageUrls = {};

    // Upload profile image or use existing
    imageUrls['profileImage'] = await uploadOrReturnExistingImage(
        imagePath.value,
        existingImageUrl.value,
        'profile_images'
    ) ?? '';

    // Upload primary service image or use existing
    imageUrls['primaryImage'] = await uploadOrReturnExistingImage(
        primaryImagePath.value,
        existingPrimaryImageUrl.value,
        'primary_service_images'
    ) ?? '';

    // Upload secondary service image or use existing
    imageUrls['secondaryImage'] = await uploadOrReturnExistingImage(
        secondaryImagePath.value,
        existingSecondaryImageUrl.value,
        'secondary_service_images'
    ) ?? '';

    // Upload primary sub-service images or use existing
    for (var i = 0; i < primarySubServices.length; i++) {
      imageUrls['primarySubImage_${primarySubServices[i].id}'] = await uploadOrReturnExistingImage(
          primarySubServices[i].imagePath.value,
          primarySubServices[i].existingImageUrl.value,
          'primary_sub_service_images'
      ) ?? '';
    }

    // Upload secondary sub-service images or use existing
    for (var i = 0; i < secondarySubServices.length; i++) {
      imageUrls['secondarySubImage_${secondarySubServices[i].id}'] = await uploadOrReturnExistingImage(
          secondarySubServices[i].imagePath.value,
          secondarySubServices[i].existingImageUrl.value,
          'secondary_sub_service_images'
      ) ?? '';
    }

    return imageUrls;
  }

  // Update service data in Firebase
  Future<void> updateService() async {
    loading.value = true;
    try {
      // Validate required fields
      if (nameController.text.isEmpty ||
          desController.text.isEmpty ||
          addressController.text.isEmpty ||
          selectedPrimaryCategoryValue.value.isEmpty ||
          priceController.text.isEmpty ||
          primaryDesController.text.isEmpty ||
          discountController.text.isEmpty) {
        Utils.toastMessage("Please fill all required fields", AppColors.redColor);
        loading.value = false;
        return;
      }

      // Upload images and get URLs
      Map<String, String> imageUrls = await uploadImages();

      // Prepare primary sub-services data
      List<Map<String, dynamic>> primarySubServicesData = primarySubServices.map((subService) {
        return {
          'id': subService.id,
          'category': subService.category,
          'price': subService.priceController.text,
          'discount': subService.discountController.text,
          'image': imageUrls['primarySubImage_${subService.id}'] ?? '',
        };
      }).toList();

      // Prepare secondary sub-services data
      List<Map<String, dynamic>> secondarySubServicesData = secondarySubServices.map((subService) {
        return {
          'id': subService.id,
          'category': subService.category,
          'price': subService.priceController.text,
          'discount': subService.discountController.text,
          'image': imageUrls['secondarySubImage_${subService.id}'] ?? '',
        };
      }).toList();

      // Prepare primary service data
      Map<String, dynamic> primaryServiceData = {
        'category': selectedPrimaryCategoryValue.value,
        'price': priceController.text,
        'description': primaryDesController.text,
        'discount': discountController.text,
        'image': imageUrls['primaryImage'] ?? '',
        'subServices': primarySubServicesData,
      };

      // Prepare secondary service data
      Map<String, dynamic> secondaryServiceData = {
        'category': selectedSecondaryCategoryValue.value,
        'description': secondaryDesController.text,
        'price': secondaryPriceController.text,
        'discount': secondaryDiscountController.text,
        'image': imageUrls['secondaryImage'] ?? '',
        'subServices': secondarySubServicesData,
      };

      // Prepare data for Firebase
      Map<String, dynamic> servicesData = {
        'name': nameController.text,
        'description': desController.text,
        'address': addressController.text,
        'appointmentAvailable': appointmentAvailable.value,
        'profileImage': imageUrls['profileImage'] ?? '',
        'primaryService': primaryServiceData,
        'secondaryService': secondaryServiceData,
        // Preserve existing fields that shouldn't be updated
        'rating': await getExistingField('rating', 0.0),
        'total_review': await getExistingField('total_review', "0"),
        'appointment_booked': await getExistingField('appointment_booked', "0"),
      };

      // Update in Firebase
      await ref.child('services').child(serviceId).update(servicesData);

      Utils.toastMessage("Service updated successfully", AppColors.primaryColor);
      Get.back();
    } catch (error) {
      debugPrint("Error updating service: ${error.toString()}");
      Utils.toastMessage(error.toString(), AppColors.redColor);
    } finally {
      loading.value = false;
    }
  }

  // Get existing field to preserve data that shouldn't be changed
  Future<dynamic> getExistingField(String fieldName, dynamic defaultValue) async {
    try {
      final snapshot = await ref.child('services').child(serviceId).child(fieldName).get();
      if (snapshot.exists) {
        return snapshot.value;
      }
      return defaultValue;
    } catch (e) {
      return defaultValue;
    }
  }

  // Check if the form has unsaved changes (compare with original data)
  Future<bool> hasUnsavedChanges() async {
    try {
      final snapshot = await ref.child('services').child(serviceId).get();
      if (!snapshot.exists) return false;

      Map<String, dynamic> originalData = Map<String, dynamic>.from(snapshot.value as Map);

      // Check personal info changes
      if (nameController.text != originalData['name'] ||
          desController.text != originalData['description'] ||
          addressController.text != originalData['address'] ||
          appointmentAvailable.value != originalData['appointmentAvailable'] ||
          imagePath.value != null) {
        return true;
      }

      // Check primary service changes
      if (originalData.containsKey('primaryService')) {
        Map<String, dynamic> primaryData = Map<String, dynamic>.from(originalData['primaryService'] as Map);
        if (selectedPrimaryCategoryValue.value != primaryData['category'] ||
            primaryDesController.text != primaryData['description'] ||
            priceController.text != primaryData['price'] ||
            discountController.text != primaryData['discount'] ||
            primaryImagePath.value != null) {
          return true;
        }
      }

      // Secondary service changes
      if (originalData.containsKey('secondaryService')) {
        Map<String, dynamic> secondaryData = Map<String, dynamic>.from(originalData['secondaryService'] as Map);
        if (selectedSecondaryCategoryValue.value != secondaryData['category'] ||
            secondaryDesController.text != secondaryData['description'] ||
            secondaryPriceController.text != secondaryData['price'] ||
            secondaryDiscountController.text != secondaryData['discount'] ||
            secondaryImagePath.value != null) {
          return true;
        }
      }

      // If we've added/removed sub-services
      if (primarySubServices.length !=
          (originalData['primaryService']?['subServices']?.length ?? 0)) {
        return true;
      }

      if (secondarySubServices.length !=
          (originalData['secondaryService']?['subServices']?.length ?? 0)) {
        return true;
      }

      // Check for changes in any sub-service
      for (var subService in primarySubServices) {
        if (subService.imagePath.value != null) {
          return true;
        }
      }

      for (var subService in secondarySubServices) {
        if (subService.imagePath.value != null) {
          return true;
        }
      }

      return false;
    } catch (e) {
      return false;
    }
  }

  @override
  void onClose() {
    // Dispose controllers and focus nodes
    nameController.dispose();
    desController.dispose();
    addressController.dispose();
    priceController.dispose();
    discountController.dispose();
    secondaryPriceController.dispose();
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

    // Dispose sub-service controllers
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

// Class to represent an editable sub-service with existing image URL
class EditSubService {
  final String id;
  int index;
  String category = '';
  final TextEditingController priceController = TextEditingController();
  final TextEditingController discountController = TextEditingController();
  final Rx<File?> imagePath = Rx<File?>(null);
  RxString existingImageUrl = ''.obs;

  EditSubService({
    required this.id,
    required this.index,
  });
}