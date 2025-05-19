import 'package:emilyklint/core/utils/assetpaths.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../utils/app_colors.dart';

class UseableCard extends StatelessWidget {
  final Image image;
 UseableCard({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 132.3.w,   // or a fixed double like 300
      height: 157.93.h,  // or a fixed double like 180
      child: Card(
        color: AppColors.CardWhiteColor,
        elevation: 5,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(6.61.r),
          side: BorderSide(
            color: const Color(0xFFB9CCFF), // light‑blue outline
            width: 2.r,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(16.0.r),
          child:image
        ),
      ),
    );
  }
}
