 import 'dart:async';
 import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import '../../../utils/routes/route_name.dart';


 class SplashServices {

   Future<void> isLogin(BuildContext context) async {
     final auth = FirebaseAuth.instance;

     final user = auth.currentUser;

     if (user == null) {
       Timer(const Duration(seconds: 3), () => Navigator.pushReplacementNamed(context, RouteName.loginScreen));
     } else {
       Timer(const Duration(seconds: 3), () => Navigator.pushNamed(context, RouteName.bottomBarView));
     }
   }

 }