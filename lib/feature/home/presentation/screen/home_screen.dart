import 'package:emilyklint/core/global_widget/custom_text_roboto.dart';
import 'package:emilyklint/core/utils/app_colors.dart';
import 'package:emilyklint/core/utils/assetpaths.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Image.asset(AssetPath.frame),
        leading: Icon(Icons.arrow_back_rounded),),
      body: SingleChildScrollView(
        child: Padding(
          padding:  EdgeInsets.all(16.0.r),
          child: Column(

            children: [
              Center(
                child: CustomTextRoboto(text: "What is the name of this symbol?",
                  size: 20.spMin,
                  fontWeight: FontWeight.w600,
                  color: AppColors.blackColor,
                ),
              ),
              SizedBox(height: 50.h,),
              Image.asset(AssetPath.Layer),
            ],
          ),
        ),
      )
    );
  }
}
