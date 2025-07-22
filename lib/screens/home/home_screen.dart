import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get_storage/get_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/config/app_routes.dart';
import 'package:transplusconnect/core/config/providers.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/utils/app_constants.dart';
import 'package:transplusconnect/core/utils/app_func.dart';
import 'package:transplusconnect/core/widgets/app_button.dart';
import 'package:transplusconnect/core/widgets/app_text.dart';
import 'package:transplusconnect/core/widgets/circula_app_bar_botton.dart';
import 'package:transplusconnect/gen/assets.gen.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';
import 'package:transplusconnect/screens/home/deliveries_actives_temp_page.dart';

import '../../core/models/address_model.dart';
import '../../core/utils/map_service.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {

  AddressModel? addressModel;

  Future<void> _getCurrentLocation() async {

   // Loading.show("En cours ...");
    Position? p = await MapService.getCurrentPosition();


    if(p!=null){
      List<Placemark> placeMark = await placemarkFromCoordinates(p.latitude, p.longitude);
      String placeInfo = "${placeMark[0].name} ${placeMark[0].locality} ${placeMark[0].subLocality} ${placeMark[0].street}";

      logd("route description : $placeInfo  $p");

      setState(() {
        addressModel = AddressModel(
          lat: p.latitude,
          lng: p.longitude,
          address: placeInfo,
        );
      });


    }
 //   Loading.dismiss();
  }


  @override
  void initState() {
    _getCurrentLocation();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    final user = ref.watch(userStateNotifier);

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 5.w),
        child:user !=null? Column(
          children: [
            // My custom App Bar
            Padding(
              padding: EdgeInsets.symmetric(vertical: 2.h),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppText(
                          appLocalizations.helloUser(user.firstName),
                          color: AppColors.black400,
                          weight: FontWeight.w600,
                          size: 14,
                        ),
                        AppText(
                          addressModel != null
                              ? addressModel!.address
                              : "En attente de localisation...",
                          color: AppColors.orange700,
                          weight: FontWeight.w600,
                          size: 16,
                        ),
                      ],
                    ),
                  ),

                  CircularAppBarBotton(
                    iconSvg: Assets.svgs.notification,
                    onTap: () {
                      context.go(AppRoute.notifications);
                    },
                  ),
                ],
              ),
            ),

            // body
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // container white
                    Container(
                      height: 150,
                      margin: EdgeInsets.only(top: 10, bottom: 40),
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
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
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
                                      backgroundColor: AppColors.orange700,
                                      onPressed: () {
                                        logd(GetStorage().read(AppConstants.ACCESSTOKEN));
                                      },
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

                    // button
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildCircularButtonText(

                          onTap: () {
                            context.go(AppRoute.createOrder);

                          },
                          icon: Assets.svgs.more,
                          title: appLocalizations.newOrder,
                        ),
                        _buildCircularButtonText(
                          icon: Assets.svgs.pack,
                          title: appLocalizations.followWare,
                          onTap: (){
                            logd(GetStorage().read(AppConstants.ACCESSTOKEN));
                          }
                        ),
                      ],
                    ),

                    // Deliveries actives
                    Padding(
                      padding: const EdgeInsets.only(top: 30, bottom: 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AppText(
                                appLocalizations.deliveriesActives,
                                weight: FontWeight.w600,
                                size: 20,
                              ),
                              AppText(
                                'Dernières mise à jour il y a 1 min',
                                weight: FontWeight.w400,
                                size: 14,
                              ),
                            ],
                          ),

                          TextButton(
                            onPressed: () {
                              context.go(AppRoute.tempRoute);
                            },
                            child: AppText(
                              appLocalizations.seeAll,
                              color: AppColors.orange700,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 50.h,
                      width: 100.w,
                      child:DeliveriesActivesTempPage() ,
                    ),


                    //bottom padding
                    SizedBox(height: 77),
                  ],
                ),
              ),
            ),
          ],
        ):Center(child: CircularProgressIndicator(),),
      ),
    );
  }

  Widget _buildCircularButtonText({
    required SvgGenImage icon,
    required String title,
    void Function()? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            margin: EdgeInsets.only(bottom: 10),
            height: 60,
            width: 60,
            decoration: BoxDecoration(
              color: AppColors.orange50,
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: AppColors.orange700),
            ),
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: icon.svg(),
            ),
          ),
          AppText(
            title,
            weight: FontWeight.w700,
            size: 13,
            color: AppColors.black500,
          ),
        ],
      ),
    );
  }
}
