import 'package:emilyklint/feature/splash/screen/splash_screen.dart';
import 'package:get/get.dart';

import '../../auth/screen/signin.dart';

class AppRoutes{
  static const String splash = "/splash";
  static const String signin="/signin";


  final List <GetPage> pages= [
    GetPage(name: splash, page: ()=> SplashScreen()),
    GetPage(name: signin, page: ()=> SignIn_Screen ()),

  ];
}