// import 'package:shared_preferences/shared_preferences.dart';
//
// class SessionServices {
//   SessionServices._internal();
//   static final SessionServices _instance = SessionServices._internal();
//   static SessionServices get instance => _instance;
//
//   String? userId;
//   String? token;
//
//   bool get isSessionActive {
//     return token != null && userId != null;
//   }
//
//   Future<void> setSession(String userId, String token) async {
//     this.userId = userId;
//     this.token = token;
//
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setString('userId', userId);
//     await prefs.setString('token', token);
//   }
//
//   Future<void> loadSession() async {
//     final prefs = await SharedPreferences.getInstance();
//     userId = prefs.getString('userId');
//     token = prefs.getString('token');
//   }
//
//   Future<void> clearSession() async {
//     userId = null;
//     token = null;
//
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.remove('userId');
//     await prefs.remove('token');
//   }
// }
