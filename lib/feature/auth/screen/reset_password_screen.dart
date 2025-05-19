import 'package:emilyklint/core/global_widget/custom_text_roboto.dart';
import 'package:emilyklint/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/global_widget/custom_bottom.dart';
import '../../../core/global_widget/custom_textfield.dart';
import '../../../core/route/route.dart';

class ResetPassword extends StatelessWidget {
  const ResetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: InkWell(
          onTap: (){
            Get.offAllNamed(AppRoutes.signup);
          },
            child: Icon(Icons.arrow_back)),
        centerTitle: true,
        title: CustomTextRoboto(
          text: "Reset Password",
          color: AppColors.blackColor,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding:  EdgeInsets.all(16.0.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomTextRoboto(
                text: "Reset Password",
                color: AppColors.blackColor,
                fontWeight: FontWeight.w500,
                size: 18.spMin,
              ),
              SizedBox(height: 10.h),
              CustomTextRoboto(
                text:
                    "Enter the email associated with "
                    "your account and we’ll send an email with instructions to "
                    "reset your password.",
                size: 16.spMin,
                color: AppColors.greyColor,
              ),
              SizedBox(height: 30.h),
              CustomTextRoboto(
                text: "E-mail",
                fontWeight: FontWeight.w500,

                size: 18.spMin,
                color: AppColors.blackColor,
              ),
              SizedBox(height: 10.h),
              CustomTextfield(hintText: "Enter your mail address"),
              SizedBox(height: 50.h),
              CustomBottom(
                text: "Send Code",
                textColor: true,
                showGoogleIcon: false,
                onClick: () {
              Get.toNamed(AppRoutes.verify);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
