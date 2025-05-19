import 'package:emilyklint/feature/auth/screen/create_new_password.dart';
import 'package:emilyklint/feature/auth/screen/password_changed.dart';
import 'package:emilyklint/feature/auth/screen/reset_password_screen.dart';
import 'package:emilyklint/feature/auth/screen/signup_screen.dart';
import 'package:emilyklint/feature/auth/screen/verify_screen.dart';
import 'package:emilyklint/feature/home/presentation/screen/home_screen.dart';
import 'package:emilyklint/feature/home/presentation/screen/home_screen2.dart';
import 'package:emilyklint/feature/home/presentation/screen/home_screen3.dart';
import 'package:emilyklint/feature/home/presentation/screen/home_screen5.dart';
import 'package:emilyklint/feature/splash/screen/splash_screen.dart';
import 'package:get/get.dart';

import '../../feature/auth/screen/signin_screen.dart';
import '../../feature/home/presentation/screen/home_screen4.dart';

class AppRoutes{
  static const String splash = "/splash";
  static const String signin="/signin";
  static const String signup="/signup";
  static const String resetpassword="/resetpassword";
  static const String verify="/Verify";
  static const String create_new_password="/create_new_password";
  static const String password_changed="/password_changed";
  static const String home_screen="/home_screen";
  static const String home_screen2="/home_screen2";
  static const String home_screen3="/home_screen3";
  static const String home_screen4="/home_screen4";
  static const String home_screen5="/home_screen5";


  final List <GetPage> pages= [
    GetPage(name: splash, page: ()=> SplashScreen(),),
    GetPage(name: signin, page: ()=> SignIn_Screen ()),
    GetPage(name: signup, page: ()=> Signup()),
    GetPage(name: resetpassword, page: ()=> ResetPassword()),
    GetPage(name: verify, page: ()=> VerifyScreen()),
    GetPage(name: create_new_password, page:()=> CreateNewPassword()),
    GetPage(name: password_changed, page: ()=> PasswordChanged()),
    GetPage(name: home_screen, page: ()=>HomeScreen(),transition: Transition.rightToLeft),
    GetPage(name: home_screen2, page:()=>HomeScreen2(),transition:Transition.rightToLeft ),
    GetPage(name: home_screen3, page:()=>HomeScreen3(),transition: Transition.rightToLeft),
    GetPage(name: home_screen4, page:()=>HomeScreen4(),transition: Transition.rightToLeft),
    GetPage(name: home_screen5, page:()=>HomeScreen5(),transition: Transition.rightToLeft),


  ];
}