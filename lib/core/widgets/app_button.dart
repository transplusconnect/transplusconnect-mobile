import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/widgets/app_text.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    this.child,
    this.title,
    this.backgroundColor,
    this.borderColor,
    this.shadow,
    this.height,
    this.width,
    this.loading = false,
    required this.onPressed,
  });
  final Widget? child;
  final String? title;
  final Color? backgroundColor;
  final Color? borderColor;
  final bool? shadow;
  final double? height;
  final double? width;
  final bool? loading;

  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height ?? 46,
      width: width ?? 100.w,
      child: ElevatedButton(
        onPressed: loading != null && loading == false ? onPressed : () {},
        style: ElevatedButton.styleFrom(
          elevation: shadow != null ? (shadow! ? 1 : 0) : 1,
          backgroundColor: backgroundColor ?? AppColors.orange700,
          shape: RoundedRectangleBorder(
            side:
                borderColor != null
                    ? BorderSide(width: 2, color: borderColor!)
                    : BorderSide.none,
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child:
            loading != null && loading == true
                ? Center(
                  child: SizedBox(
                    height: 30,
                    width: 30,
                    child: CircularProgressIndicator(
                      backgroundColor: AppColors.white50,
                    ),
                  ),
                )
                : child ??
                    (title != null
                        ? AppText(
                          title!,
                          color:
                              backgroundColor == Colors.white
                                  ? AppColors.orange700
                                  : AppColors.white50,
                          size: 16,
                          weight: FontWeight.w600,
                        )
                        : SizedBox()),
      ),
    );
  }
}
