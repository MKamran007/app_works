
import 'package:flutter/material.dart';

class AppColors {

  static const Color primaryColor =  Color(0xff6443A3);
  static const Color secondaryColor =  Color.fromRGBO(241, 204, 255, 1);

  static const Color scaffoldBackgroundColor = Color(0xffF8F8F8);

  static const Color bgColor = Color(0xFF1f1f1f);
  static const Color primaryTextTextColor =  Color(0xff242424);
  static const Color secondaryTextColor =  Color(0xff8F92A1);

  static const Color containerBgColor =  Color(0xffEBE1FF);

  static const Color primaryIconColor =  Color(0xff242424);

  static const Color successColor =  Color(0xff04cd62);

  static const Color tabBarColor1 = Color(0x40016002);

  static const Color iconBackgroundColor = Color(0xffdfdfe1);
  static const Color inputTextBorderColor =  Color.fromRGBO(19, 103, 33 , 1);
  static const Color hintColor =  Color.fromRGBO(114, 114, 114, 1);

  static const Color textFieldDefaultFocus =  Color(0xfff5f5f6);
  static const Color textFieldDefaultBorderColor  =  Color(0xfffDFDFE1);
  static const Color textFieldFocusBorderColor =  Color.fromRGBO(19, 103, 33 , 1);


  static const Color redColor =  Color(0xffff0222);
  static const Color whiteColor =  Color(0xffffffff);

  static const Color focusUnderLineColor =  Color(0xff373737);
  static const Color dividedColor =  Color(0xff373737);
  static const Color grayColor =  Color(0xffdfdfe1);

  static const Color dialogAlertBackgroundColor =  Color(0xff262938);
  static const Color lightGrayColor =  Color(0xffA5A5A5);


  ///otp screen changing color
  static const Color otpBorderColor =  Color.fromRGBO(34, 34, 34, 0.1);
  static const Color otpFocusColor =  Color.fromRGBO(19, 103, 33, 1);
  static const Color otpBackgroundColor =  Color(0xffff5f5f6);
  static const Color otpHintColor =  Color.fromRGBO(170, 170, 170,1);

  /// Define the gradient as a LinearGradient
  static const LinearGradient textGradient = LinearGradient(
    colors: [Color(0xFFBD42DB), Color(0xFF6443A3)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient textGradientTrans = LinearGradient(
    colors: [Colors.transparent, Colors.transparent],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient textGradientGray = LinearGradient(
    colors: [Colors.grey, Colors.grey],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient messageGradientGray = LinearGradient(
    colors: [Color(0xffE6E6E6), Color(0xffE6E6E6)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
  static const MaterialColor primaryMaterialColor = MaterialColor(
    0xff58ee4a,
    <int, Color>{
      50: Color(0xffBD42DB),
      100: Color(0xffBD42DB),
      200: Color(0xffBD42DB),
      300: Color(0xffBD42DB),
      400: Color(0xffBD42DB),
      500: Color(0xffBD42DB),
      600: Color(0xffBD42DB),
      700: Color(0xffBD42DB),
      800: Color(0xffBD42DB),
      900: Color(0xffBD42DB),
    },
  );

}