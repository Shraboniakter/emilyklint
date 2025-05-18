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
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomTextRoboto(
                text: "Reset Password",
                color: AppColors.blackColor,
                fontWeight: FontWeight.w500,
                size: 18.sp,
              ),
              SizedBox(height: 10),
              CustomTextRoboto(
                text:
                    "Enter the email associated with "
                    "your account and we’ll send an email with instructions to "
                    "reset your password.",
                size: 16.sp,
                color: AppColors.greyColor,
              ),
              SizedBox(height: 30),
              CustomTextRoboto(
                text: "E-mail",
                fontWeight: FontWeight.w500,

                size: 18.sp,
                color: AppColors.blackColor,
              ),
              SizedBox(height: 10),
              CustomTextfield(hintText: "Enter your mail address"),
              SizedBox(height: 50),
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
