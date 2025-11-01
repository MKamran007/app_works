import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../res/color/color.dart';
import '../../../utils/routes/route_name.dart';
import '../../../utils/utils.dart';
import '../profile_controller/profile_controller.dart';


class AuthController extends GetxController {

  ProfileController profileController = Get.put(ProfileController());

  FirebaseAuth auth = FirebaseAuth.instance;
  DatabaseReference ref = FirebaseDatabase.instance.ref('kami_services').child("Users");

 // NotificationServices notificationServices = NotificationServices();
  ///*****************User Register text controller***************///

  final TextEditingController loginEmailController = TextEditingController();
  final TextEditingController loginPasswordController = TextEditingController();

  final loginEmailFocusNode = FocusNode();
  final loginPasswordFocusNode = FocusNode();

  ///*****************User Register text controller***************///

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confPasswordController = TextEditingController();

  final nameFocusNode = FocusNode();
  final emailFocusNode = FocusNode();
  final passwordFocusNode = FocusNode();
  final confPasswordFocusNode = FocusNode();

  ///*****************User reset pass text controller***************///


  final TextEditingController forgotEmailController = TextEditingController();
  final forgotEmailFocusNode = FocusNode();


  RxBool loading = false.obs;
  RxBool obscureText = false.obs;

  RxBool isUserNameOrPasswordError = false.obs;
  RxBool isLoginPasswordError = false.obs;


  ///*****************User Register Api***************///

  RxString userNotExistErrorMessage = ''.obs;

  RxString errorLogin = ''.obs;


  void userRegister() async {
    loading.value = true;
    try {
      final userCredential = await auth.createUserWithEmailAndPassword(
        email: emailController.text,
        password: passwordController.text,
      );

      // Get current date and format it
      final DateTime now = DateTime.now();
      final String formattedDate = "${_getMonthName(now.month)}, ${now.year}";

      await ref.child(userCredential.user!.uid).set({
        'uid': userCredential.user!.uid,
        'email': userCredential.user!.email,
        'name': nameController.text,
        'profile': '',
        'registrationDate': formattedDate,
      });

      Get.toNamed(RouteName.bottomBarView);
      Utils.toastMessage("User created successfully", AppColors.primaryColor);
      profileController.fetchUserProfile();
    } catch (error) {
      debugPrint("Error during user registration: ${error.toString()}");
      Utils.toastMessage(error.toString(), AppColors.redColor);
    } finally {
      loading.value = false;
    }
  }

  String _getMonthName(int month) {
    const monthNames = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return monthNames[month - 1];
  }


  ///****************************user login api*******************////

  void userLogin() async {
    loading.value = true;

    try {
      final userCredential = await auth.signInWithEmailAndPassword(
        email: loginEmailController.text,
        password: loginPasswordController.text,
      );

      Get.toNamed(RouteName.bottomBarView);
      Utils.toastMessage("Login successful", AppColors.primaryColor);
      profileController.fetchUserProfile();
    } on FirebaseAuthException catch (error) {

      debugPrint("Firebase Auth Error: ${error.code} - ${error.message}");
      Utils.toastMessage(error.message ?? "An error occurred during login", AppColors.redColor);
    } catch (error) {
      // Handle any other unexpected errors
      debugPrint("Error during login: ${error.toString()}");
      Utils.toastMessage("An unexpected error occurred", AppColors.redColor);
    } finally {
      loading.value = false;
    }
  }


  ///****************************Forgot password*******************////

  void forgotPassword() async {
    loading.value = true;
    try {

      /// Send a password reset email to the provided email address
      await auth.sendPasswordResetEmail(email: forgotEmailController.text);
      Utils.toastMessage("Password reset email sent", AppColors.primaryColor);
      Get.toNamed(RouteName.loginScreen);

    } on FirebaseAuthException catch (error) {

      debugPrint("Firebase Auth Error: ${error.code} - ${error.message}");
      Utils.toastMessage(error.message ?? "An error occurred", AppColors.redColor);

    } catch (error) {

      debugPrint("Error sending password reset email: ${error.toString()}");
      Utils.toastMessage("An unexpected error occurred", AppColors.redColor);

    } finally {
      loading.value = false;
    }
  }



}