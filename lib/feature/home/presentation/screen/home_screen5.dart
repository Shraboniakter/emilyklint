import 'package:emilyklint/core/global_widget/custom_bottom.dart';
import 'package:emilyklint/core/global_widget/useable_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../../core/global_widget/custom_text_roboto.dart';
import '../../../../core/route/route.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/assetpaths.dart';

class HomeScreen5 extends StatelessWidget {
  const HomeScreen5({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Image.asset(AssetPath.frame1),
        leading: InkWell(
          onTap: () {
            Get.offAllNamed(AppRoutes.home_screen4);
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
                  text: "What is the symbol for Aries?",

                  size: 20.spMin,
                  fontWeight: FontWeight.w600,
                  color: AppColors.blackColor,
                ),
              ),
              SizedBox(height: 50.h),
              GridView.builder(
                shrinkWrap: true,
                primary: false,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // two columns (change for tablets)
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                  childAspectRatio: 0.9,
                ),
                itemCount: 4,
                itemBuilder: (context, index) {
                  return UseableCard(image: Image.asset(AssetPath.image1));
                },
              ),
              SizedBox(height:40.h),
              CustomBottom(
                text: "Continue",
                showGoogleIcon: false,
                textColor: true,
                onClick: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
