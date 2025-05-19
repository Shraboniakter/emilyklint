import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_verification_code/flutter_verification_code.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:pinput/pinput.dart';

import '../../../core/global_widget/custom_bottom.dart';
import '../../../core/global_widget/custom_text_roboto.dart';
import '../../../core/route/route.dart';
import '../../../core/utils/app_colors.dart';

class VerifyScreen extends StatelessWidget {
  final TextEditingController pinController = TextEditingController();
  final defaultPinTheme = PinTheme(
    width: 56.w,
    height: 56.h,
    textStyle: TextStyle(
      fontSize: 20,
      color: AppColors.greyColor,
      fontWeight: FontWeight.w600,
    ),
    decoration: BoxDecoration(
      border: Border.all(color: Color.fromRGBO(234, 239, 243, 1)),
      borderRadius: BorderRadius.circular(20.r),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final focusedPinTheme = defaultPinTheme.copyDecorationWith(
      border: Border.all(color: AppColors.purpleColor),
      borderRadius: BorderRadius.circular(8.r),
    );

    final submittedPinTheme = defaultPinTheme.copyWith(
      decoration: defaultPinTheme.decoration?.copyWith(
        color: Color.fromRGBO(234, 239, 243, 1),
      ),
    );
    return Scaffold(
      appBar: AppBar(
        leading: InkWell(
          onTap: (){
            Get.offAllNamed(AppRoutes.resetpassword);
          },
            child: Icon(Icons.arrow_back)),

        centerTitle: true,
        title: CustomTextRoboto(
          text: "Verify Email",
          color: AppColors.blackColor,
          size: 20.sp,
          fontWeight: FontWeight.w600,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(30.0.r),
          child: Column(
            children: [
              CustomTextRoboto(
                text:
                    "An email with a verification code has been send to your email",
                fontWeight: FontWeight.w400,
                size: 16.spMin,
                color: AppColors.greyColor,
              ),
              SizedBox(height: 50.h),

              Pinput(controller: pinController),
              SizedBox(height: 20.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomTextRoboto(text: "Didn’t receive a code?",size:14.sp,color: AppColors.blackColor, ),
                  CustomTextRoboto(text: " Request again",size: 14.sp,color: AppColors.purpleColor,),
                ],

              ),
              SizedBox(height: 20.h,),
              CustomBottom(
                text: "Verify Email",
                textColor: true,
                showGoogleIcon: false, onClick: (){
                Get.toNamed(AppRoutes.create_new_password);
              },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
