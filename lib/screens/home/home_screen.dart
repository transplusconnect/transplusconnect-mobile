import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get_storage/get_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/apiService/parser_result.dart';
import 'package:transplusconnect/core/config/app_routes.dart';
import 'package:transplusconnect/core/config/providers.dart';
import 'package:transplusconnect/core/models/promotion_model.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/utils/app_func.dart';
import 'package:transplusconnect/core/widgets/app_text.dart';
import 'package:transplusconnect/core/widgets/circula_app_bar_botton.dart';
import 'package:transplusconnect/gen/assets.gen.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';
import 'package:transplusconnect/screens/home/deliveries_actives_temp_page.dart';
import 'package:transplusconnect/screens/home/widgets/promotion_card.dart';

import '../../core/models/address_model.dart';
import '../../core/utils/app_constants.dart';
import '../../core/utils/loading.dart';
import '../../core/utils/map_service.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {

  AddressModel? addressModel;
  List<Promotion> promotions = [];
  bool loading = false;
  final PageController _promotionsPageController = PageController();
  int _currentPage  = 0;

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

  void getAvailablePromotions () async{
    setState(() {
      loading = true;
    });
    final promotion = ref.read(promotionController);

    FetchData f = await promotion.fetchAvailablePromotions();

    setState(() {
      loading = false;
    });
    if (f.data != null) {
      promotions = promotionFromJson(jsonEncode(f.data['data']));
    } else {
      if (!mounted) return;
      Loading.toast(text: AppLocalizations.of(context)!.errorOccurred,
          isAlert: true,
          isSuccess: false);
    }
  }

  @override
  void initState() {
    _getCurrentLocation();
    getAvailablePromotions();
    _promotionsPageController.addListener((){
      final newPage = _promotionsPageController.page?.round()??0;
      if(_currentPage!=newPage){
        _currentPage = newPage;
      }
    });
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
                              : appLocalizations.awaitingLocation,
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
                    loading? Center(child: CircularProgressIndicator(),) :Stack(
                      children: [
                        SizedBox(
                          height: 27.h,
                          child: PageView(
                            scrollDirection: Axis.horizontal,
                            controller: _promotionsPageController,
                            children: [
                              ...promotions.map((promotion)=>PromotionCard(promotion: promotion))
                            ],
                          ),
                        ),
                        Positioned(
                          bottom: 6.h,
                          right: 40.w,
                          child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            promotions.length,
                                (index) => AnimatedContainer(
                              duration: Duration(milliseconds: 300),
                              margin: EdgeInsets.symmetric(horizontal: 4),
                              width: _currentPage == index ? 12 : 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: _currentPage == index ? AppColors.orange600: Colors.grey,
                                borderRadius: BorderRadius.circular(100),
                              ),
                            ),
                          ),
                        ),)
                      ],),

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
                            ref.read(pageStateProvider.notifier).state = 1;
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
                                appLocalizations.lastUpdate("1min"),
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
                      child:DeliveriesActivesTempPage(onMainPage: true,) ,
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
