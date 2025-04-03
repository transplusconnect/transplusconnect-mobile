import 'package:flutter/material.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/gen/assets.gen.dart';

class CircularAppBarBotton extends StatelessWidget {
  const CircularAppBarBotton({
    super.key,
    this.iconSvg,
    this.icon = Icons.arrow_back,
    this.onTap,
  });
  final SvgGenImage? iconSvg;
  final IconData icon;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 50,
        width: 50,
        decoration: BoxDecoration(
          color: AppColors.orange50,
          borderRadius: BorderRadius.circular(25),
          border: Border.all(color: AppColors.orange100),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: iconSvg != null ? iconSvg!.svg() : Icon(icon),
        ),
      ),
    );
  }
}
