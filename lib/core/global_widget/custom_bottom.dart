import 'package:emilyklint/core/global_widget/custom_text_roboto.dart';
import 'package:emilyklint/core/utils/app_colors.dart';
import 'package:flutter/material.dart';

class CustomBottom extends StatelessWidget {
  final String text;
  final Color? backgroundColor;
  final Color? textColor;





  const CustomBottom({super.key,
    required this.text,
    this.backgroundColor,
    this.textColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 400,
      height: 48,
      child: Center(child: CustomTextRoboto(text:text,
        size: 14,
        fontWeight: FontWeight.w500,)),
          decoration:BoxDecoration(
          borderRadius: BorderRadius.circular(10),
            color: backgroundColor ?? AppColors.purpleColor

      ) ,





    );
  }
}
