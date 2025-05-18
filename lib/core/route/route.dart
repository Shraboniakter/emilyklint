import 'package:emilyklint/feature/auth/screen/reset_password.dart';
import 'package:emilyklint/feature/auth/screen/signup.dart';
import 'package:emilyklint/feature/auth/screen/verfiy.dart';
import 'package:emilyklint/feature/splash/screen/splash_screen.dart';
import 'package:get/get.dart';

import '../../feature/auth/screen/signin.dart';

class AppRoutes{
  static const String splash = "/splash";
  static const String signin="/signin";
  static const String signup="/signup";
  static const String resetpassword="/resetpassword";
  static const String verfiy="/verfiy";


  final List <GetPage> pages= [
    GetPage(name: splash, page: ()=> SplashScreen()),
    GetPage(name: signin, page: ()=> SignIn_Screen ()),
    GetPage(name: signup, page: ()=> Signup()),
    GetPage(name: resetpassword, page: ()=> ResetPassword()),
    GetPage(name: verfiy, page: ()=> Verfiy()),

  ];
}