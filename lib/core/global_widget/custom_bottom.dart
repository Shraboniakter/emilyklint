import 'package:emilyklint/core/global_widget/custom_text_roboto.dart';
import 'package:emilyklint/core/utils/app_colors.dart';
import 'package:emilyklint/core/utils/assetpaths.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomBottom extends StatelessWidget {
  final bool? isBorer;
  final String text;
  final Color? backgroundColor;
  final bool? textColor;
  final bool showGoogleIcon;
  final Function onClick;

  const CustomBottom({
    super.key,
    required this.text,
    this.backgroundColor,
    this.textColor,
    this.isBorer,
    required this.showGoogleIcon,
    required this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        print("clicked");
        onClick();
      },
      child: Container(
        width: double.infinity,
        height: 48.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color:
              isBorer ?? false
                  ? AppColors.purpleColor.withOpacity(0.2)
                  : AppColors.purpleColor,
        ),
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (showGoogleIcon) Image.asset(AssetPath.google),
              if (showGoogleIcon) SizedBox(width: 5),
              CustomTextRoboto(
                color:
                    textColor ?? false
                        ? AppColors.whiteColor
                        : AppColors.blackColor,
                text: text,
                size: 14.sp,
                fontWeight: FontWeight.w500,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
