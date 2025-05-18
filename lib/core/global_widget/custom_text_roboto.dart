import 'package:emilyklint/core/utils/assetpaths.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomTextRoboto extends StatelessWidget {
  final String text;
  final Color? color;
  final double? size;
  final TextAlign? textAlign;
  final FontWeight? fontWeight;


  const CustomTextRoboto({
    super.key,
    required this.text,
    this.size,
    this.color,
    this.textAlign,
    this.fontWeight,

  });

  @override
  Widget build(BuildContext context) {
    return Text(

      text,
      style: GoogleFonts.roboto(
        color: color,
        fontWeight: fontWeight,
        fontSize: size,

      ),
    );
  }
}
