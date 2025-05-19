import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../core/global_widget/custom_card.dart';
import '../../../../core/global_widget/custom_text_roboto.dart';
import '../../../../core/route/route.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/assetpaths.dart';

class HomeScreen2 extends StatelessWidget {
  const HomeScreen2({super.key});

  @override
  Widget build(BuildContext context) {
    final List data = [
      {'serial': 'A', 'value': 'Virgo'},
      {'serial': 'B', 'value': 'Leo'},
      {'serial': 'C', 'value': 'Gemini'},
      {'serial': 'D', 'value': 'Aquarius'},
    ];
    return Scaffold(
      appBar: AppBar(
        title: Image.asset(AssetPath.frame),
        leading: InkWell(
          onTap: () {
            Get.offAllNamed(AppRoutes.home_screen);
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
                    text: "What Which zodiac sign is represented by the Twins?",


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

                        Get.toNamed(AppRoutes.home_screen3,);
                        print("shraboni");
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
