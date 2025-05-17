import 'package:emilyklint/core/binding/binding.dart';
import 'package:emilyklint/feature/splash/route/route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize:  const Size(378, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (__,child) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          initialRoute: AppRoutes.splash,
          initialBinding: AppBinding(),
          getPages: AppRoutes().pages


        );
      },
    );



  }
}
