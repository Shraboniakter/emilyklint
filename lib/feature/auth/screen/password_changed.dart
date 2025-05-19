import 'package:emilyklint/core/global_widget/custom_text_roboto.dart';
import 'package:emilyklint/core/utils/app_colors.dart';
import 'package:emilyklint/core/utils/assetpaths.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../core/global_widget/custom_bottom.dart';
import '../../../core/route/route.dart';

class PasswordChanged extends StatelessWidget {
  const PasswordChanged({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(30.0.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Center(child: Image.asset(AssetPath.verify)),
              SizedBox(height: 20.h),
              CustomTextRoboto(text: "Your Password changed",
                size: 20.spMin,
                color: AppColors.blackColor,

              ),
              SizedBox(height: 10.h),
              CustomTextRoboto(
                text: "Your password has been successfully Changed",
                size: 16.spMin,
                color: AppColors.greyColor,
              ),
              SizedBox(height: 20.h),
              CustomBottom(
                text: "Log In",
                textColor: true,
                isBorer: false,
                showGoogleIcon: false,
                onClick: () {
                  Get.toNamed(AppRoutes.signin);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
