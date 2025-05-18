import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../core/global_widget/custom_bottom.dart';
import '../../../core/global_widget/custom_text_roboto.dart';
import '../../../core/global_widget/custom_textfield.dart';
import '../../../core/route/route.dart';
import '../../../core/utils/app_colors.dart';

class CreateNewPassword extends StatelessWidget {
  const CreateNewPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: InkWell(
          onTap: (){
            Get.offAllNamed(AppRoutes.verify);
          },
            child: Icon(Icons.arrow_back)),

        centerTitle: true,
        title: CustomTextRoboto(
          text: "Create New Password",
          color: AppColors.blackColor,
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomTextRoboto(
                  text:
                      "Your new password must be different from previous used passwords.",
                  fontWeight: FontWeight.w400,

                  size: 16.sp,
                  color: AppColors.greyColor,
                ),
                SizedBox(height: 20.h),

                CustomTextRoboto(
                  text: "Password",
                  fontWeight: FontWeight.w500,

                  size: 18.sp,
                  color: AppColors.blackColor,
                ),
                SizedBox(height: 5.h),
                CustomTextfield(
                  max: 1,
                  hintText: "Enter your password",
                  obscureText: true,
                  suffix: IconButton(onPressed: (){

                  }, icon: Icon(Icons.visibility_off)),
                ),
                SizedBox(height: 20.h),
                CustomTextRoboto(
                  text: "Confirm Password",
                  fontWeight: FontWeight.w500,
                  size: 18.sp,
                  color: AppColors.blackColor,
                ),
                SizedBox(height: 5.h),
                CustomTextfield(
                  hintText: "Enter your password",
                  obscureText: true,
                  max: 1,
                  suffix: IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.visibility_off),
                  ),
                ),
                SizedBox(height: 30.h),
                CustomBottom(
                  text: "Reset Password",
                  textColor: true,
                  showGoogleIcon: false,
                  onClick: () {
                    Get.toNamed(AppRoutes.password_changed);

                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
