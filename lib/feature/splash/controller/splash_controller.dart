import 'package:emilyklint/core/route/route.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../auth/screen/signin_screen.dart';

class SplashController extends GetxController{

  @override
  void onInit(){
    debugPrint("============>>>timer is on");
    super.onInit();
    _goToNextScreen();
  }

  void _goToNextScreen() async{
    await Future.delayed(Duration(seconds: 10),(){
      debugPrint("============>>>timer end");
      Get.offAllNamed(AppRoutes.signin);
    });

  }

}