import 'package:emilyklint/core/global_widget/custom_bottom.dart';
import 'package:emilyklint/core/global_widget/custom_container.dart';
import 'package:emilyklint/core/global_widget/custom_text_roboto.dart';
import 'package:emilyklint/core/global_widget/custom_textfield.dart';
import 'package:emilyklint/core/utils/app_colors.dart';
import 'package:emilyklint/core/utils/assetpaths.dart';
import 'package:emilyklint/feature/auth/controller/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/route/route.dart';

class SignIn_Screen extends StatelessWidget {
  SignIn_Screen({super.key});
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();

    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        leading: Icon(Icons.arrow_back),

        centerTitle: true,
        title: CustomTextRoboto(text: "Sign In", color: AppColors.blackColor),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(16.0.r),
            child: Column(
              //E-mail
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomTextRoboto(
                  text: "E-mail",
                  fontWeight: FontWeight.w500,

                  size: 18.spMin,
                  color: AppColors.blackColor,
                ),
                SizedBox(height: 5.h),
                CustomTextfield(
                  controller: authController.emailC,
                  hintText: "Enter your mail address",
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'E-mail is required';
                    }
                    final emailRegex = RegExp(
                      r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$',
                    );
                    if (!emailRegex.hasMatch(value.trim())) {
                      return 'Enter a valid email';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20.h),
                CustomTextRoboto(
                  text: "Password",
                  fontWeight: FontWeight.w500,
                  size: 18.spMin,
                  color: AppColors.blackColor,
                ),
                SizedBox(height: 5.h),
                CustomTextfield(
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Password is required';
                    }
                    if (value.length < 6) {
                      return 'Password must be at least 6 characters';
                    }
                    return null;
                  },
                  controller: authController.passwordC,

                  hintText: "********",
                ),
                SizedBox(height: 30.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Transform.scale(
                      scale: 1.6,
                      child: Checkbox(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4.r),
                        ),
                        checkColor: AppColors.purpleColor,
                        activeColor: AppColors.purpleColor.withOpacity(0.2),
                        value: true,
                        onChanged: (value) {},
                      ),
                    ),

                    InkWell(
                      onTap: (){
                        Get.toNamed(AppRoutes.resetpassword);
                      },
                      child: CustomTextRoboto(
                        text: "Forgot Password?",
                        color: AppColors.purpleColor,
                        size: 14.spMin,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 30.h),

                CustomBottom(
                  text: "Sign In",
                  textColor: true,
                  showGoogleIcon: false,
                  onClick: () {
                    Get.toNamed(AppRoutes.home_screen);


                    if (_formKey.currentState!.validate()) {
                      debugPrint(
                        "E-mail:${authController.emailC.text}, pass:${authController.passwordC.text}",


                      );
                    }
                  },
                ),
                SizedBox(height: 20.h),
                Center(
                  child: CustomTextRoboto(
                    text: "Or Sign In with",
                    color: AppColors.blackColor,
                    size: 14.spMin,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 20.h),

                CustomBottom(
                  text: "Sign In with Google",
                  textColor: false,
                  isBorer: true,
                  showGoogleIcon: true,
                  onClick: () {},
                ),
                SizedBox(height: 220.h),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        CustomTextRoboto(
                          text: "Don’t have an account?",
                          fontWeight: FontWeight.w500,
                          size: 14.spMin,
                        ),
                        InkWell(
                          onTap: () {
                            Get.offAllNamed(AppRoutes.signup);
                          },
                          child: CustomTextRoboto(
                            text: "Sign Up",
                            color: AppColors.purpleColor,
                            size: 14.spMin,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
