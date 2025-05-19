import 'package:emilyklint/core/global_widget/custom_card.dart';
import 'package:emilyklint/core/global_widget/custom_text_roboto.dart';
import 'package:emilyklint/core/utils/app_colors.dart';
import 'package:emilyklint/core/utils/assetpaths.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../core/route/route.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List data = [
      {'serial': 'A', 'value': 'Taurus'},
      {'serial': 'B', 'value': 'Aries'},
      {'serial': 'C', 'value': 'Gemini'},
      {'serial': 'D', 'value': 'Cancer'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: Image.asset(AssetPath.frame),
        leading: InkWell(
          onTap: () {
            Get.offAllNamed(AppRoutes.signin);
          },
          child: Icon(Icons.arrow_back_rounded),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.0.r),

          child: Column(
            children: [
              Center(
                child: CustomTextRoboto(
                  text: "What is the name of this symbol?",
                  size: 20.spMin,
                  fontWeight: FontWeight.w600,
                  color: AppColors.blackColor,
                ),
              ),
              SizedBox(height: 50.h),
              Image.asset(AssetPath.Layer),
              SizedBox(height: 40.h),
              ListView.separated(
                separatorBuilder: (context, index) => SizedBox(height: 20),
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: data.length,
                itemBuilder: (context, index) {
                  var item = data[index];
                  return CustomCard(
                    letter: item['serial'],
                    label: item['value'],
                    onClick: () {
                      debugPrint("==========>>hello world");
                      Get.toNamed(AppRoutes.home_screen2);
                      print("shrabon");
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
