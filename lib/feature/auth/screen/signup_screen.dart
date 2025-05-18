import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/global_widget/custom_bottom.dart';
import '../../../core/global_widget/custom_text_roboto.dart';
import '../../../core/global_widget/custom_textfield.dart';
import '../../../core/route/route.dart';
import '../../../core/utils/app_colors.dart';

class Signup extends StatelessWidget {
  const Signup({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading:  InkWell(
          onTap: (){
            Get.offAllNamed(AppRoutes.signin);
          },
            child: Icon(Icons.arrow_back)),
        centerTitle: true,
        title: CustomTextRoboto(text: "Sign Up", color: AppColors.blackColor),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomTextRoboto(
                  text: "Name",
                  fontWeight: FontWeight.w500,

                  size: 18.sp,
                  color: AppColors.blackColor,
                ),
                SizedBox(height: 5),
                CustomTextfield(hintText: "Enter your name"),
                SizedBox(height: 20),
                CustomTextRoboto(
                  text: "E-mail",
                  fontWeight: FontWeight.w500,

                  size: 18.sp,
                  color: AppColors.blackColor,
                ),
                SizedBox(height: 5),
                CustomTextfield(hintText: "Enter your mail address"),
                SizedBox(height: 20),
                CustomTextRoboto(
                  text: "Password",
                  fontWeight: FontWeight.w500,
                  size: 18.sp,
                  color: AppColors.blackColor,
                ),
                SizedBox(height: 5),
                CustomTextfield(hintText: "********"),
                SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Transform.scale(
                      scale: 1.6,
                      child: Checkbox(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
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
                        size: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 30),

                CustomBottom(
                  text: "Sign Up",
                  textColor: true,
                  showGoogleIcon: false, onClick: (){},
                ),
                SizedBox(height: 20),
                Center(
                  child: CustomTextRoboto(
                    text: "Or Sign Up with",
                    color: AppColors.blackColor,
                    size: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 20),

                CustomBottom(
                  text: "Sign Up with Google",
                  textColor: false,
                  isBorer: true,
                  showGoogleIcon: true, onClick: (){},
                ),
                SizedBox(height: 130.h),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        CustomTextRoboto(
                          text: "Already have an account?",
                          fontWeight: FontWeight.w500,
                          size: 14.sp,
                        ),
                        InkWell(
                          onTap: (){
                            Get.back();
                          },
                          child: CustomTextRoboto(
                            text: "Sign In",
                            color: AppColors.purpleColor,
                            size: 14.sp,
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
