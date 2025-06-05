import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get_storage/get_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/config/app_routes.dart';
import 'package:transplusconnect/core/config/providers.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/widgets/app_button.dart';
import 'package:transplusconnect/core/widgets/app_text.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';
import 'package:transplusconnect/screens/role-choosing/choose_role.dart';

import '../../core/widgets/circula_app_bar_botton.dart';
import '../../gen/assets.gen.dart';

class ProfilePage extends ConsumerStatefulWidget {
  const ProfilePage({super.key});

  @override
  ConsumerState<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends ConsumerState<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    bool accountVerified = Random.secure().nextBool();
    final userModel = ref.watch(userStateNotifier);
    // accountVerified = userModel != null && userModel.verified;

    return Scaffold(
      backgroundColor: AppColors.white500,
      appBar: AppBar(
        title: AppText(
          AppLocalizations.of(context)!.profile,
          size: 20,
          weight: FontWeight.w600,
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: CircularAppBarBotton(
              iconSvg: Assets.svgs.notification,
              onTap: () {
                context.go(AppRoute.notifications);
              },
            ),
          ),
        ],
      ),
      body:
          userModel == null
              ? const Center(child: CircularProgressIndicator())
              : SafeArea(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 5.w,
                    vertical: 3.h,
                  ).copyWith(top: 0),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        // Email
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Row(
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
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        AppText(
                                          "${userModel.firstName} ${userModel.lastName}",
                                          weight: FontWeight.bold,
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 1,
                                          size: 14,
                                        ),
                                        AppText(
                                          userModel.email,
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 1,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            AppButton(
                              onPressed: () {
                                context.go(AppRoute.userInfos);
                              },
                              backgroundColor: AppColors.white50,
                              borderColor: AppColors.orange700,
                              width: 80,
                              height: 35,
                              child: AppText(
                                AppLocalizations.of(context)!.edit,
                                color: AppColors.orange700,
                                size: 11,
                                weight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),

                        if (!isDriver)
                          Container(
                            height: 150,
                            margin: EdgeInsets.only(top: 10),
                            decoration: BoxDecoration(
                              color: AppColors.white50,
                              border: Border.all(color: AppColors.black50),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 12,
                                    ),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        AppText(
                                          appLocalizations.appSlogan,
                                          weight: FontWeight.w700,
                                          size: 13,
                                        ),

                                        //
                                        Padding(
                                          padding: EdgeInsets.only(
                                            top: 10,
                                            bottom: 8,
                                          ),
                                          child: AppText(
                                            appLocalizations.promoStarter(30),
                                            size: 9,
                                          ),
                                        ),

                                        //
                                        SizedBox(
                                          height: 30,
                                          width: 90,
                                          child: AppButton(
                                            backgroundColor:
                                                AppColors.orange700,
                                            onPressed: () {},
                                            child: AppText(
                                              appLocalizations.get,
                                              color: AppColors.white50,
                                              weight: FontWeight.w700,
                                              size: 11,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 2,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      image: DecorationImage(
                                        image: Assets.images.boxes.provider(),
                                        fit: BoxFit.cover,
                                        alignment: Alignment.centerLeft,
                                      ),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                        if (isDriver)
                          Container(
                            height: 150,
                            margin: EdgeInsets.only(top: 10),
                            decoration: BoxDecoration(
                              color: AppColors.white50,
                              border: Border.all(color: AppColors.black50),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 12,
                                    ),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        if (!accountVerified)
                                          AppText(
                                            appLocalizations.accountPending,
                                            weight: FontWeight.w700,
                                            size: 13,
                                          ),
                                        if (accountVerified)
                                          AppText('240 €', size: 52),

                                        //
                                        Padding(
                                          padding: EdgeInsets.only(
                                            top: 10,
                                            bottom: 8,
                                          ),
                                          child: AppText(
                                            accountVerified
                                                ? appLocalizations.weekGain
                                                : appLocalizations
                                                    .accountPendingMsg,
                                            size: 9,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 2,
                                  child: Stack(
                                    alignment: Alignment.topRight,
                                    children: [
                                      Positioned(
                                        left: 40,
                                        child:
                                            Assets.svgs.profileContainerIcon
                                                .svg(),
                                      ),
                                      Positioned(
                                        top: 0,
                                        left: 80,
                                        child: Assets.images.searchTool.image(
                                          height: 100,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),

                        SizedBox(height: 2.h),

                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          onTap: () {
                            context.go(AppRoute.userInfos);
                          },
                          leading: Assets.svgs.profile.svg(),
                          title: AppText(
                            appLocalizations.user_info,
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
                          leading: Assets.svgs.carIcon.svg(),
                          title: AppText(
                            appLocalizations.myOrders,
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
                          onTap: () {
                            context.go(AppRoute.payment);
                          },
                          contentPadding: EdgeInsets.zero,
                          leading: Assets.svgs.portefolio.svg(),
                          title: AppText(
                            appLocalizations.payment,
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
                            appLocalizations.myNotifications,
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
                            appLocalizations.support,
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
                            appLocalizations.privacyPolicy,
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

                        Padding(
                          padding: const EdgeInsets.only(top: 15, bottom: 100),
                          child: ListTile(
                            onTap: () {
                              showDialog(
                                context: context,
                                builder:
                                    (context) => AlertDialog(
                                      title: AppText(
                                        appLocalizations.logout,
                                        size: 18,
                                        weight: FontWeight.bold,
                                      ),
                                      content: AppText(
                                        appLocalizations.logoutMsg,
                                      ),
                                      actions: [
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            bottom: 10,
                                          ),
                                          child: AppButton(
                                            onPressed: () {
                                              context.pop();
                                            },
                                            title: (appLocalizations.cancel),
                                          ),
                                        ),
                                        AppButton(
                                          onPressed: () async {
                                            await GetStorage().erase();
                                            if (context.mounted) {
                                              context.pop();
                                              context.go(AppRoute.login);
                                            }
                                          },
                                          title:
                                              (appLocalizations.disconnexion),
                                        ),
                                      ],
                                    ),
                              );
                            },
                            contentPadding: EdgeInsets.zero,
                            leading: Assets.svgs.logout.svg(),
                            title: AppText(
                              appLocalizations.logout,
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
                        ),
                      ],
                    ),
                  ),
                ),
              ),
    );
  }
}
