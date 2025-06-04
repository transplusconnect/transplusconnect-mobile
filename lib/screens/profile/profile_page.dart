import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/config/app_routes.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/widgets/app_button.dart';
import 'package:transplusconnect/core/widgets/app_text.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';

import '../../core/widgets/circula_app_bar_botton.dart';
import '../../gen/assets.gen.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white500,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 3.h),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppText(
                    AppLocalizations.of(context)!.profile,
                    size: 20,
                    weight: FontWeight.w600,
                  ),
                  CircularAppBarBotton(
                    iconSvg: Assets.svgs.notification,
                    onTap: () {
                      context.go(AppRoute.notifications);
                    },
                  ),
                ],
              ),
              SizedBox(height: 2.h),

              // Email
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(25),
                        child: Image.asset(
                          Assets.images.avatar.path,
                          height: 50,
                          width: 50,
                          fit: BoxFit.cover,
                        ),
                      ),
                      SizedBox(width: 2.w),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText(
                            "Enick Berry",
                            weight: FontWeight.bold,
                            size: 14,
                          ),
                          AppText("enickberry@gmail.com"),
                        ],
                      ),
                    ],
                  ),
                  AppButton(
                    onPressed: () {},
                    backgroundColor: AppColors.white50,
                    borderColor: AppColors.orange700,
                    width: 80,
                    height: 35,
                    child: AppText(
                      /*AppLocalizations.of(context)!.edit*/ "Editer",
                      color: AppColors.orange700,
                      size: 11,
                      weight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 2.h),

              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Assets.svgs.profile.svg(),
                title: AppText(
                  "Mes informations",
                  size: 16,
                  weight: FontWeight.w600,
                ),
                trailing: Assets.svgs.arrowRight.svg(
                  colorFilter: ColorFilter.mode(
                    AppColors.orange700,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Image.asset(
                  "assets/icons/car_icon.png",
                  width: 10,
                  height: 10,
                ),
                title: AppText(
                  "Mes commandes",
                  size: 16,
                  weight: FontWeight.w600,
                ),
                trailing: Assets.svgs.arrowRight.svg(
                  colorFilter: ColorFilter.mode(
                    AppColors.orange700,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Assets.svgs.notification.svg(),
                title: AppText(
                  "Mes notifications",
                  size: 16,
                  weight: FontWeight.w600,
                ),
                trailing: Assets.svgs.arrowRight.svg(
                  colorFilter: ColorFilter.mode(
                    AppColors.orange700,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(Icons.help_outline_rounded),
                title: AppText(
                  "Aide & assistance",
                  size: 16,
                  weight: FontWeight.w600,
                ),
                trailing: Assets.svgs.arrowRight.svg(
                  colorFilter: ColorFilter.mode(
                    AppColors.orange700,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(Icons.privacy_tip_outlined),
                title: AppText(
                  "Politiques de confidentialités",
                  size: 16,
                  weight: FontWeight.w600,
                ),
                trailing: Assets.svgs.arrowRight.svg(
                  colorFilter: ColorFilter.mode(
                    AppColors.orange700,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
