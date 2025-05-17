import 'package:emilyklint/core/utils/app_colors.dart';
import 'package:flutter/material.dart';

class CustomContainer extends StatelessWidget {
  final String text;
    final Color? backgroundColor;
    final Color? textColor;




  const CustomContainer({super.key,
    required this.text,
    this.backgroundColor,
    this.textColor,

  });

  @override
  Widget build(BuildContext context) {
    return Container(
   decoration:BoxDecoration(
     color: AppColors.purpleColor
   ) ,
    );
  }
}
