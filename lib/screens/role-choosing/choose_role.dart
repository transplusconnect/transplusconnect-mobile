import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/config/app_routes.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/widgets/app_text.dart';
import 'package:transplusconnect/gen/assets.gen.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';

bool isDriver = false;

class ChooseRoleScreen extends StatefulWidget {
  const ChooseRoleScreen({super.key});

  @override
  State<ChooseRoleScreen> createState() => _ChooseRoleScreenState();
}

class _ChooseRoleScreenState extends State<ChooseRoleScreen> {
  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;

    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          height: 100.h,
          width: 100.w,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColors.white200, Color(0xffFFF1E6)],
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 4.h),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Assets.icons.logoOrange.image(height: 100, width: 100),
                  SizedBox(
                    height: 150,
                    width: double.maxFinite,
                    child: Stack(
                      children: [
                        Container(
                          height: 150,
                          width: 150,
                          margin: EdgeInsets.only(left: 5.w + 20),
                          padding: EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: AppColors.orange100,
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: Container(
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: Assets.images.customerImage.provider(),
                                fit: BoxFit.cover,
                              ),
                              borderRadius: BorderRadius.circular(100),
                            ),
                          ),
                        ),

                        Positioned(
                          left: 40.w,
                          //right: ,
                          child: Container(
                            height: 150,
                            width: 150,
                            padding: EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              gradient: RadialGradient(
                                radius: 1,
                                center: Alignment.bottomRight,
                                colors: [Color(0xffFEFEFE), Color(0xffFFBF8A)],
                              ),
                              borderRadius: BorderRadius.circular(100),
                            ),
                            child: Container(
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: Assets.images.driverImage.provider(),
                                  fit: BoxFit.cover,
                                ),
                                borderRadius: BorderRadius.circular(100),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(
                    height: 278,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        AppText(
                          appLocalizations.selectRole,
                          weight: FontWeight.bold,
                        ),
                        SizedBox(height: 5),

                        // Customer
                        GestureDetector(
                          onTap: () {
                            isDriver = false;
                            context.go(AppRoute.onBoarding);
                          },
                          child: Container(
                            // height:96 ,
                            width: double.maxFinite,
                            padding: EdgeInsets.symmetric(
                              horizontal: 2.w,
                              vertical: 1.h,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: AppColors.white50,
                              border: Border.all(
                                width: 1,
                                color: AppColors.orange100,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  blurRadius: 12,
                                  spreadRadius: 0,
                                  color: const Color(0xffB55200).withAlpha(1),
                                  offset: Offset(4, 4),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Container(
                                  height: 60,
                                  width: 60,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image:
                                          Assets.images.placeholder.provider(),
                                    ),
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                ),
                                SizedBox(width: 2.w),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,

                                    children: [
                                      AppText(
                                        appLocalizations.client,
                                        size: 16,
                                        color: AppColors.orange700,
                                        weight: FontWeight.bold,
                                      ),
                                      AppText(
                                        appLocalizations.clientRoleMsg,
                                        size: 14,
                                      ),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 5),
                                  child: SizedBox(
                                    height: 16,
                                    width: 16,
                                    child: IconButton(
                                      style: IconButton.styleFrom(
                                        padding: EdgeInsets.zero,
                                      ),
                                      onPressed: () {},
                                      icon: Icon(
                                        Icons.arrow_forward_ios_sharp,
                                        color: AppColors.orange700,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        // Driver
                        GestureDetector(
                          onTap: () {
                            isDriver = true;
                            context.go(AppRoute.onBoarding);
                          },
                          child: Container(
                            // height:96 ,
                            width: double.maxFinite,
                            padding: EdgeInsets.symmetric(
                              horizontal: 2.w,
                              vertical: 1.h,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: AppColors.white50,
                              border: Border.all(
                                width: 1,
                                color: AppColors.orange100,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  blurRadius: 12,
                                  spreadRadius: 0,
                                  color: const Color(0xffB55200).withAlpha(1),
                                  offset: Offset(4, 4),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Container(
                                  height: 60,
                                  width: 60,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image:
                                          Assets.images.placeholder.provider(),
                                    ),
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                ),
                                SizedBox(width: 2.w),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,

                                    children: [
                                      AppText(
                                        appLocalizations.drivers,
                                        color: AppColors.orange700,
                                        weight: FontWeight.bold,
                                        size: 16,
                                      ),
                                      AppText(
                                        appLocalizations.driverRoleMsg,
                                        size: 14,
                                      ),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 5),
                                  child: SizedBox(
                                    height: 16,
                                    width: 16,
                                    child: IconButton(
                                      style: IconButton.styleFrom(
                                        padding: EdgeInsets.zero,
                                      ),
                                      onPressed: () {},
                                      icon: Icon(
                                        Icons.arrow_forward_ios_sharp,
                                        color: AppColors.orange700,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
