import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:app_works/utils/routes/route_name.dart';
import 'package:share_plus/share_plus.dart';
import '../res/color/color.dart';
import 'package:url_launcher/url_launcher.dart';

class Utils {

  FirebaseAuth auth = FirebaseAuth.instance;

  static void fieldFocusChange(
      BuildContext context, FocusNode current, FocusNode nextFocus) {
    current.unfocus();
    FocusScope.of(context).requestFocus(nextFocus);
  }

  static toastMessage(String message, Color color) {
    Fluttertoast.showToast(
      msg: message,
      fontSize: 10,
      backgroundColor: color,
      textColor: AppColors.whiteColor,
      gravity: ToastGravity.TOP,
      toastLength: Toast.LENGTH_LONG,
    );
  }

  static toastMessageCenter(String message) {
    Fluttertoast.showToast(
      msg: message,
      backgroundColor: AppColors.primaryColor,
      gravity: ToastGravity.CENTER,
      toastLength: Toast.LENGTH_SHORT,
      textColor: Colors.black,
    );
  }

  static snackBar(String title, String message) {
    Get.snackbar(
      backgroundColor: AppColors.successColor,
      colorText: AppColors.whiteColor,
      title,
      message,
    );
  }


   void logout(BuildContext context) async {
    await auth.signOut();
    Navigator.pushNamed(context, RouteName.loginScreen);
  }



  void shareContent(String url) async {
    final result = await Share.share(url);
    if (result.status == ShareResultStatus.success) {
      /// Share was successful, make the API call
      debugPrint("////// Content share ${result.status}");
    }else{
      debugPrint("////// note share ${result.status}");
    }
  }



  String calculateDiscountPercentage(String totalPrice, String discountedPrice) {
    try {
      double total = double.tryParse(totalPrice) ?? 0.0;
      double discounted = double.tryParse(discountedPrice) ?? 0.0;
      if (total <= 0 || discounted <= 0 || discounted >= total) {
        return "0";
      }
      double discountPercentage = (discounted / total) * 100;
      return discountPercentage.toStringAsFixed(0);
    } catch (e) {
      debugPrint("Error calculating discount: $e");
      return "0";
    }
  }

  String timeAgo(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 30) {
      final months = (difference.inDays / 30).floor();
      return '$months month${months > 1 ? 's' : ''} ago';
    } else if (difference.inDays > 7) {
      final weeks = (difference.inDays / 7).floor();
      return '$weeks week${weeks > 1 ? 's' : ''} ago';
    } else if (difference.inDays > 0) {
      return '${difference.inDays} day${difference.inDays > 1 ? 's' : ''} ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} hour${difference.inHours > 1 ? 's' : ''} ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} minute${difference.inMinutes > 1 ? 's' : ''} ago';
    } else {
      return 'Just now';
    }
  }

}
