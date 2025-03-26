import 'package:flutter/material.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
// import 'package:google_fonts/google_fonts.dart';
import 'package:transplusconnect/gen/fonts.gen.dart';

class AppText extends StatelessWidget {
  final String text;
  final TextAlign align;
  final double size;
  final FontWeight weight;
  final Color? color;
  final bool isNormal;
  final int maxLines;
  final TextDecoration decoration;
  final TextOverflow overflow;
  final bool textPolice;

  const AppText(
    this.text, {
    super.key,
    this.align = TextAlign.start,
    this.size = 15,
    this.isNormal = true,
    this.weight = FontWeight.normal,
    this.maxLines = 50,
    this.overflow = TextOverflow.visible,
    this.decoration = TextDecoration.none,
    this.color,
    this.textPolice = false,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: align,
      overflow: overflow,
      maxLines: maxLines,
      style: TextStyle(
        fontFamily: FontFamily.figtree,
        color: color ?? AppColors.black500,
        fontSize: size,
        decoration: decoration,
        fontWeight: weight,
        decorationColor: color,
        textBaseline: TextBaseline.alphabetic,
      ),
      // style: GoogleFonts.figtree(
      //   color: color,
      //   fontSize: size,
      //   decoration: decoration,
      //   fontWeight: weight,
      //   decorationColor: color,
      //   textBaseline: TextBaseline.alphabetic,
      // ),
    );
  }
}
