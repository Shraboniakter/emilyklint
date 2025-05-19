import 'package:emilyklint/core/global_widget/custom_text_roboto.dart';
import 'package:emilyklint/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomCard extends StatelessWidget {
  final String letter;
  final String label;
  final double? width;
  final double? height;
  final bool? isBorderColor;
  final bool? isCardColor;
  final Function onClick;
  const CustomCard({
    super.key,
    required this.letter,
    required this.label,
    this.width,
    this.height,
    this.isBorderColor,
    this.isCardColor, required this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        onClick();
      },
      child: Card(
        color: AppColors.CardWhiteColor,
        elevation: 5.r,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
          side: BorderSide(
            color: const Color(0xFFB9CCFF), // light‑blue outline
            width: 1.r,
          ),
        ),
        margin: EdgeInsets.zero, // keeps tight to width/height you set
        child: SizedBox(
          width: 400.w,
          height: 56.h,
          child: Row(
            children: [
              // Left cell (“A”)
              Expanded(
                flex: 1,
                child: Center(
                  child: CustomTextRoboto(
                    text: letter,
                    size: 14.spMin,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              // Vertical divider
              Container(
                width: 2.r,
                height: double.infinity,
                color: const Color(0xFFB9CCFF),
              ),
              SizedBox(width: 10),

              // Right cell (“Taurus”)
              Expanded(
                flex: 3,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Center(
                      child: CustomTextRoboto(
                        text: label,
                        size: 14.spMin,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
