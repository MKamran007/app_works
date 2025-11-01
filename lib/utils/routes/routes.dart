import 'package:flutter/material.dart';
import 'package:app_works/utils/routes/route_name.dart';
import '../../view/add_services_screen/add_services_screen.dart';
import '../../view/auth_screens/forgot_password_screen/forgot_password_screen.dart';
import '../../view/auth_screens/login_screen/login_screen.dart';
import '../../view/auth_screens/signup_screen/signup_screen.dart';
import '../../view/bottom_nav_bar/bottom_nav_bar.dart';
import '../../view/chat_screen/messages_main.dart';
import '../../view/get_started_screen/get_started_screen.dart';
import '../../view/home_screen/home_screen.dart';
import '../../view/my_appointments_screen/my_appointments_screen.dart';
import '../../view/my_service_appointments_screen/my_service_appointments_screen.dart';
import '../../view/privacy_policy_screen/privacy_policy_screen.dart';
import '../../view/services_details_screen/services_details_screen.dart';
import '../../view/services_details_screen/view_sub_services_screen/view_sub_services_screen.dart';
import '../../view/services_screen/services_screen.dart';
import '../../view/splash_screen/splash_screen.dart';
import '../../view/start_services_create_screen/start_services_create_screen.dart';
import '../../view/terms_of_use_screen/terms_of_use_screen.dart';
import '../../view/view_beautician_screen/view_beautician_screen.dart';


class Routes {

  static Route<dynamic> generateRoute(RouteSettings settings) {
    final arguments = settings.arguments;
    switch (settings.name) {
      case RouteName.splashScreen:
        return MaterialPageRoute(builder: (_) => const SplashScreen());

      case RouteName.getStartedScreen:
        return MaterialPageRoute(builder: (_) => const GetStartedScreen());

      case RouteName.loginScreen:
        return MaterialPageRoute(builder: (_) => const LoginScreen());

      case RouteName.signupScreen:
        return MaterialPageRoute(builder: (_) => const SignupScreen());

      case RouteName.forgotPassScreen:
        return MaterialPageRoute(builder: (_) => const ForgotPassScreen());


      case RouteName.homeScreen:
        return MaterialPageRoute(builder: (_) => const HomeScreen());

      case RouteName.bottomBarView:
        return MaterialPageRoute(builder: (_) => const BottomNavBar());

      case RouteName.servicesScreen:
        return MaterialPageRoute(builder: (_) => const ServicesScreen());

      case RouteName.viewSubServicesScreen:
        return MaterialPageRoute(builder: (_) =>  ViewSubServicesScreen(serviceType: arguments.toString()));

      case RouteName.startServicesScreen:
        return MaterialPageRoute(builder: (_) => const StartServicesScreen());

      case RouteName.servicesDetailsScreen:
        return MaterialPageRoute(builder: (_) => const ServicesDetailsScreen());

      case RouteName.addServicesScreen:
        return MaterialPageRoute(builder: (_) => const AddServicesScreen());

      case RouteName.myServicesAppointmentsScreen:
        return MaterialPageRoute(builder: (_) => const MyServicesAppointmentsScreen());

      case RouteName.myAppointmentsScreen:
        return MaterialPageRoute(builder: (_) => const MyAppointmentsScreen());

      case RouteName.messagesMainScreen:
        return MaterialPageRoute(builder: (_) => const MessagesMainScreen());

      case RouteName.viewBeauticianScreen:
        return MaterialPageRoute(builder: (_) => const ViewBeauticianScreen(index: 0));

      case RouteName.privacyPolicyScreen:
        return MaterialPageRoute(builder: (_) => const PrivacyPolicyScreen());

      case RouteName.termsOfUseScreen:
        return MaterialPageRoute(builder: (_) => const TermsOfUseScreen());
      default:
        return MaterialPageRoute(builder: (_) {
          return Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          );
        });
    }
  }
}