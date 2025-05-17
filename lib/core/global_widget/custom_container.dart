import 'package:emilyklint/core/utils/app_colors.dart';
import 'package:flutter/material.dart';

class CustomContainer extends StatelessWidget {
    final Color? color;




  const CustomContainer({super.key, this.color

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
