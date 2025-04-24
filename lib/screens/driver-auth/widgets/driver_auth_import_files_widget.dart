import 'package:flutter/material.dart';
import 'package:mobkit_dashed_border/mobkit_dashed_border.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/widgets/app_text.dart';
import 'package:transplusconnect/gen/assets.gen.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';

class DriverAuthImportFilesWidget extends StatelessWidget {
  const DriverAuthImportFilesWidget({
    super.key,
    this.onPressed,
    required this.title,
    required this.subTitle,
    this.isImages = false,
  });
  final void Function()? onPressed;
  final String title;
  final String subTitle;
  final bool isImages;

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 25, bottom: 5),
          child: Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 16,
              color: AppColors.black500,
            ),
            textAlign: TextAlign.center,
          ),
        ),

        Text(
          subTitle,
          style: TextStyle(fontSize: 14, color: AppColors.black500),
          textAlign: TextAlign.center,
        ),

        Container(
          width: 100.w,
          margin: EdgeInsets.symmetric(vertical: 15),
          padding: EdgeInsets.symmetric(vertical: 15),
          decoration: BoxDecoration(
            color: AppColors.white50,
            border: DashedBorder.fromBorderSide(
              side: BorderSide(color: AppColors.orange700, width: 2),
              dashLength: 5,
            ),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            children: [
              Container(
                height: 100,
                width: 100,
                decoration: BoxDecoration(
                  color: AppColors.orange50,
                  shape: BoxShape.circle,
                  image: DecorationImage(image: Assets.images.files.provider()),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 15, top: 20),
                child: Text(
                  isImages
                      ? appLocalizations.importImagesHere
                      : appLocalizations.importFilesHere,
                  style: TextStyle(fontSize: 14, color: AppColors.black400),
                ),
              ),
              SizedBox(
                height: 29,
                child: ElevatedButton(
                  onPressed: onPressed,
                  style: ElevatedButton.styleFrom(
                    elevation: 1,
                    backgroundColor: AppColors.orange700,
                    shape: RoundedRectangleBorder(
                      side: BorderSide.none,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: AppText(
                    appLocalizations.getFiles,
                    color: AppColors.white50,
                    size: 11,
                    weight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
