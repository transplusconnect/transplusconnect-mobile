import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/widgets/app_text.dart';
import 'package:transplusconnect/gen/assets.gen.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';
import 'package:transplusconnect/screens/onboarding/widgets/slide_widget.dart';
import 'package:transplusconnect/screens/role-choosing/choose_role.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.black50,
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              /*image: DecorationImage(
                image: Assets.images.image1.provider(),
                fit: BoxFit.cover,
              ),*/
            ),
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.black50,
                /*gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.black50,
                    AppColors.white50.withAlpha(0),
                    AppColors.grey500.withAlpha(180),
                    AppColors.grey500,
                  ],
                ),*/
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 5.h),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Image.asset(
                      "assets/images/car_with_screens.png",
                      width: double.maxFinite,
                    ),
                    SizedBox(height: 2.h),
                    AppText(
                      isDriver
                          ? appLocalizations.beginTitleDriver
                          : appLocalizations.beginTitle,
                      size: 40,
                      weight: FontWeight.w700,
                      color: AppColors.black500,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 15, top: 10),
                      child: AppText(
                        isDriver
                            ? appLocalizations.beginSubTitleDriver
                            : appLocalizations.beginSubTitle,
                        size: 16,
                        weight: FontWeight.w600,
                        color: AppColors.black500,
                      ),
                    ),
                    SlideButton(),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            top: 6.h,
            left: 6.w,
            child: Assets.icons.logoOrange.image(height: 60, width: 60),
          ),
        ],
      ),
    );
  }
}
