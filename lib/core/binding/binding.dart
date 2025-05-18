import 'package:emilyklint/feature/auth/controller/auth_controller.dart';
import 'package:emilyklint/feature/splash/controller/splash_controller.dart';
import 'package:get/get.dart';


class AppBinding extends Bindings{
  @override
  void dependencies(){
    
    Get.put(SplashController());
    Get.put(AuthController());
  }
}