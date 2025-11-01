// import 'dart:convert';
// import 'package:flutter/foundation.dart';
// import 'package:googleapis_auth/auth_io.dart' as auth;
// import 'package:http/http.dart' as http;
//
// class AccessTokenFirebase{
//
//   static Future<String> getAccessToken() async{
//
//     final serviceAccountsJson =
//     {
//       "type": "service_account",
//       "project_id": "khuzdar-levies-force",
//       "private_key_id": "5837507706179a9af5f82560ca5aced07666ff83",
//       "private_key": "-----BEGIN PRIVATE KEY-----\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDDyhZTgMudCUvO\ndUTq8imIC03lmRsDsNBV9Uhahd3NVd0lBRvjPiINgkDnxpCvfQmmb/SZ/bWZI/eX\ntHOWai46rf8dFFYviUiXpl5AzS7jSLoOyZCWSbldu7RxWbBW5oW0qW7N4/2fLwVm\n//KAQzcO6a3RzaKtMbINMrpZgavGZYxqVc5pHkR2V697laJejoGHQcEcOdQUZHP9\nFPHXeuabQHZSfC8F49mlt297UYXSYldwWT0iRC2ktu+Cd3d3OZYc/Zm00SwXvzMp\nCAx5PAywHSwZou/xM6I7yP7Z8FbsrVE3plL8RQzzBuj4BRvR6oJuadGu8FfhPmDV\naLxOAk7TAgMBAAECggEAAVTxlYkHWYuDpLIVhIeeX4EilLcK52aF53liQzaTGkXe\npqIEEFkO2dd5LsDVOrkq0XAEUoijejKaPFtYFSQM9nQFvtV+YWP/4Dabs4ZYLrTP\nvZc10MZMAk0ExQFrYQ8mX6+hw+xfs3waMrSRALn0UoY/NKS/QFbAAE9h0+2jrn2Y\nf4W+sYTHxkDpP6POvpEUbFUa2aYGbIKa2zxiryBD2dV3yfu02kpYjrGhQyKs6oHG\nkEOZ7JLCDrKocbN2QZBUYe6tqlSNeqUl5wIdlxbPsoVDPJztaFyPYMGd7ZRG/IHm\nn3OkVy++yGM41SuVuSGNuy9yWbLnCzWa84JmJJt+2QKBgQDpXUqtsp4LBZj1Q2T5\nGlAinlQPF/98ZWzqMdsEuo8SKXpZXaUdP+sN1pQ4om2J3uOuCohzTYpyRzl9xjxh\nrV1CfTNGpx1IMMJ48R9Q45pKksoJgDu84FKqx96BYSThce+WrZPN8FWV+EtXMCKw\nhNxGfzCwL4DoI1hP0rFOKZJvNwKBgQDWx8OuoXDlWdc/IPVK/V4TN4bqNGvqf6Hh\nK8pz/1G2/HGveaqaGgrqOLEULrgU/52+2hBOnKG172XRiyEJ8bjBClX7pd5DsDA1\n0l8kyL03Eheq4eTVTCjlsviu3AWXtqSAc95/SazenMhrxR4zwxO2DgP+Cl+BXUgr\ntGrpByDTRQKBgQCNLqy8c2CcKHHGiFRxRFMQ7prKWultd+sxsKHhtYBTK5bis/3t\nuTrar2QS82mzzI4QQD0XDOVih+anSiRDr9/JFvfLmdTkVOOCydX5WQmCblYe816w\nwUIiIjNiMMRgRE7/6NmP8QPGbGYgRHXoNykQ2Wg6XzLsvl1yRXSRZiM6dwKBgQCL\n++MD/GCyet2ZXYfB+mTILZaXKtdzHQCK25m2BKBjnSETdz7D9VlL0utG9jQwK3HK\npCGguuGCzKcV7ZH5AzyhRHVJ8I9umnSxf41XUiZQsFAQpe4ZPuwg2YbPoMNcYEPT\nHLHVUFWFObY+11iZ7/j23Seo+WXJ0Nxq78oGWwj/6QKBgEdAr07pc2bu0N8cMXAw\nMsc2oRyJFhw/lLUBOdpQp1/rw9Jw6TGXypODxMBjP4vOecvMY5aPTt+J+3n4CQeY\nl0rvXyNjdWs3pAoCd9phLobxNHgbBaFwkCtmSLSdsFFnORE2YvpPrymL9bQVl4BF\nYBJ11VvLAzW1OLEBotQr1jye\n-----END PRIVATE KEY-----\n",
//       "client_email": "khuzdar-levies-force@khuzdar-levies-force.iam.gserviceaccount.com",
//       "client_id": "112127149336469977744",
//       "auth_uri": "https://accounts.google.com/o/oauth2/auth",
//       "token_uri": "https://oauth2.googleapis.com/token",
//       "auth_provider_x509_cert_url": "https://www.googleapis.com/oauth2/v1/certs",
//       "client_x509_cert_url": "https://www.googleapis.com/robot/v1/metadata/x509/khuzdar-levies-force%40khuzdar-levies-force.iam.gserviceaccount.com",
//       "universe_domain": "googleapis.com"
//     };
//
//     List<String> scopes =
//     [
//       "https://www.googleapis.com/auth/firebase.messaging",
//     ];
//
//
//
//     http.Client client = await auth.clientViaServiceAccount(
//       auth.ServiceAccountCredentials.fromJson(serviceAccountsJson),
//       scopes,
//     );
//
//     auth.AccessCredentials credentials = await auth.obtainAccessCredentialsViaServiceAccount(
//       auth.ServiceAccountCredentials.fromJson(serviceAccountsJson),
//       scopes,
//       client,
//     );
//
//     client.close();
//
//     return credentials.accessToken.data;
//
//   }
//
//   static sendNotificationToSelectedUser({required String deviceToken, required String title, required String body}) async{
//     final String serverAccessToken = await getAccessToken();
//
//     String endpointFirebaseCloudeMessaging ="https://fcm.googleapis.com/v1/projects/khuzdar-levies-force/messages:send";
//     if (kDebugMode) {
//       print("////////////serverAccessToken////////////$serverAccessToken/////404////////");
//     }
//     final Map<String, dynamic> messages =
//     {
//       "message" :
//       {
//         'token' : deviceToken,
//         'notification' :
//         {
//           'title': title,
//           'body' : body,
//         },
//
//         'data' :
//         {
//           'userId': "7",
//         }
//       },
//     };
//
//     //////////////////api////////////
//
//     try {
//       final response = await http.post(
//           Uri.parse(endpointFirebaseCloudeMessaging),
//
//           headers: <String, String> {
//             "Accept": "application/json",
//             "Authorization": "Bearer $serverAccessToken",
//           },
//           body: jsonEncode(messages)
//       );
//       if (response.statusCode == 200) {
//         if (kDebugMode) {
//           print("///////////////////${response.body}////////////////");
//           print("///////////////////Notification successful////////////////");
//         }
//
//       } else {
//         if (kDebugMode) {
//           print("///////////////////${response.body}////////////////");
//           print("///////////////////${response.statusCode}////////////////");
//           print("///////////////////Not Notification////////////////");
//         }
//
//       }
//     } catch (e) {
//       if (kDebugMode) {
//         print("///////////////////$e////////////////");
//       }
//     }
//
//   }
// }
//
