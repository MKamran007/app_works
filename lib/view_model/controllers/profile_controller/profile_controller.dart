import 'dart:io';
import 'package:app_works/utils/routes/route_name.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../data/response/status.dart';
import '../../../model/user_model/user_model.dart';
import '../../../res/color/color.dart';
import '../../../utils/utils.dart';

class ProfileController extends GetxController {

  final DatabaseReference _ref = FirebaseDatabase.instance.ref('kami_services').child("Users");
  FirebaseAuth auth = FirebaseAuth.instance;

  // Text Controllers for editing
  final TextEditingController nameController = TextEditingController();
  final FocusNode nameFocusNode = FocusNode();

  Rx<File?> selectedImage = Rx<File?>(null);
  RxBool isUploading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchUserProfile();
  }

  @override
  void dispose() {
    nameController.dispose();
    nameFocusNode.dispose();
    super.dispose();
  }

  ///********************************Fetch User Profile******************************///

  RxString errorUserProfile = ''.obs;
  final rxUserProfileRequestStatus = Status.LOADING.obs;
  final Rx<UserModel?> userProfile = Rx<UserModel?>(null);

  void setUserProfileRxRequestStatus(Status _value) => rxUserProfileRequestStatus.value = _value;
  void setUserProfile(UserModel? _value) => userProfile.value = _value;
  void setUserProfileError(String _value) => errorUserProfile.value = _value;

  Future<void> fetchUserProfile() async {
    try {
      String userId = FirebaseAuth.instance.currentUser!.uid;
      DataSnapshot snapshot = await _ref.child(userId).get();

      if (snapshot.exists) {
        final Map<dynamic, dynamic> data = snapshot.value as Map<dynamic, dynamic>;
        final Map<String, dynamic> profileData = data.map((key, value) {
          return MapEntry(key.toString(), value);
        });

        final UserModel profile = UserModel.fromMap(profileData);

        setUserProfile(profile);

        // Set name to controller for editing
        nameController.text = profile.name;

        setUserProfileRxRequestStatus(Status.COMPLETE);
      } else {
        setUserProfileError("No profile found for the user");
        setUserProfileRxRequestStatus(Status.ERROR);
        debugPrint("No profile found for the user.");
      }
    } catch (error) {
      setUserProfileError(error.toString());
      setUserProfileRxRequestStatus(Status.ERROR);
    }
  }


  ///********************************Update Profile Name******************************///

  Future<void> updateProfileName() async {
    if (nameController.text.trim().isEmpty) {
      Utils.toastMessage("Name cannot be empty", AppColors.redColor);
      return;
    }

    try {
      String userId = FirebaseAuth.instance.currentUser!.uid;

      await _ref.child(userId).update({
        'name': nameController.text.trim(),
      });

      // Create new UserModel instance with updated name
      if (userProfile.value != null) {
        userProfile.value = UserModel(
          uid: userProfile.value!.uid,
          email: userProfile.value!.email,
          name: nameController.text.trim(), // Updated value
          profile: userProfile.value!.profile,
          registrationDate: userProfile.value!.registrationDate,
        );
      }

      Utils.toastMessage("Name updated successfully", AppColors.primaryColor);
      Get.back(); // Close the edit dialog/screen
    } catch (error) {
      debugPrint("Error updating name: ${error.toString()}");
      Utils.toastMessage("Failed to update name", AppColors.redColor);
    }
  }


  ///********************************Delete User Account******************************///

  Future<void> deleteUserAccount(BuildContext context) async {
    try {
      String userId = FirebaseAuth.instance.currentUser!.uid;
      User? user = FirebaseAuth.instance.currentUser;

      if (user == null) {
        Utils.toastMessage("No user logged in", AppColors.redColor);
        return;
      }

      // Show loading indicator
      Utils.toastMessage("Deleting account...", AppColors.primaryColor);

      final DatabaseReference mainRef = FirebaseDatabase.instance.ref('kami_services');


      // 2. Delete user's service data and related images from Storage
      try {
        final serviceSnapshot = await mainRef.child('services').child(userId).get();
        if (serviceSnapshot.exists) {
          final serviceData = serviceSnapshot.value as Map?;

          // Delete service-related images from Storage
          if (serviceData != null) {
            // Delete profile image for service
            if (serviceData['profileImage'] != null && serviceData['profileImage'].toString().isNotEmpty) {
              try {
                await FirebaseStorage.instance.refFromURL(serviceData['profileImage']).delete();
              } catch (e) {
                debugPrint("Error deleting service profile image: $e");
              }
            }

            // Delete primary service image
            if (serviceData['primaryService'] != null) {
              final primaryService = serviceData['primaryService'] as Map?;
              if (primaryService?['image'] != null && primaryService!['image'].toString().isNotEmpty) {
                try {
                  await FirebaseStorage.instance.refFromURL(primaryService['image']).delete();
                } catch (e) {
                  debugPrint("Error deleting primary service image: $e");
                }
              }

              // Delete primary sub-service images
              if (primaryService?['subServices'] != null) {
                final subServices = primaryService?['subServices'] as List?;
                if (subServices != null) {
                  for (var subService in subServices) {
                    if (subService['image'] != null && subService['image'].toString().isNotEmpty) {
                      try {
                        await FirebaseStorage.instance.refFromURL(subService['image']).delete();
                      } catch (e) {
                        debugPrint("Error deleting primary sub-service image: $e");
                      }
                    }
                  }
                }
              }
            }

            // Delete secondary service image
            if (serviceData['secondaryService'] != null) {
              final secondaryService = serviceData['secondaryService'] as Map?;
              if (secondaryService?['image'] != null && secondaryService!['image'].toString().isNotEmpty) {
                try {
                  await FirebaseStorage.instance.refFromURL(secondaryService['image']).delete();
                } catch (e) {
                  debugPrint("Error deleting secondary service image: $e");
                }
              }

              // Delete secondary sub-service images
              if (secondaryService?['subServices'] != null) {
                final subServices = secondaryService?['subServices'] as List?;
                if (subServices != null) {
                  for (var subService in subServices) {
                    if (subService['image'] != null && subService['image'].toString().isNotEmpty) {
                      try {
                        await FirebaseStorage.instance.refFromURL(subService['image']).delete();
                      } catch (e) {
                        debugPrint("Error deleting secondary sub-service image: $e");
                      }
                    }
                  }
                }
              }
            }
          }

          // Delete service data from database
          await mainRef.child('services').child(userId).remove();
        }
      } catch (e) {
        debugPrint("Error deleting service data: $e");
      }

      // 3. Delete all appointments where user is the service provider (serviceId = userId)
      try {
        final appointmentsSnapshot = await mainRef.child('appointments').child(userId).get();
        if (appointmentsSnapshot.exists) {
          await mainRef.child('appointments').child(userId).remove();
        }
      } catch (e) {
        debugPrint("Error deleting appointments as service provider: $e");
      }

      // 4. Delete all appointments where user is the customer (userId field in appointments)
      try {
        final allAppointmentsSnapshot = await mainRef.child('appointments').get();
        if (allAppointmentsSnapshot.exists) {
          final allAppointments = allAppointmentsSnapshot.value as Map?;
          if (allAppointments != null) {
            for (var serviceEntry in allAppointments.entries) {
              final serviceId = serviceEntry.key;
              final appointments = serviceEntry.value as Map?;

              if (appointments != null) {
                for (var appointmentEntry in appointments.entries) {
                  final appointmentId = appointmentEntry.key;
                  final appointment = appointmentEntry.value as Map?;

                  if (appointment != null && appointment['userId'] == userId) {
                    await mainRef.child('appointments').child(serviceId).child(appointmentId).remove();
                  }
                }
              }
            }
          }
        }
      } catch (e) {
        debugPrint("Error deleting user's booked appointments: $e");
      }

      // 5. Delete all chat rooms where user is a participant
      try {
        final chatsSnapshot = await mainRef.child('chats').get();
        if (chatsSnapshot.exists) {
          final allChats = chatsSnapshot.value as Map?;
          if (allChats != null) {
            for (var chatEntry in allChats.entries) {
              final chatRoomId = chatEntry.key;
              final chatData = chatEntry.value as Map?;

              if (chatData != null && chatData['participants'] != null) {
                final participants = chatData['participants'] as Map?;
                if (participants != null && participants.containsKey(userId)) {
                  // Delete all messages in this chat room
                  await mainRef.child('messages').child(chatRoomId).remove();
                  // Delete the chat room itself
                  await mainRef.child('chats').child(chatRoomId).remove();
                }
              }
            }
          }
        }
      } catch (e) {
        debugPrint("Error deleting chats and messages: $e");
      }

      // 6. Delete all reviews written by this user
      try {
        final allServicesSnapshot = await mainRef.child('services').get();
        if (allServicesSnapshot.exists) {
          final allServices = allServicesSnapshot.value as Map?;
          if (allServices != null) {
            for (var serviceEntry in allServices.entries) {
              final serviceId = serviceEntry.key;

              // Check reviews for this service
              final reviewsSnapshot = await mainRef.child('reviews').child(serviceId).get();
              if (reviewsSnapshot.exists) {
                final reviews = reviewsSnapshot.value as Map?;
                if (reviews != null) {
                  for (var reviewEntry in reviews.entries) {
                    final reviewId = reviewEntry.key;
                    final review = reviewEntry.value as Map?;

                    if (review != null && review['userId'] == userId) {
                      await mainRef.child('reviews').child(serviceId).child(reviewId).remove();
                    }
                  }
                }
              }
            }
          }
        }
      } catch (e) {
        debugPrint("Error deleting user reviews: $e");
      }

      // 7. Delete user profile data from Realtime Database
      await _ref.child(userId).remove();

      // 8. Delete user authentication account
      await user.delete();

      Get.toNamed(RouteName.loginScreen);
      // 10. Navigate to login screen
      Utils.toastMessage("Account deleted successfully", AppColors.primaryColor);


    } on FirebaseAuthException catch (e) {
      if (e.code == 'requires-recent-login') {
        Utils.toastMessage(
          "Please logout and login again before deleting your account",
          AppColors.redColor,
        );
      } else {
        Utils.toastMessage("Error: ${e.message}", AppColors.redColor);
      }
      debugPrint("Auth error deleting account: ${e.toString()}");
    } catch (error) {
      debugPrint("Error deleting account: ${error.toString()}");
      Utils.toastMessage("Failed to delete account", AppColors.redColor);
    }
  }

  // Future<void> deleteUserAccount(BuildContext context) async {
  //   try {
  //     String userId = FirebaseAuth.instance.currentUser!.uid;
  //     User? user = FirebaseAuth.instance.currentUser;
  //
  //     if (user == null) {
  //       Utils.toastMessage("No user logged in", AppColors.redColor);
  //       return;
  //     }
  //
  //     // Show loading indicator
  //     Utils.toastMessage("Deleting account...", AppColors.primaryColor);
  //
  //     // 2. Delete user data from Realtime Database
  //     await _ref.child(userId).remove();
  //
  //     // 3. Delete user authentication account
  //     await user.delete();
  //
  //     // 5. Navigate to login screen
  //     Utils.toastMessage("Account deleted successfully", AppColors.primaryColor);
  //
  //     Navigator.pushNamed(context, RouteName.loginScreen);
  //
  //   } on FirebaseAuthException catch (e) {
  //     if (e.code == 'requires-recent-login') {
  //       // User needs to re-authenticate before deleting account
  //       Utils.toastMessage(
  //         "Please logout and login again before deleting your account",
  //         AppColors.redColor,
  //       );
  //     } else {
  //       Utils.toastMessage("Error: ${e.message}", AppColors.redColor);
  //     }
  //     debugPrint("Auth error deleting account: ${e.toString()}");
  //   } catch (error) {
  //     debugPrint("Error deleting account: ${error.toString()}");
  //     Utils.toastMessage("Failed to delete account", AppColors.redColor);
  //   }
  // }


}