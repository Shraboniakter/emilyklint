import 'package:emilyklint/core/global_widget/custom_bottom.dart';
import 'package:emilyklint/core/global_widget/custom_container.dart';
import 'package:emilyklint/core/global_widget/custom_text_roboto.dart';
import 'package:emilyklint/core/global_widget/custom_textfield.dart';
import 'package:emilyklint/core/utils/app_colors.dart';
import 'package:emilyklint/core/utils/assetpaths.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class SignIn_Screen extends StatelessWidget {
  const SignIn_Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.arrow_back),
        centerTitle: true,
        title: CustomTextRoboto(text: "Sign In",color: AppColors.blackColor,)),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              CustomTextRoboto(text: "E-mail",
                fontWeight: FontWeight.w500,

                size: 18.sp,color: AppColors.blackColor,),
              SizedBox(height: 5,),
              CustomTextfield(
                hintText: "Enter your mail address",

              ),
                SizedBox(height: 20,),
                CustomTextRoboto(text: "Password",
                  fontWeight: FontWeight.w500,
                  size: 18.sp,color: AppColors.blackColor,),
                SizedBox(height: 5,),
                CustomTextfield(

                  hintText: "********",
                ),
                SizedBox(height: 30,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
            Transform.scale(

             scale: 1.6,
              child: Checkbox(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                checkColor: AppColors.purpleColor,
                activeColor: AppColors.purpleColor.withOpacity(0.2),
                value: true, onChanged: (value) {

              },),
            ),

                  CustomTextRoboto(text: "Forgot Password?",
                    color: AppColors.purpleColor,
                    size: 14.sp,
                    fontWeight: FontWeight.w500,

                  )
                ],),

                SizedBox(height: 30,),

                CustomBottom(text: "Sign In",
                  textColor: Colors.white,


                ),
                SizedBox(height: 20,),
                Center(child: CustomTextRoboto(text: "Or Sign Up with",
                  color: AppColors.blackColor,
                  size: 14.sp,
                  fontWeight: FontWeight.w500,)),
                SizedBox(height: 20,),

                CustomBottom(
                  text: "Sign Up with Google",
                  textColor: AppColors.blackColor,


                )


            ],),
          ),
        ),
      ),


    );
  }
}
