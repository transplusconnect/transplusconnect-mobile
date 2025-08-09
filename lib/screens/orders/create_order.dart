
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:google_places_flutter/model/prediction.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mobkit_dashed_border/mobkit_dashed_border.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/apiService/parser_result.dart';
import 'package:transplusconnect/core/config/app_routes.dart';
import 'package:transplusconnect/core/config/providers.dart';
import 'package:transplusconnect/core/controllers/promotion_controller.dart';
import 'package:transplusconnect/core/models/address_model.dart';
import 'package:transplusconnect/core/models/create_order_model.dart';
import 'package:transplusconnect/core/models/nature_model.dart';
import 'package:transplusconnect/core/models/promotion_model.dart';
import 'package:transplusconnect/core/models/user_model.dart';
import 'package:transplusconnect/core/utils/app_constants.dart';
import 'package:transplusconnect/core/utils/app_func.dart';
import 'package:transplusconnect/core/widgets/app_button.dart';
import 'package:transplusconnect/core/widgets/app_text.dart';
import 'package:transplusconnect/gen/assets.gen.dart';
import 'package:transplusconnect/gen/fonts.gen.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';

import '../../core/config/payment_config.dart';
import '../../core/utils/app_color.dart';
import '../../core/utils/loading.dart';
import '../../core/utils/map_service.dart';


class CreateOrder extends ConsumerStatefulWidget {
  const CreateOrder({super.key});

  @override
  ConsumerState<CreateOrder> createState() => _CreateOrderState();
}

class _CreateOrderState extends ConsumerState<CreateOrder> {
  late int actualStep = 1;
  late double progressValue = 0.2;
  late double formProgressTracker = 1.0;

  late PageController _pageViewController;
  int currentIndex = 0;

  final List<String> orderWeight = ['kg', 't'];
   String weighType = 'kg';

  final _orderDetailFormkey = GlobalKey<FormBuilderState>();
  String? selectOrderNature;
  bool helpToChargement = false;
  bool isReservation = false;
  DateTime ? reservationDate;

  int nbEtage = 0;
  String? category;
  String? colisType;
  List<Nature>? natures;

  GoogleMapController? _mapController ;
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _reservationDateController = TextEditingController();
  final TextEditingController _reservationTimeController = TextEditingController();
  final TextEditingController _autresController = TextEditingController();

  bool? isPromotionCodeValid;
  Promotion? appliedPromotion;


  Future<void> _getCurrentLocation() async {

    Position? p = await MapService.getCurrentPosition();


    if(p!=null){
      List<Placemark> placeMark = await placemarkFromCoordinates(p.latitude, p.longitude);
      String placeInfo = "${placeMark[0].name} ${placeMark[0].locality} ${placeMark[0].subLocality} ${placeMark[0].street}";

      logd("route description : $placeInfo  $p");
      ref.read(createOrderNotifier.notifier).setRecoveryAddress(AddressModel(address: placeInfo, lat: p.latitude, lng: p.longitude,placeId: null));

      _mapController?.animateCamera(CameraUpdate.newLatLng(LatLng(p.latitude, p.longitude)));

    }

    Loading.dismiss();
  }

  void checkAvailablePromotion(String code) async{
    final promotion = ref.read(promotionController);
    FetchData f = await promotion.checkUsability(code);

    if (f.data != null) {
     setState(() {
       isPromotionCodeValid = true;
     });
     if(f.data!=null){
       appliedPromotion = Promotion.fromJson(f.data['data']);
       logd('Promotion value:$appliedPromotion');
     }
    } else {
      setState(() {
        isPromotionCodeValid = false;
      });
    }
  }



  void handlePageChange(int newPageIndex) {
    setState(() {
      currentIndex = newPageIndex;
    });
  }

  final List<XFile> _photos = [];

  bool loading = false;


  @override
  void initState() {
    super.initState();
    _pageViewController = PageController();
    _getCurrentLocation();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      await ref.read(naturesStateNotifier.notifier).getNatures();
    });
  }

  @override
  void dispose() {
    super.dispose();
    _pageViewController.dispose();
    _mapController?.dispose();
    _descriptionController.dispose();
    _reservationDateController.dispose();
    _reservationTimeController.dispose();

  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    natures = ref.watch(naturesStateNotifier);
    final createOrder = ref.watch(createOrderNotifier);
    return Scaffold(
      backgroundColor: AppColors.white500,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 2.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 5.w),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      if(actualStep ==1){
                        context.go('/');
                      }else if(actualStep == 2) {
                        setState(() {
                          actualStep = 1;
                          progressValue = 0.2;
                        });
                        _pageViewController.jumpToPage(0);
                      } else if(actualStep == 3) {
                        setState(() {
                          actualStep = 2;
                          progressValue = 0.4;
                        });
                        _pageViewController.jumpToPage(1);
                      } else if(actualStep == 4) {
                        setState(() {
                          actualStep = 3;
                          progressValue = 0.6;
                        });
                        _pageViewController.jumpToPage(2);
                      }
                    },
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
                        child: Image.asset(
                          '${AppConstants.IMAGESBASE}arrow_back.png',
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 2.w),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppText('$actualStep/4'),
                        AppText(
                          actualStep == 1
                              ? AppLocalizations.of(context)!.stepOneTitle
                              : actualStep == 2
                              ? AppLocalizations.of(context)!.stepTwoTitle
                              : actualStep == 4
                              ? AppLocalizations.of(context)!.stepThreeTitle
                              : AppLocalizations.of(context)!.stepFourTitle,
                          color: AppColors.black400,
                          weight: FontWeight.w600,
                          size: 20,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 1.h),
            LinearProgressIndicator(
              value: progressValue,
              color: AppColors.orange700,
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
            ),

            Expanded(
              child: PageView(
                controller: _pageViewController,
                onPageChanged: handlePageChange,
                physics: NeverScrollableScrollPhysics(),
                children: [
                  // Step one page
                  Stack(
                    children: [
                      SizedBox(
                        height: 70.h,
                        width: 100.w,
                        child: createOrder.recoveryAddress == null
                            ? Center(child: CircularProgressIndicator())
                            : GoogleMap(
                          initialCameraPosition: CameraPosition(
                            target: LatLng(createOrder.recoveryAddress!.lat, createOrder.recoveryAddress!.lng),
                            zoom: 12,
                          ),
                          onMapCreated: (controller) {
                            setState(() {
                              _mapController = controller;
                            });
                          },
                          myLocationEnabled: true,
                          myLocationButtonEnabled: true,
                          polylines: createOrder.polylines,
                          markers: createOrder.markers,
                        ),
                      ),


                      /// Draggable sheet for order creation
                      Positioned(
                        bottom: 0,
                        child: SizedBox(
                          height: 78.h,
                          width: 100.w,
                          child: DraggableScrollableSheet(
                            initialChildSize: 0.6,
                            maxChildSize: 0.9,
                            minChildSize: 0.4,
                            expand: true,
                            builder: (
                              BuildContext context,
                              ScrollController scrollController,
                            ) {
                              return SizedBox.expand(
                                child: Consumer(
                                    builder: (BuildContext context, WidgetRef ref, Widget? child) {

                                      final createSheetOrder = ref.watch(createOrderNotifier);
                                      return DecoratedBox(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.only(
                                            topLeft: Radius.circular(16),
                                            topRight: Radius.circular(16),
                                          ),
                                          color: Colors.white,
                                        ),
                                        child: CustomScrollView(
                                          controller: scrollController,
                                          slivers: [
                                            SliverToBoxAdapter(
                                              child: Padding(
                                                padding: EdgeInsets.symmetric(
                                                  vertical: 2.h,
                                                  horizontal: 5.w,
                                                ),
                                                child: Column(
                                                  children: [
                                                    Container(
                                                      height: 4,
                                                      width: 32,
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                        BorderRadius.horizontal(
                                                          left: Radius.circular(
                                                            100,
                                                          ),
                                                          right: Radius.circular(
                                                            100,
                                                          ),
                                                        ),
                                                        color: AppColors.orange50,
                                                      ),
                                                    ),
                                                    SizedBox(height: 2.h),
                                                    Visibility(
                                                      visible:
                                                      formProgressTracker == 1.0,
                                                      child: Column(
                                                        children: [
                                                          AppText(
                                                            AppLocalizations.of(context)!.defineStartEnd,
                                                            color: AppColors.black500,
                                                            weight: FontWeight.w600,
                                                            size: 22,
                                                          ),

                                                          // location choice
                                                          Row(
                                                            mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .start,
                                                            children: [
                                                              SizedBox(
                                                                width: 10.w,
                                                                child: Column(
                                                                  children: [
                                                                    Container(
                                                                      height: 26,
                                                                      width: 26,
                                                                      decoration: BoxDecoration(
                                                                        color:
                                                                        AppColors
                                                                            .black50,
                                                                        borderRadius:
                                                                        BorderRadius.circular(
                                                                          100,
                                                                        ),
                                                                      ),
                                                                      child: Image.asset(
                                                                        '${AppConstants.IMAGESBASE}package_image.png',
                                                                      ),
                                                                    ),
                                                                    //vertical dotted line
                                                                    SizedBox(
                                                                      height: 5.h,
                                                                      child: VerticalDivider(
                                                                        width: 0.7.w,
                                                                        thickness: 5,
                                                                        indent: 5,
                                                                        endIndent: 5,
                                                                        color:
                                                                        AppColors
                                                                            .black50,
                                                                      ),
                                                                    ),
                                                                    SizedBox(
                                                                      height: 4.h,
                                                                      child: VerticalDivider(
                                                                        width: 0.7.w,
                                                                        thickness: 5,
                                                                        indent: 5,
                                                                        endIndent: 5,
                                                                        color:
                                                                        AppColors
                                                                            .black50,
                                                                      ),
                                                                    ),
                                                                    Container(
                                                                      height: 26,
                                                                      width: 26,
                                                                      decoration: BoxDecoration(
                                                                        color:
                                                                        AppColors
                                                                            .orange700,
                                                                        borderRadius:
                                                                        BorderRadius.circular(
                                                                          100,
                                                                        ),
                                                                      ),
                                                                      child: Image.asset(
                                                                        '${AppConstants.IMAGESBASE}delivery-car.png',
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                              SizedBox(
                                                                width: 80.w,
                                                                child: Padding(
                                                                  padding:
                                                                  EdgeInsets.symmetric(
                                                                    horizontal:
                                                                    2.w,
                                                                  ),
                                                                  child: Column(
                                                                    mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceBetween,
                                                                    children: [
                                                                      GestureDetector(
                                                                        onTap: () {
                                                                          // Navigator.pop(context);
                                                                          _chooseLocation(true);
                                                                        },
                                                                        child: Container(
                                                                          height: 50,
                                                                          width: 78.w,
                                                                          padding: EdgeInsets.symmetric(
                                                                            horizontal:
                                                                            2.w,
                                                                          ),
                                                                          alignment:
                                                                          Alignment
                                                                              .centerLeft,
                                                                          decoration: BoxDecoration(
                                                                            border: Border.all(
                                                                              width:
                                                                              1,
                                                                              color:
                                                                              AppColors.black100,
                                                                            ),
                                                                            borderRadius:
                                                                            BorderRadius.all(
                                                                              Radius.circular(
                                                                                10,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          child:  AppText(
                                                                            createSheetOrder.recoveryAddress !=null? createSheetOrder.recoveryAddress!.address:AppLocalizations.of(context)!.currentLocation,
                                                                            weight:
                                                                            FontWeight
                                                                                .w600,
                                                                            size: 16,
                                                                          ) ,
                                                                        ),
                                                                      ),
                                                                      SizedBox(
                                                                        height: 6.h,
                                                                      ),
                                                                      GestureDetector(
                                                                        onTap: () {
                                                                          // Navigator.pop(context);
                                                                          _chooseLocation(false);
                                                                        },
                                                                        child: Container(
                                                                          height: 50,
                                                                          width: 78.w,
                                                                          padding: EdgeInsets.symmetric(
                                                                            horizontal:
                                                                            2.w,
                                                                          ),
                                                                          alignment:
                                                                          Alignment
                                                                              .centerLeft,
                                                                          decoration: BoxDecoration(
                                                                            border: Border.all(
                                                                              width:
                                                                              1,
                                                                              color:
                                                                              AppColors.black100,
                                                                            ),
                                                                            borderRadius:
                                                                            BorderRadius.all(
                                                                              Radius.circular(
                                                                                10,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          child: AppText(
                                                                            createSheetOrder.deliveryAddress != null ? createSheetOrder.deliveryAddress!.address : AppLocalizations.of(context)!.chooseDestination,
                                                                            weight:
                                                                            FontWeight
                                                                                .w600,
                                                                            size: 16,
                                                                          ),
                                                                        ),
                                                                      ),
                                                                      SizedBox(height: 2.h),

                                                                    ],
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),

                                                          // first button
                                                          AppButton(
                                                            onPressed: () async{

                                                              if(createSheetOrder.recoveryAddress == null || createSheetOrder.deliveryAddress == null) {
                                                                Loading.toast(text:AppLocalizations.of(context)!.pleaseSelectAddresses);
                                                              }else{
                                                                setState(() {
                                                                  loading = true;
                                                                });
                                                                updateRoadMap(createSheetOrder.recoveryAddress!, createSheetOrder.deliveryAddress!, _mapController);
                                                                setState(() {
                                                                  loading = false;
                                                                  formProgressTracker = 1.5;
                                                                });
                                                              }

                                                            },
                                                            shadow: false,
                                                            backgroundColor:
                                                            createSheetOrder.recoveryAddress !=null && createSheetOrder.deliveryAddress !=null? AppColors.orange700: AppColors.orange100,
                                                            loading: loading,
                                                            child: AppText(
                                                              AppLocalizations.of(context)!.continuous,
                                                              color:
                                                              AppColors.white50,
                                                              weight: FontWeight.w600,
                                                              size: 16,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),

                                                    //Order location resume
                                                    Visibility(
                                                      visible:
                                                      formProgressTracker == 1.5,
                                                      child: Column(
                                                        children: [
                                                          Row(
                                                            mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                            children: [
                                                              Column(
                                                                crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                                children: [
                                                                  AppText(
                                                                    AppLocalizations.of(context)!.distance,
                                                                    size: 14,
                                                                    weight:
                                                                    FontWeight
                                                                        .w600,
                                                                  ),
                                                                  SizedBox(
                                                                    height: 1.h,
                                                                  ),
                                                                  AppText(
                                                                    '${createSheetOrder.distance} km',
                                                                    size: 26,
                                                                    weight:
                                                                    FontWeight
                                                                        .w600,
                                                                  ),
                                                                ],
                                                              ),
                                                              Column(
                                                                crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                                children: [
                                                                  AppText(
                                                                    AppLocalizations.of(context)!.priceEstimation,
                                                                    size: 14,
                                                                    weight:
                                                                    FontWeight
                                                                        .w600,
                                                                  ),
                                                                  SizedBox(
                                                                    height: 1.h,
                                                                  ),
                                                                  AppText(
                                                                    "${createSheetOrder.price}€",
                                                                    weight:
                                                                    FontWeight
                                                                        .w600,
                                                                    size: 26,
                                                                    color:
                                                                    AppColors
                                                                        .orange700,
                                                                  ),
                                                                ],
                                                              ),
                                                            ],
                                                          ),
                                                          SizedBox(height: 2.h),
                                                          Row(
                                                            mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .start,
                                                            children: [
                                                              SizedBox(
                                                                width: 10.w,
                                                                child: Column(
                                                                  children: [
                                                                    Container(
                                                                      height: 26,
                                                                      width: 26,
                                                                      decoration: BoxDecoration(
                                                                        color:
                                                                        AppColors
                                                                            .black50,
                                                                        borderRadius:
                                                                        BorderRadius.circular(
                                                                          100,
                                                                        ),
                                                                      ),
                                                                      child: Image.asset(
                                                                        '${AppConstants.IMAGESBASE}package_image.png',
                                                                      ),
                                                                    ),
                                                                    //vertical dotted line
                                                                    SizedBox(
                                                                      height: 4.h,
                                                                      child: VerticalDivider(
                                                                        width: 0.7.w,
                                                                        thickness: 5,
                                                                        indent: 5,
                                                                        endIndent: 5,
                                                                        color:
                                                                        AppColors
                                                                            .black50,
                                                                      ),
                                                                    ),
                                                                    SizedBox(
                                                                      height: 4.h,
                                                                      child: VerticalDivider(
                                                                        width: 0.7.w,
                                                                        thickness: 5,
                                                                        indent: 5,
                                                                        endIndent: 5,
                                                                        color:
                                                                        AppColors
                                                                            .black50,
                                                                      ),
                                                                    ),
                                                                    Container(
                                                                      height: 26,
                                                                      width: 26,
                                                                      decoration: BoxDecoration(
                                                                        color:
                                                                        AppColors
                                                                            .orange700,
                                                                        borderRadius:
                                                                        BorderRadius.circular(
                                                                          100,
                                                                        ),
                                                                      ),
                                                                      child: Image.asset(
                                                                        '${AppConstants.IMAGESBASE}delivery-car.png',
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                              SizedBox(
                                                                width: 80.w,
                                                                child: Padding(
                                                                  padding:
                                                                  EdgeInsets.symmetric(
                                                                    horizontal:
                                                                    2.w,
                                                                  ),
                                                                  child: Column(
                                                                    mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceBetween,
                                                                    children: [
                                                                      GestureDetector(
                                                                        onTap: () async{
                                                                          await _chooseLocation(true);
                                                                        },
                                                                        child: Container(
                                                                          height: 50,
                                                                          width: 78.w,
                                                                          padding: EdgeInsets.symmetric(
                                                                            horizontal:
                                                                            2.w,
                                                                          ),
                                                                          alignment:
                                                                          Alignment
                                                                              .centerLeft,
                                                                          decoration: BoxDecoration(
                                                                            border: Border.all(
                                                                              width:
                                                                              1,
                                                                              color:
                                                                              AppColors.black100,
                                                                            ),
                                                                            borderRadius:
                                                                            BorderRadius.all(
                                                                              Radius.circular(
                                                                                10,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          child: AppText(createSheetOrder.recoveryAddress!= null? createSheetOrder.recoveryAddress!.address : AppLocalizations.of(context)!.currentLocation,
                                                                            weight:
                                                                            FontWeight
                                                                                .w600,
                                                                            size: 16,
                                                                          ),
                                                                        ),
                                                                      ),
                                                                      SizedBox(
                                                                        height: 6.h,
                                                                      ),
                                                                      GestureDetector(
                                                                        onTap: () async{
                                                                          await _chooseLocation(false);
                                                                          updateRoadMap(createSheetOrder.recoveryAddress!, createSheetOrder.deliveryAddress!, _mapController);

                                                                        },
                                                                        child: Container(
                                                                          height: 50,
                                                                          width: 78.w,
                                                                          padding: EdgeInsets.symmetric(
                                                                            horizontal:
                                                                            2.w,
                                                                          ),
                                                                          alignment:
                                                                          Alignment
                                                                              .centerLeft,
                                                                          decoration: BoxDecoration(
                                                                            border: Border.all(
                                                                              width:
                                                                              1,
                                                                              color:
                                                                              AppColors.black100,
                                                                            ),
                                                                            borderRadius:
                                                                            BorderRadius.all(
                                                                              Radius.circular(
                                                                                10,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          child: AppText(createSheetOrder.deliveryAddress!= null? createSheetOrder.deliveryAddress!.address : AppLocalizations.of(context)!.chooseDestination,
                                                                            weight:
                                                                            FontWeight
                                                                                .w600,
                                                                            size: 16,
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                          SizedBox(height: 4.h),
                                                          AppButton(
                                                            onPressed: () async {

                                                              setState(() {
                                                                formProgressTracker =
                                                                2;
                                                                actualStep = 2;
                                                                progressValue = 0.5;
                                                                _pageViewController.nextPage(
                                                                  duration:
                                                                  const Duration(
                                                                    milliseconds:
                                                                    300,
                                                                  ),
                                                                  curve:
                                                                  Curves
                                                                      .easeInOut,
                                                                );
                                                              });
                                                            },
                                                            backgroundColor:
                                                            AppColors.orange700,
                                                            loading: loading,
                                                            child: AppText(
                                                              AppLocalizations.of(context)!.continueButton,
                                                              color: Colors.white,
                                                              weight: FontWeight.w600,
                                                              size: 16,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    }
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),

                  // Step 2 page
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 5.w),
                    child: Column(
                      children: [
                        SizedBox(height: 3.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AppText(
                                  AppLocalizations.of(context)!.distance,
                                  size: 14,
                                  weight: FontWeight.w600,
                                ),
                                SizedBox(height: 1.h),
                                AppText(
                                  '${createOrder.distance} km',
                                  size: 26,
                                  weight: FontWeight.w600,
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AppText(
                                  AppLocalizations.of(context)!.priceEstimation,
                                  size: 14,
                                  weight: FontWeight.w600,
                                ),
                                SizedBox(height: 1.h),
                                AppText(
                                  "${createOrder.price}€",
                                  weight: FontWeight.w600,
                                  size: 26,
                                  color: AppColors.orange700,
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: 4.h),
                        Expanded(
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                                AppText(
                                  AppLocalizations.of(context)!.box,
                                  weight: FontWeight.w600,
                                  size: 20,
                                ),
                                SizedBox(height: 2.h),
                                FormBuilder(
                                  key: _orderDetailFormkey,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      AppText(
                                        AppLocalizations.of(context)!.natureLabel,
                                        weight: FontWeight.w600,
                                        size: 14,
                                      ),
                                      GestureDetector(
                                        onTap: () {
                                          ref.read(createOrderNotifier.notifier).setNatureId("");
                                          ref.read(createOrderNotifier.notifier).setNatureElements([]);
                                          showCategoriesColis();
                                
                                        },
                                        child: Container(
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(10),
                                            border: Border.all(
                                              color: AppColors.black100,
                                            ),
                                          ),
                                          child: DropdownMenu(
                                            width: 90.w,
                                            hintText:
                                                category == null
                                                    ? AppLocalizations.of(context)!.natureOfParcel
                                                    : '$category, $colisType',
                                            enabled: false,
                                            dropdownMenuEntries:
                                                [] /* orderNature.map((String value){
                                              return DropdownMenuEntry(
                                                  value: value,
                                                  label: value,
                                                style: MenuItemButton.styleFrom(
                                                  textStyle: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)
                                                )
                                              );
                                            }).toList() */,
                                            inputDecorationTheme:
                                                InputDecorationTheme(
                                                  hintStyle: category!=null? TextStyle(
                                                    fontWeight: FontWeight.w600,
                                                    fontSize: 16,
                                                    color: AppColors.black500
                                                  ): TextStyle(
                                                    fontWeight: FontWeight.w400,
                                                    fontSize: 16,
                                                  ),
                                                  border: InputBorder.none,
                                                ),
                                          ),
                                        ),
                                      ),

                                     // display categories element
                                     Wrap(
                                       children: [
                                        for (var element in getElementsObjects())
                                          Padding(
                                            padding: EdgeInsets.only(right: 2.w, top: 1.h),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                ConstrainedBox(
                                                  constraints: BoxConstraints(maxWidth: 70.w), // Ajuste selon besoin
                                                  child: Container(
                                                    padding: EdgeInsets.symmetric(horizontal: 5, vertical: 3),
                                                    decoration: BoxDecoration(
                                                      border: Border.all(
                                                        color: AppColors.orange700,
                                                        width: 1.5
                                                      ),
                                                      borderRadius: BorderRadius.circular(15)
                                                    ),
                                                    child: AppText(
                                                      element.name!,
                                                      color: AppColors.black500,
                                                      size: 14,
                                                      maxLines: 3,
                                                      overflow: TextOverflow.ellipsis,
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(width: 5),
                                                GestureDetector(
                                                  onTap: () {
                                                    ref.read(createOrderNotifier.notifier).removeElement(element.id!);
                                                  },
                                                  child: Icon(Icons.close, color: AppColors.orange700, size: 18),
                                                ),
                                              ],
                                            ),
                                          ),
                                       ],
                                     ),

                                      SizedBox(height: 5,),
                                      // if there is Autres in constituants, they should specify theme the a TextField
                                      Visibility(
                                          visible: getElementsObjects().any((element)=> element.name =="Autres"),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              AppText(AppLocalizations.of(context)!.otherElementsRequired,
                                                weight: FontWeight.w600,
                                                size: 14,
                                              ),
                                              AppText(AppLocalizations.of(context)!.separateElementsWithComma),
                                              SizedBox(height: 3,),

                                              TextFormField(
                                                controller: _autresController,
                                                decoration: InputDecoration(
                                                  hintText: AppLocalizations.of(context)!.otherElementsRequired,
                                                  border: OutlineInputBorder(
                                                    borderRadius: BorderRadius.circular(10),
                                                    borderSide: BorderSide(color: AppColors.black100),
                                                  ),
                                                ),
                                                validator: (value) {
                                                  if (value == null || value.isEmpty) {
                                                    return AppLocalizations.of(context)!.specifyOtherElements;
                                                  }
                                                  return null;
                                                },
                                              ),
                                            ],
                                          )
                                      ),
                                
                                     // poids
                                      SizedBox(height: 1.h),
                                      AppText(
                                        AppLocalizations.of(context)!.estimatedWeight,
                                        weight: FontWeight.w600,
                                        size: 14,
                                      ),
                                      SizedBox(height: 3,),
                                      DropdownButtonFormField(
                                        value: createOrder.weight,
                                          hint: AppText(AppLocalizations.of(context)!.estimatedWeightRange,
                                            size: 16,
                                            weight: FontWeight.w400,
                                          ),
                                          items: ["Moins de 100 kg", "100 à 300 kg", "300 à 500kg", "500 à 1000kg", "Plus de 1000 kg"].map((element){
                                            return DropdownMenuItem(
                                              value: element,
                                              child: AppText(
                                                element,
                                                size: 16,
                                                weight: FontWeight.w600,
                                              ),
                                            );
                                          }).toList(),
                                          onChanged: (value){
                                            ref.read(createOrderNotifier.notifier).setWeight(value!);
                                          }),

                                      SizedBox(height: 1.h),
                                      // volume
                                      AppText(
                                        AppLocalizations.of(context)!.estimatedVolume,
                                        weight: FontWeight.w600,
                                        size: 14,
                                      ),

                                      DropdownButtonFormField(
                                          value: createOrder.volumePlage,
                                          items: ["1 à 3 m³", "3 à 5m³", "5 à 7m³", "7 à 10m³", "10 à 20m³", "Plus de 20m³"].map((element){
                                            return DropdownMenuItem(
                                              value: element,
                                              child: AppText(
                                                element,
                                                size: 16,
                                                weight: FontWeight.w600,
                                              ),
                                            );
                                          }).toList(),
                                          hint: AppText(AppLocalizations.of(context)!.volumeRange,
                                            size: 16,
                                            weight: FontWeight.w400,
                                          ),
                                          onChanged: (value){
                                            ref.read(createOrderNotifier.notifier).setVolume(value!);
                                          }),

                                      SizedBox(height: 1.h),

                                      // dimensions
                                      AppText(
                                        AppLocalizations.of(context)!.dimensionsTitle,
                                        weight: FontWeight.w600,
                                        size: 14,
                                      ),
                                      SizedBox(height:3),
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Column(
                                              children: [
                                                AppText(appLocalizations.lengthInCentimeter),
                                                SizedBox(height: 3,),
                                                TextFormField(
                                                  keyboardType: TextInputType.number,
                                                  decoration: InputDecoration(
                                                    hintText: AppLocalizations.of(context)!.length,
                                                    border: OutlineInputBorder(
                                                      borderRadius: BorderRadius.circular(10),
                                                      borderSide: BorderSide(color: AppColors.black100),
                                                    ),
                                                  ),
                                                  onChanged: (value) {
                                                  ref.read(createOrderNotifier.notifier).setLength(double.parse(value));
                                                  },
                                                ),
                                              ],
                                            ),
                                          ),
                                          SizedBox(width: 2.w),
                                          Expanded(
                                            child: Column(
                                              children: [
                                                AppText(appLocalizations.widthInCentimeter),
                                                SizedBox(height: 3,),

                                                TextFormField(
                                                  keyboardType: TextInputType.number,
                                                  decoration: InputDecoration(
                                                    hintText: AppLocalizations.of(context)!.width,
                                                    border: OutlineInputBorder(
                                                      borderRadius: BorderRadius.circular(10),
                                                      borderSide: BorderSide(color: AppColors.black100),
                                                    ),
                                                  ),
                                                  onChanged: (value) {
                                                    ref.read(createOrderNotifier.notifier).setWidth(double.tryParse(value));
                                                  },
                                                ),
                                              ],
                                            ),
                                          ),
                                          SizedBox(width: 2.w),
                                          Expanded(
                                            child: Column(
                                              children: [
                                                AppText(appLocalizations.heightInCentimeter),
                                                SizedBox(height: 3,),
                                                TextFormField(
                                                  keyboardType: TextInputType.number,
                                                  decoration: InputDecoration(
                                                    hintText: AppLocalizations.of(context)!.height,
                                                    border: OutlineInputBorder(
                                                      borderRadius: BorderRadius.circular(10),
                                                      borderSide: BorderSide(color: AppColors.black100),
                                                    ),
                                                  ),
                                                  onChanged: (value) {
                                                   ref.read(createOrderNotifier.notifier).setHeight(double.parse(value));
                                                  },
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                
                                      // pictures section
                                      SizedBox(height: 1.h),
                                      AppText(
                                        AppLocalizations.of(context)!.maxPhotosMessage,
                                        weight: FontWeight.w600,
                                        size: 14,
                                      ),
                                      GestureDetector(
                                        onTap: (){
                                          _pickImages(ImageSource.gallery);
                                        },
                                        child: Container(
                                          width: double.infinity,
                                          padding: EdgeInsets.symmetric(
                                            vertical: 2.h,
                                            horizontal: 2.w,
                                          ),
                                          decoration: BoxDecoration(
                                            color: AppColors.white50,
                                            border: DashedBorder.fromBorderSide(
                                              side: BorderSide(
                                                color: AppColors.orange200,
                                              ),
                                              dashLength: 5,
                                            ),
                                            borderRadius: BorderRadius.circular(10),
                                          ),
                                          child: Column(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              _photos.isNotEmpty? Row(
                                                children: [
                                                  Expanded(
                                                    child: SizedBox(
                                                      height: 100,
                                                      child: ListView.builder(
                                                        scrollDirection: Axis.horizontal,
                                                        itemCount: _photos.length,
                                                        itemBuilder: (context, index) {
                                                          return Padding(
                                                            padding: EdgeInsets.only(right: 10.0,left: 10),
                                                            child: ClipRRect(
                                                              borderRadius: BorderRadius.circular(10),
                                                              child: Image.file(
                                                                File(_photos[index].path),
                                                                width: 30.w,
                                                                height: 100,
                                                                fit: BoxFit.cover,
                                                              ),
                                                            ),
                                                          );
                                                        },
                                                      ),
                                                    ),
                                                  ),
                                                  IconButton(
                                                    icon: Icon(Icons.close, color: AppColors.orange700),
                                                    onPressed: () {
                                                      setState(() {
                                                        _photos.clear();
                                                      });
                                                    },
                                                  ),
                                                ],
                                              ) :Column(
                                                children: [
                                                  CircleAvatar(
                                                    backgroundColor: AppColors.orange50,
                                                    radius: 30,
                                                    child: Assets.svgs.addImage.svg(),
                                                  ),
                                                  RichText(
                                                    textAlign: TextAlign.center,
                                                    text: TextSpan(
                                                      text: AppLocalizations.of(context)!.add,
                                                      children: [
                                                        TextSpan(
                                                          text: AppLocalizations.of(context)!.maxPhotos,
                                                          style: TextStyle(
                                                            fontWeight: FontWeight.bold,
                                                          ),
                                                        ),
                                                        TextSpan(
                                                          text:
                                                          AppLocalizations.of(context)!.imageWarning,
                                                        ),
                                                      ],
                                                      style: TextStyle(
                                                        fontSize: 11,
                                                        color: AppColors.black500,
                                                        fontFamily: FontFamily.figtree,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              // button to pick images
                                              Column(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                children: [

                                                  Padding(
                                                    padding: const EdgeInsets.only(top: 15),
                                                    child: AppButton(
                                                      height: 29,
                                                      width: 107,
                                                      backgroundColor: _photos.length==2? AppColors.orange200:AppColors.orange700,
                                                      borderColor: _photos.length==2? AppColors.orange200:AppColors.orange700,
                                                      child: Center(
                                                        child: AppText(
                                                          AppLocalizations.of(context)!.browse,
                                                          color: AppColors.white50,
                                                          size: 12,
                                                          weight: FontWeight.w600,
                                                        ),
                                                      ),
                                                      onPressed: () {
                                                        _pickImages(ImageSource.gallery);
                                                       // logd(GetStorage().read(AppConstants.ACCESSTOKEN));
                                                      },
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding: const EdgeInsets.only(top: 5,),
                                                    child: AppButton(
                                                      height: 29,
                                                      width: 107,
                                                      backgroundColor: Colors.transparent,
                                                      shadow: false,
                                                      borderColor: _photos.length==2? AppColors.orange200:AppColors.orange700,
                                                      child: Center(
                                                        child: AppText(
                                                          AppLocalizations.of(context)!.camera,
                                                          color:_photos.length==2? AppColors.orange200: AppColors.orange700,
                                                          size: 12,
                                                          weight: FontWeight.w600,

                                                        ),
                                                      ),
                                                      onPressed: () {
                                                        _pickImages(ImageSource.camera);
                                                        // logd(GetStorage().read(AppConstants.ACCESSTOKEN));
                                                      },
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      SizedBox(height: 1.h),
                                
                                
                                      // help to chargement section
                                      CheckboxListTile(
                                        value: helpToChargement,
                                        activeColor: AppColors.orange700,
                                        contentPadding: EdgeInsets.zero,
                                        title: AppText(
                                          AppLocalizations.of(context)!.helpLoadingUnloading,
                                          size: 14,
                                          weight: FontWeight.w600,
                                          color: AppColors.black500,
                                        ),
                                        onChanged: (value) {
                                          if (value == null) return;
                                          setState(() {
                                            helpToChargement = value;
                                          });
                                          if( value == false) {
                                            nbEtage = 0; // reset number of floors when help is enabled
                                          }
                                          
                                          ref.read(createOrderNotifier.notifier).setHelpToChargement(value);
                                        },
                                      ),
                                     // SizedBox(height: 5),
                                
                                      if (helpToChargement)
                                        Row(
                                          children: [
                                            Expanded(
                                              flex: 2,
                                              child: Padding(
                                                padding: const EdgeInsets.only(left: 12.0),
                                                child: AppText(
                                                  AppLocalizations.of(context)!.floorNumberLabel,
                                                  size: 14,
                                                  weight: FontWeight.w600,
                                                  color: AppColors.black500,
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  GestureDetector(
                                                    onTap: () {
                                                      if (nbEtage > 0) {
                                                        setState(() {
                                                          nbEtage--;
                                                        });
                                
                                                     ref.read(createOrderNotifier.notifier).setNbrEtage(nbEtage);
                                                      }
                                                    },
                                                    child: CircleAvatar(
                                                      backgroundColor:
                                                          AppColors.white50,
                                                      radius: 14,
                                                      child: Icon(
                                                        Icons.remove,
                                                        size: 17,
                                                        color: AppColors.black500,
                                                      ),
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding: EdgeInsets.symmetric(
                                                      horizontal: 3.w,
                                                    ),
                                                    child: AppText(
                                                      nbEtage.toString(),
                                                      size: 14,
                                                      weight: FontWeight.w600,
                                                      color: AppColors.black500,
                                                    ),
                                                  ),
                                                  GestureDetector(
                                                    onTap: () {
                                                      setState(() {
                                                        nbEtage++;
                                                      });
                                                      ref.read(createOrderNotifier.notifier).setNbrEtage(nbEtage);

                                                    },
                                                    child: CircleAvatar(
                                                      backgroundColor:
                                                          AppColors.white50,
                                                      radius: 14,
                                                      child: Icon(
                                                        Icons.add,
                                                        size: 17,
                                                        color: AppColors.black500,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      SizedBox(height: 2.h),
                                
                                      // reservation section
                                      CheckboxListTile(
                                        value: isReservation,
                                        activeColor: AppColors.orange700,
                                        contentPadding: EdgeInsets.zero,
                                        title: AppText(
                                          AppLocalizations.of(context)!.scheduleOrder,
                                          size: 14,
                                          weight: FontWeight.w600,
                                          color: AppColors.black500,
                                        ),
                                        onChanged: (value) {
                                          if (value == null) return;
                                          setState(() {
                                            isReservation = value;
                                          });
                                
                                          ref.read(createOrderNotifier.notifier).setHelpToChargement(value);
                                        },
                                      ),
                                      // SizedBox(height: 5),
                                
                                      if (isReservation)
                                        Padding(
                                          padding: const EdgeInsets.only(left: 12.0, bottom: 5),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              AppText(AppLocalizations.of(context)!.recoveryDateTime,
                                                size: 14,
                                                weight: FontWeight.w600,
                                                color: AppColors.black500,
                                              ),
                                              Row(
                                                children: [
                                                  Expanded(
                                                    flex: 1,
                                                    child: TextFormField(
                                                      readOnly: true,
                                                      controller: _reservationDateController,
                                                      onTap: (){
                                                        // handle date picker
                                                        _selectDate(context);
                                                      },
                                                      decoration: InputDecoration(
                                                        suffixIcon: Icon(Icons.date_range, color: AppColors.black500),
                                                        hintText: AppLocalizations.of(context)!.recoveryDate,
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(width: 2.w,),
                                                  Expanded(
                                                    child: TextFormField(
                                                      controller: _reservationTimeController,
                                                        readOnly: true,
                                                      onTap: (){
                                                        // handle time picker
                                                        _selectTime(context);
                                                      },
                                                      decoration: InputDecoration(
                                                        hintText: AppLocalizations.of(context)!.dayTime,
                                                        suffixIcon: Icon(Icons.access_time, color: AppColors.black500),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              )
                                            ],
                                          ),
                                        ),
                                
                                      SizedBox(height: 2.h),
                                
                                      AppText(
                                        AppLocalizations.of(context)!.description,
                                        weight: FontWeight.w600,
                                        size: 14,
                                      ),
                                      Container(
                                        height: 20.h,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(10),
                                          border: Border.all(
                                            color: AppColors.black100,
                                          ),
                                        ),
                                        child: TextFormField(
                                          controller: _descriptionController,
                                          decoration: InputDecoration(
                                            border: InputBorder.none,
                                            hintText:
                                            AppLocalizations.of(context)!.additionalDescription,
                                            hintStyle: TextStyle(
                                              fontWeight: FontWeight.w400,
                                              fontSize: 16,
                                            ),
                                          ),
                                          maxLines: 5,
                                          validator: (value) {
                                            if (value == null) {
                                              return AppLocalizations.of(context)!.descriptionRequired;
                                            }
                                            return null;
                                          },
                                        ),
                                      ),
                                      SizedBox(height: 4.h),
                                      AppButton(
                                        onPressed: () {

                                          if(createOrder.natureId.isEmpty) {
                                            Loading.toast(text: AppLocalizations.of(context)!.natureRequired);
                                            return;
                                          }
                                          if(createOrder.elements.isEmpty) {
                                            Loading.toast(text: AppLocalizations.of(context)!.elementRequired);
                                            return;
                                          }
                                          if(createOrder.volumePlage == null){
                                            Loading.toast(text: AppLocalizations.of(context)!.volumeRequired);
                                            return;
                                          }

                                          if(createOrder.weight == null || _photos.isEmpty) {
                                            Loading.toast(text: AppLocalizations.of(context)!.weightAndPhotoRequired);
                                            return;
                                          }
                                          if(isReservation && (_reservationDateController.text.isEmpty || _reservationTimeController.text.isEmpty)) {
                                            Loading.toast(text: AppLocalizations.of(context)!.reservationFieldsMissing);
                                            return;
                                          }
                                          setState(() {
                                            formProgressTracker = 3;
                                            actualStep = 3;
                                            progressValue = 0.8;
                                            _pageViewController.nextPage(
                                              duration: const Duration(
                                                milliseconds: 300,
                                              ),
                                              curve: Curves.easeInOut,
                                            );
                                          });
                                        },
                                        backgroundColor: AppColors.orange700,
                                        shadow: false,
                                        child: AppText(
                                         AppLocalizations.of(context)!.continueButton,
                                          color: Colors.white,
                                          weight: FontWeight.w600,
                                          size: 16,
                                        ),
                                      ),
                                      SizedBox(height: 4.h),
                                
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  //Step 3 page
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 5.w),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          SizedBox(height: 4.h),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    AppText(
                                      AppLocalizations.of(context)!.departPoint,
                                      weight: FontWeight.w400,
                                      size: 11,
                                    ),
                                    SizedBox(height: 0.5.h),
                                    AppText(
                                      createOrder.recoveryAddress !=null? createOrder.recoveryAddress!.address: '',
                                      weight: FontWeight.w600,
                                      size: 14,
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                height: 36,
                                width: 36,
                                margin : EdgeInsets.symmetric(horizontal: 10),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(100),
                                  border: Border.all(color: AppColors.black100),
                                  color: AppColors.white50,
                                ),
                                child: Image.asset(
                                  '${AppConstants.IMAGESBASE}arrow_forward_orange.png',
                                ),
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    AppText(
                                      AppLocalizations.of(context)!.dropPoint,
                                      weight: FontWeight.w400,
                                      size: 11,
                                    ),
                                    SizedBox(height: 0.5.h),
                                    AppText(
                                      createOrder.deliveryAddress !=null? createOrder.deliveryAddress!.address: '',
                                      weight: FontWeight.w600,
                                      size: 14,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 4.h),
                          AppText(
                            AppLocalizations.of(context)!.parcelDetails,
                            weight: FontWeight.w600,
                            size: 16,
                          ),
                          SizedBox(height: 3.h),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: 45.w,
                                child: AppText(
                                  AppLocalizations.of(context)!.natureLabel,
                                  weight: FontWeight.w400,
                                  size: 13,
                                  color: AppColors.black300,
                                ),
                              ),
                              SizedBox(
                                width: 45.w,
                                child: AppText(
                                  createOrder.natureId ==""
                                      ? AppLocalizations.of(context)!.notSpecified
                                      : natures !=null? natures!.firstWhere((element)=>element.id ==createOrder.natureId).name! : '...',
                                  weight: FontWeight.w600,
                                  size: 14,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 1.h),
                      
                          /// elements
                          Row(
                              children: [
                                SizedBox(
                                  width: 45.w,
                                  child: AppText(
                                    AppLocalizations.of(context)!.elements,
                                    weight: FontWeight.w400,
                                    size: 13,
                                    color: AppColors.black300,
                                  ),
                                ),
                                SizedBox(
                                  width: 45.w,
                                  child: createOrder.elements.isNotEmpty? Wrap(
                                    children: [

                                      for (var element in getElementsObjects())
                                        Padding(
                                          padding: EdgeInsets.only(right: 2,bottom: 3),
                                          child: ConstrainedBox(
                                            constraints: BoxConstraints(maxWidth: 95.w), // Ajuste selon besoin
                                            child: Container(
                                              padding: EdgeInsets.symmetric(horizontal: 5,vertical: 2),
                                              decoration: BoxDecoration(

                                              ),
                                              child: AppText(
                                                "${element.name!},",
                                                color: AppColors.black500,
                                                size: 14,
                                                maxLines: 3,
                                                weight: FontWeight.bold,
                                                overflow: TextOverflow.ellipsis,

                                              ),
                                            ),
                                          ),
                                        ),
                                    ],
                                  ):AppText(
                                    "",
                                    weight: FontWeight.w600,
                                    size: 14,
                                  ),

                                ),
                              ],
                          ),

                          SizedBox(height: 1.h),


                          // Autres
                          Row(
                            children: [
                              SizedBox(
                                width: 45.w,
                                child: AppText(
                                  AppLocalizations.of(context)!.others,
                                  weight: FontWeight.w400,
                                  size: 13,
                                  color: AppColors.black300,
                                ),
                              ),
                              SizedBox(
                                width: 45.w,
                                child: _autresController.text.isNotEmpty? Wrap(
                                    children: [
                                      for (var element in _autresController.text.split(','))
                                        Padding(
                                          padding: EdgeInsets.only(right: 2,bottom: 2),
                                          child: ConstrainedBox(
                                            constraints: BoxConstraints(maxWidth: 95.w), // Ajuste selon besoin
                                            child: Container(
                                              padding: EdgeInsets.symmetric(horizontal: 5,vertical: 2),
                                              decoration: BoxDecoration(

                                              ),
                                              child: AppText(
                                                "${element.trim()},",
                                                color: AppColors.black500,
                                                size: 14,
                                                maxLines: 3,
                                                weight: FontWeight.bold,
                                                overflow: TextOverflow.ellipsis,

                                              ),
                                            ),
                                          ),
                                        ),
                                    ],
                                ):AppText(
                                 AppLocalizations.of(context)!.notSpecified,
                                  weight: FontWeight.w600,
                                  size: 14,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 1.h),

                          // weight
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: 45.w,
                                child: AppText(
                                  AppLocalizations.of(context)!.weight,
                                  weight: FontWeight.w400,
                                  size: 13,
                                  color: AppColors.black300,
                                ),
                              ),
                              SizedBox(
                                width: 45.w,
                                child: AppText(
                                  createOrder.weight??  AppLocalizations.of(context)!.notSpecified,
                                  weight: FontWeight.w600,
                                  size: 14,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 1.h),
                          // help to chargement
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: 45.w,
                                child: AppText(
                                  AppLocalizations.of(context)!.helpLoadingUnloading,
                                  weight: FontWeight.w400,
                                  size: 13,
                                  color: AppColors.black300,
                                ),
                              ),
                              SizedBox(
                                width: 45.w,
                                child: AppText(
                                  createOrder.helpToChargement? AppLocalizations.of(context)!.yes: AppLocalizations.of(context)!.no,
                                  weight: FontWeight.w600,
                                  size: 14,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 1.h),
                          // nbr etage
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: 45.w,
                                child: AppText(
                                AppLocalizations.of(context)!.floorNumber,
                                  weight: FontWeight.w400,
                                  size: 13,
                                  color: AppColors.black300,
                                ),
                              ),
                              SizedBox(
                                width: 45.w,
                                child: AppText(
                                  createOrder.nbrEtage.toString(),
                                  weight: FontWeight.w600,
                                  size: 14,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 1.h),
                          // description
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: 45.w,
                                child: AppText(
                                AppLocalizations.of(context)!.additionalDescriptionLabel,
                                  weight: FontWeight.w400,
                                  size: 13,
                                  color: AppColors.black300,
                                ),
                              ),
                              SizedBox(
                                width: 45.w,
                                child: AppText(
                                  _descriptionController.text,
                                  weight: FontWeight.w600,
                                  size: 14,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 1.h),

                          // reservation details
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                width: 45.w,
                                child: AppText(
                                  AppLocalizations.of(context)!.recoveryDate,
                                  weight: FontWeight.w400,
                                  size: 13,
                                  color: AppColors.black300,
                                ),
                              ),
                              SizedBox(
                                width: 45.w,
                                child: AppText(
                                  _reservationDateController.text,
                                  weight: FontWeight.w600,
                                  size: 14,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 1.h),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                width: 45.w,
                                child: AppText(
                                  AppLocalizations.of(context)!.dayTime,
                                  weight: FontWeight.w400,
                                  size: 13,
                                  color: AppColors.black300,
                                ),
                              ),
                              SizedBox(
                                width: 45.w,
                                child: AppText(
                                  _reservationTimeController.text,
                                  weight: FontWeight.w600,
                                  size: 14,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 1.h),

                          // volume
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: 45.w,
                                child: AppText(
                                  AppLocalizations.of(context)!.volume,
                                  weight: FontWeight.w400,
                                  size: 13,
                                  color: AppColors.black300,
                                ),
                              ),
                              SizedBox(
                                width: 45.w,
                                child: AppText(
                                  createOrder.volumePlage ?? AppLocalizations.of(context)!.notSpecified,
                                  weight: FontWeight.w600,
                                  size: 14,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 1.h),

                          // dimensions: Length, width and height
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: 45.w,
                                child: AppText(
                                  AppLocalizations.of(context)!.height,
                                  weight: FontWeight.w400,
                                  size: 13,
                                  color: AppColors.black300,
                                ),
                              ),
                              SizedBox(
                                width: 45.w,
                                child: AppText(
                                  createOrder.length !=null?  createOrder.length.toString() : AppLocalizations.of(context)!.notSpecified,
                                  weight: FontWeight.w600,
                                  size: 14,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: 45.w,
                                child: AppText(
                                  AppLocalizations.of(context)!.length,
                                  weight: FontWeight.w400,
                                  size: 13,
                                  color: AppColors.black300,
                                ),
                              ),
                              SizedBox(
                                width: 45.w,
                                child: AppText(
                                  createOrder.height !=null?  createOrder.height.toString() : AppLocalizations.of(context)!.notSpecified,
                                  weight: FontWeight.w600,
                                  size: 14,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: 45.w,
                                child: AppText(
                                  AppLocalizations.of(context)!.width,
                                  weight: FontWeight.w400,
                                  size: 13,
                                  color: AppColors.black300,
                                ),
                              ),
                              SizedBox(
                                width: 45.w,
                                child: AppText(
                                  createOrder.width !=null?  createOrder.width.toString() : AppLocalizations.of(context)!.notSpecified,
                                  weight: FontWeight.w600,
                                  size: 14,
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 1.h,),
                          _photos.isNotEmpty? _photos.length==2? Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                width: 43.w,
                                height: 150,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: AppColors.black100),
                                  image: DecorationImage(
                                    image: FileImage(File(_photos[0].path)),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              Container(
                                width: 43.w,
                                height: 150,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: AppColors.black100),
                                  image: DecorationImage(
                                    image: FileImage(File(_photos[1].path)),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              )
                            ],
                          )
                              :Container(
                            width: double.infinity,
                            height: 150,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: AppColors.black100),
                              image: DecorationImage(
                                image: FileImage(File(_photos[0].path)),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ): Container(),


                          SizedBox(height: 5.h),
                          AppText( AppLocalizations.of(context)!.payment, weight: FontWeight.w600, size: 16),
                          SizedBox(height: 3.h),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              AppText(
                                 AppLocalizations.of(context)!.deliveryCost,
                                weight: FontWeight.w300,
                                size: 13,
                                color: AppColors.black300,
                              ),
                              AppText("${createOrder.price}€", weight: FontWeight.w600, size: 14),
                            ],
                          ),
                          SizedBox(height: 1.h),

                          isPromotionCodeValid==true? Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              AppText(
                                appLocalizations.promotion,
                                weight: FontWeight.w300,
                                size: 13,
                                color: AppColors.black300,
                              ),
                              AppText(
                                  isPromotionCodeValid == true && appliedPromotion!=null?"${appliedPromotion!.discount}%":"_%",
                                  weight: FontWeight.w600,
                                  size: 14),
                            ],
                          ): SizedBox(),
                          SizedBox(height: 1.h),

                          Padding(
                            padding: const EdgeInsets.only(top: 5, bottom: 8),
                            child:Column(
                                  children:[
                                    FormBuilderTextField(
                                      name: 'promotion',
                                      onChanged: (value) {
                                        if(value != null) checkAvailablePromotion(value);
                                      },
                                      decoration: InputDecoration(
                                          hintText: 'CODEPROMO'
                                      ),
                                    ),
                                    SizedBox(height:0.4.h),
                                    isPromotionCodeValid != null?
                                      isPromotionCodeValid == true?
                                          Row(
                                            children: [
                                              Image.asset('${AppConstants.IMAGESBASE}badge-check.png'),
                                              SizedBox(width:2.w),
                                              AppText(
                                                appLocalizations.validPromoCode,
                                                color: Colors.green,)
                                            ],
                                          ):
                                          Row(
                                            children: [
                                              Image.asset('${AppConstants.IMAGESBASE}circle-x.png'),
                                              SizedBox(width: 2.w,),
                                              AppText(
                                                appLocalizations.invalidPromoCode,
                                                color: Colors.redAccent,)
                                            ],
                                          )
                                        :SizedBox()
                                  ]
                            )

                          ),

                      
                          /*// assurance
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              AppText(
                                "Assurance",
                                weight: FontWeight.w300,
                                size: 13,
                                color: AppColors.black300,
                              ),
                              AppText("3£", weight: FontWeight.w600, size: 14),
                            ],
                          ),
                          SizedBox(height: 1.h),
                      
                          // maintenance
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              AppText(
                                "Maintenance de l'application",
                                weight: FontWeight.w300,
                                size: 13,
                                color: AppColors.black300,
                              ),
                              AppText("1£", weight: FontWeight.w600, size: 14),
                            ],
                          ),
                          SizedBox(height: 2.h),*/
                      
                      
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              AppText(
                                AppLocalizations.of(context)!.totalPayment,
                                weight: FontWeight.w600,
                                size: 13,
                                color: AppColors.black300,
                              ),
                              isPromotionCodeValid==true && appliedPromotion!=null
                                  ? AppText("${(createOrder.price*(100-appliedPromotion!.discount))/100}€", weight: FontWeight.w600, size: 14)
                                  :AppText("${createOrder.price}€", weight: FontWeight.w600, size: 14),
                            ],
                          ),
                      
                          SizedBox(height: 6.h),
                          AppButton(
                            onPressed: () {

                              final user = ref.watch(userStateNotifier);

                              // be sure that volume, weigth, photos.length>=1, if isReservation is true then reservationDate and reservationTime must be set,

                              if(!loading){
                                addOrderCreationMethods(user!);
                              }

                            },
                            backgroundColor: AppColors.orange700,
                            loading: loading,
                            shadow: false,
                            child: AppText(
                               AppLocalizations.of(context)!.confirmAndPay,
                              weight: FontWeight.w600,
                              size: 16,
                              color: AppColors.white50,
                            ),
                          ),
                          SizedBox(height: 2.h),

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
    );
  }


  updateRoadMap(
      AddressModel source,
      AddressModel destination,
      GoogleMapController? mapController,
    ) async {

    logd(AppLocalizations.of(context)!.logStepArrived);
    final response = await MapService.drawRoad(source, destination);

    if(response != null) {

      logd("estimated duration value :${response["durationInSecond"]}");

      CreateOrderModel order = CreateOrderModel(
        natureId: '',
        elements: [],
        recoveryAddress: source                                                               ,
        deliveryAddress: destination,
        estimatedDuration: response["durationInSecond"],
        distance: double.parse(response["distance"].toString()),
        price: ref.read(createOrderNotifier.notifier).calculateDistancePrice(double.parse(response["distance"].toString())),
        polylines: {}..add(
          Polyline(
            polylineId: PolylineId('route'),
            points: response["points"],
            color: AppColors.orange700,
            width: 3,
          ),
        ),
        markers: {}..addAll(response["markers"]),
      );
      ref.read(createOrderNotifier.notifier).setCompleteOrder(order);

      updateCameraLocation(LatLng(source.lat, source.lng), LatLng(destination.lat, destination.lng), _mapController);

    }

  }
  // add order creation methods
  addOrderCreationMethods(UserModel user) async{

    setState(() {
      loading = true;
    });
    final orderController = ref.read(orderControllerProvider);
    final createOrder = ref.watch(createOrderNotifier);
    final paymentController = ref.read(paymentControllerProvider);

    // upload photos to storage
    List<String> photoUrls = [];
    if (_photos.isNotEmpty) {
      for (var photo in _photos) {
        String? url = await uploadFileToFirebaseStorage(File(photo.path));
        photoUrls.add(url);
      }
    }

    Map<String, dynamic> data = {
      "user_id": user.id,
      "nature_id": createOrder.natureId,
      "start_name": createOrder.recoveryAddress!.address,
      "start_longitude": createOrder.recoveryAddress!.lng,
      "start_latitude": createOrder.recoveryAddress!.lat,
      "destination_name": createOrder.deliveryAddress!.address,
      "destination_longitude": createOrder.deliveryAddress!.lng,
      "destination_latitude": createOrder.recoveryAddress!.lat,
      "height": createOrder.height,
      "width": createOrder.width,
      "length": createOrder.length,
      "weight": convertirPoids(createOrder.weight!),
      "weight_unit": "kg",
      "type": "carton",
      "volume": convertirVolume(createOrder.volumePlage!),
      "description": _descriptionController.text,
      "estimated_time": createOrder.estimatedDuration,
      "estimated_price": createOrder.price.toString(),
      "estimated_distance": createOrder.distance.toString(),
      "is_reserved": isReservation,
      "reservation_date":isReservation ? _reservationDateController.text:null,
      "reservation_time":isReservation ? _reservationTimeController.text:null,
      "expected_delivery_date": "2025-04-17",
      "expected_delivery_time": "14:00",
      "floor_number": createOrder.nbrEtage,
      "photo_1_url": photoUrls[0],
      "photo_2_url": photoUrls.length>1? photoUrls[1]: null,
      "help_loading": helpToChargement,
      "status": "pending",
      "transporter_id": null,
      "constituants": convertirEnConstituants(createOrder.elements),
      "name":_autresController.text
    };


    logd("Data to send: $data");

    FetchData f = await orderController.addOrder(data);

    if (f.data != null) {
      logd("Order created successfully: ${f.data}");

      // create payment
      FetchData fetchData = await paymentController.createPayment(
        {
          "amount": createOrder.price,
          "order_id": (f.data["data"])["id"],
        }
      );
      logd("Payment creation response: ${fetchData.data}");


      if(fetchData.data != null) {
        logd("Payment created successfully: ${fetchData.data}");


        logd("Initializing payment sheet with secret: ${fetchData.data["secret"]}");
        // init payment sheet
        if(!mounted) return ;
        String result = await StripeService.initPaymentSheet(context, fetchData.data["secret"], user);

        if(result == "success") {
          progressValue = 1;

          logd("Payment sheet initialized successfully");
          // show success dialog
          if(!mounted) return ;
          Loading.toast(text: AppLocalizations.of(context)!.paymentSuccessToast);

          // dispose order creation notifier
          ref.read(createOrderNotifier.notifier).dispose();
          // navigate to successful order page
          context.go(AppRoute.successfulOrder,extra: {
            "order_id": (f.data["data"])["id"],
            "order_code": (f.data["data"])["code"],
          });
        } else {
          setState(() {
            loading = false;
          });
          logd("Error initializing payment sheet: $result");
          // showErrorDialog(context, result);
          if(!mounted) return ;
          Loading.toast(text: AppLocalizations.of(context)!.paymentInitError);
        }

      } else {
        logd("Error creating payment: ${fetchData.error}");
        // showErrorDialog(context, fetchData.error!);
      }

      setState(() {
        loading = false;
      });

    } else {
      logd("Error creating order: ${f.error}");
    //  showErrorDialog(context, f.error!);
    }


  }


  showCategoriesColis() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder:
          (context) => SizedBox(
            width: double.infinity,
            child: SingleChildScrollView(
              child: Consumer(
                  builder: (context,ref,child){

                    final createOrder = ref.watch(createOrderNotifier);
                    return Column(
                      children: [
                        Container(
                          height: 4,
                          width: 32,
                          margin: EdgeInsets.symmetric(vertical: 2.h),
                          decoration: BoxDecoration(
                            color: AppColors.orange700,
                            borderRadius: BorderRadius.circular(100),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 5.w),
                          child: AppText(
                            AppLocalizations.of(context)!.categoryLabel,
                            size: 16,
                            weight: FontWeight.w600,
                          ),
                        ),

                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 5.w,
                            vertical: 2.h,
                          ),
                          child:
                          natures == null
                              ? Center(child: CircularProgressIndicator())
                              : GridView.builder(
                            shrinkWrap: true,
                            gridDelegate:
                            SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 6.0,
                              mainAxisSpacing: 6.0,
                              childAspectRatio: 1.4,
                            ),
                            itemCount: natures!.length,
                            itemBuilder:
                                (context, index) => InkWell(
                              borderRadius: BorderRadius.circular(4),
                              onTap: () {
                                context.pop();
                                ref.read(createOrderNotifier.notifier).setNatureElements([]);
                                showNatureColis(natures![index]);
                                ref.read(createOrderNotifier.notifier).setNatureId(natures![index].id!);
                              },
                              child: Container(
                                height: 120,
                                padding: EdgeInsets.symmetric(
                                  vertical: 2.h,
                                ),
                                decoration: BoxDecoration(
                                  color: createOrder.natureId==natures?[index].id!? AppColors.orange700:Colors.transparent,
                                  border: Border.all(
                                    color: AppColors.black200,
                                    width: 2,
                                  ),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Column(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    natures?[index].imageUrl == null
                                        ? Assets.svgs.chair.svg()
                                        : Image.network(
                                      natures![index].imageUrl!,
                                      width: 60,height: 60,
                                    ),
                                    AppText(
                                      natures?[index].name ?? '...',
                                      size: 11,
                                      color: AppColors.black500,
                                      weight: FontWeight.w700,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  }
              ),
            ),
          ),
    );
  }

  showNatureColis(Nature nature) {

    List<String> selectedElements = [] ;
    List<Constituant> searchConstituants = [];
    final TextEditingController _searchController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder:
          (context) => SizedBox(
            width: double.infinity,
            child: Padding(
              padding:  EdgeInsets.only(bottom:MediaQuery.of(context).viewInsets.bottom ),
              child: SingleChildScrollView(
                child: Consumer(builder: (context, ref, child){
                  final createSheetOrder = ref.watch(createOrderNotifier);
                  return StatefulBuilder(builder: (context,setState){
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Container(
                            height: 4,
                            width: 32,
                            margin: EdgeInsets.symmetric(vertical: 2.h),
                            decoration: BoxDecoration(
                              color: AppColors.orange700,
                              borderRadius: BorderRadius.circular(100),
                            ),
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            IconButton(
                              onPressed: () {
                                context.pop();
                                showCategoriesColis();
                              },
                              icon: Icon(Icons.arrow_back, color: AppColors.orange700),
                            ),

                            IconButton(
                              onPressed: () {
                                context.pop();
                              },
                              icon: Icon(Icons.arrow_forward, color: AppColors.orange700),
                            ),
                          ],
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 5.w,
                            vertical: 2.h,
                          ),
                          child: AppText(
                            AppLocalizations.of(context)!.natureQuestion,
                            size: 16,
                            weight: FontWeight.w600,
                            align: TextAlign.center,
                          ),
                        ),

                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 5.w),
                          child: TextFormField(
                            controller: _searchController,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(color: AppColors.black100),
                              ),
                              hintText: AppLocalizations.of(context)!.searchPlaceholder,
                              prefixIcon: Icon(
                                Icons.search,
                                color: AppColors.black500,
                              ),
                            ),
                            onChanged: (value) {
                              logd("searching for $value");
                              logd("results: ${nature.constituants?.where((element) => element.name!.toLowerCase().contains(value.toLowerCase())).toList()}");
                              logd(searchConstituants);
                              setState(() {
                                searchConstituants = nature.constituants?.where((element) => element.name!.toLowerCase().contains(value.toLowerCase())).toList() ?? [];
                              });
                            },
                          ),
                        ),

                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 5.w,
                            vertical: 2.h,
                          ),
                          child: _searchController.text.isNotEmpty && searchConstituants.isNotEmpty?
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: List.generate(
                              searchConstituants.length,
                                  (index) => InkWell(
                                borderRadius: BorderRadius.circular(16),
                                onTap: () {
                                  setState(() {
                                    category = nature.name;
                                    colisType = searchConstituants[index].name;
                                  });
                                  if(selectedElements.contains(searchConstituants[index].id)){
                                    setState(() {
                                      selectedElements.removeWhere((element)=>element==searchConstituants[index].id);
                                    });
                                  }else{
                                    setState(() {
                                      selectedElements.add(searchConstituants[index].id!);
                                    });
                                  }

                                  logd(selectedElements);
                                  ref.read(createOrderNotifier.notifier).setNatureElements(selectedElements);
                                  //  context.pop();
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 4,
                                    horizontal: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    color:createSheetOrder.elements.contains(searchConstituants[index].id)? AppColors.orange700:Colors.transparent,
                                    border: Border.all(
                                      color: AppColors.orange700,
                                      width: 1.5,
                                    ),
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.circle,
                                        color: createSheetOrder.elements.contains(searchConstituants[index].id!)? Colors.white:AppColors.black500,
                                        size: 8,
                                      ),
                                      Flexible(
                                        child: Padding(
                                          padding: const EdgeInsets.only(left: 10),
                                          child: AppText(
                                            searchConstituants[index].name ?? '...',
                                            size: 16,
                                            color:createSheetOrder.elements.contains(searchConstituants[index].id!)? Colors.white:AppColors.black500,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ): Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: List.generate(
                              (nature.constituants ?? []).length,
                                  (index) => InkWell(
                                borderRadius: BorderRadius.circular(16),
                                onTap: () {
                                  setState(() {
                                    category = nature.name;
                                    colisType = nature.constituants?[index].name;
                                  });
                                  if(selectedElements.contains(nature.constituants?[index].id)){
                                    setState(() {
                                      selectedElements.removeWhere((element)=>element==nature.constituants?[index].id);
                                    });
                                  }else{
                                    setState(() {
                                      selectedElements.add(nature.constituants![index].id!);
                                    });
                                  }

                                  logd(selectedElements);
                                  ref.read(createOrderNotifier.notifier).setNatureElements(selectedElements);
                                  //  context.pop();
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 4,
                                    horizontal: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    color:createSheetOrder.elements.contains(nature.constituants?[index].id)? AppColors.orange700:Colors.transparent,
                                    border: Border.all(
                                      color: AppColors.orange700,
                                      width: 1.5,
                                    ),
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.circle,
                                        color: createSheetOrder.elements.contains(nature.constituants![index].id!)? Colors.white:AppColors.black500,
                                        size: 8,
                                      ),
                                      Flexible(
                                        child: Padding(
                                          padding: const EdgeInsets.only(left: 10),
                                          child: AppText(
                                            nature.constituants![index].name ?? '...',
                                            size: 16,
                                            color: createSheetOrder.elements.contains(nature.constituants![index].id!)? Colors.white:AppColors.black500,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  });
                }),
              ),
            ),
          ),
    );
  }

  _chooseLocation(bool isRecoveryAddress){
    List<Prediction> predictions = [];
    final TextEditingController controller = TextEditingController();

    showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        builder: (context){
          return DraggableScrollableSheet(
              initialChildSize: 0.9,
              minChildSize: 0.9,
              maxChildSize: 0.9,
              expand: false,
              builder: (_,scrollController){
                return StatefulBuilder(
                    builder: (context,setState){

                  return Container(
                      padding: EdgeInsets.only(
                        top: 2.h,
                        left: 5.w,
                        right: 5.w,
                        bottom: MediaQuery.of(context).viewInsets.bottom + 5.h,

                  ),
                   decoration: BoxDecoration(
                     borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                     color: Colors.white
                   ),
                    child: SingleChildScrollView(
                      controller: scrollController,

                      child: Column(

                        children: [
                          Center(
                            child: Container(
                              width: 32,
                              height: 4,
                              margin: EdgeInsets.only(bottom: 12),
                              decoration: BoxDecoration(
                                color: AppColors.orange50,
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),

                          // text
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [

                              isRecoveryAddress?
                              Container(
                                height: 26,
                                width: 26,
                                decoration: BoxDecoration(
                                  color:
                                  AppColors
                                      .black50,
                                  borderRadius:
                                  BorderRadius.circular(
                                    100,
                                  ),
                                ),
                                child: Image.asset(
                                  '${AppConstants.IMAGESBASE}package_image.png',
                                ),
                              )
                                  :
                              Container(
                                    height: 26,
                                    width: 26,
                                    decoration: BoxDecoration(
                                    color:
                                    AppColors
                                        .orange700,
                                    borderRadius:
                                    BorderRadius.circular(100),
                                    ),
                                    child: Image.asset('${AppConstants.IMAGESBASE}delivery-car.png',),
                                    ),
                              SizedBox(width: 3.w,),
                              AppText(isRecoveryAddress? AppLocalizations.of(context)!.recoveryAddress : AppLocalizations.of(context)!.destinationPointAddress,weight: FontWeight.bold,size: 17,),
                            ],
                          ),
                          SizedBox(height: 1.h,),
                          TextField(
                            controller: controller,
                            autofocus: true,
                            decoration: InputDecoration(
                                hintText: AppLocalizations.of(context)!.searchPlaceholder,
                                prefixIcon: Icon(Icons.search),
                                contentPadding: EdgeInsets.symmetric(vertical: 10),
                                suffixIcon: controller.text.isNotEmpty
                                    ? IconButton(
                                  onPressed: ()async{
                                    controller.clear();
                                    List<Prediction> pds = await MapService.autocompletePlaces(" ");
                                    setState((){
                                      predictions = pds;
                                    });
                                  },
                                  icon: Icon(Icons.clear),

                                ):null

                            ),
                            onChanged: (value)async{
                              List<Prediction> pds = await MapService.autocompletePlaces(value);
                              setState((){
                                predictions = pds;
                              });
                            },
                          ),

                          SizedBox(height: 10,),

                          SizedBox(
                            height: 250,
                            child: ListView.builder(
                              itemCount: predictions.length,
                                itemBuilder: (context,index){
                                final location = predictions[index];
                                final mainText = location.structuredFormatting?.mainText ?? '';
                                final secondaryText = location.structuredFormatting?.secondaryText ?? '';
                                return ListTile(
                                  leading: Icon(Icons.location_on_outlined),
                                  title: AppText(mainText, weight: FontWeight.bold,),
                                  subtitle: AppText(secondaryText),
                                  onTap: () async{
                                    shutKeyBoard(context);
                                    final details = await MapService.fetchPlaceDetails(location.placeId!,"$mainText,$secondaryText");
                                    if(details != null){
                                      final AddressModel addressModel = AddressModel(address: "$mainText,$secondaryText", lat: details.lat, lng: details.lng, placeId: location.placeId);
                                      if(isRecoveryAddress){
                                        ref.read(createOrderNotifier.notifier).setRecoveryAddress(addressModel);
                                      }else{
                                        ref.read(createOrderNotifier.notifier).setDeliveryAddress(addressModel);
                                      }
                                      final order = ref.watch(createOrderNotifier);
                                      if(_mapController != null && order.recoveryAddress != null && order.deliveryAddress != null){
                                        updateRoadMap(order.recoveryAddress!, order.deliveryAddress!, _mapController);
                                      }

                                      context.pop();
                                    }

                                  },
                                );
                                }
                            ),
                          ),

                        ],
                      ),
                    ),
                  );

                      }
                );
              }
          );
        }
    );
  }



  Future<void> updateCameraLocation(
      LatLng source,
      LatLng destination,
      GoogleMapController? mapController,
      ) async {
    if (mapController == null) return;

    LatLngBounds bounds;

    if (source.latitude > destination.latitude &&
        source.longitude > destination.longitude) {
      bounds = LatLngBounds(southwest: destination, northeast: source);
    } else if (source.longitude > destination.longitude) {
      bounds = LatLngBounds(
          southwest: LatLng(source.latitude, destination.longitude),
          northeast: LatLng(destination.latitude, source.longitude));
    } else if (source.latitude > destination.latitude) {
      bounds = LatLngBounds(
          southwest: LatLng(destination.latitude, source.longitude),
          northeast: LatLng(source.latitude, destination.longitude));
    } else {
      bounds = LatLngBounds(southwest: source, northeast: destination);
    }

    CameraUpdate cameraUpdate = CameraUpdate.newLatLngBounds(bounds, 50);

    return checkCameraLocation(cameraUpdate, mapController);
  }

  Future<void> checkCameraLocation(
      CameraUpdate cameraUpdate, GoogleMapController mapController) async {
    mapController.animateCamera(cameraUpdate);
    LatLngBounds l1 = await mapController.getVisibleRegion();
    LatLngBounds l2 = await mapController.getVisibleRegion();

    if (l1.southwest.latitude == -90 || l2.southwest.latitude == -90) {
      return checkCameraLocation(cameraUpdate, mapController);
    }
  }

  Future<void> _pickImages(ImageSource source) async {
    final ImagePicker _picker = ImagePicker();
    if (_photos.length >= 2) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.maxPhotosMessage)),
      );
      return;
    }

    final XFile? pickedFile = await _picker.pickImage(source: source);
    if (pickedFile == null) return;

    final File file = File(pickedFile.path);
    final int sizeInBytes = await file.length();

    if (sizeInBytes > 3 * 1024 * 1024) {
      Loading.toast(text: AppLocalizations.of(context)!.imageTooLarge);
      return;
    }

    setState(() {
      _photos.add(pickedFile);
    });
  }


  List<Constituant> getElementsObjects() {
    final createOrder = ref.read(createOrderNotifier);
    if (createOrder.natureId != "" && createOrder.elements.isNotEmpty) {
      List<Constituant> constituants = [];
      natures!.forEach((nature) {
        if (nature.id == createOrder.natureId) {
          nature.constituants?.forEach((element) {
            if (createOrder.elements.contains(element.id)) {
              constituants.add(element);
            }
          });
        }
      });
      return constituants;
    } else {
      return [];
    }
  }


// handle date picker
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: reservationDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != reservationDate) {

      if(picked.isBefore(DateTime.now())) {
        Loading.toast(text: AppLocalizations.of(context)!.reservationDatePastError);
      }else{
        setState(() {
          reservationDate = picked;
          _reservationDateController.text = "${picked.year}-${picked.month}-${picked.day}";
        });
      }
    }
  }

  TimeOfDay reservationTime = TimeOfDay.now();

  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: reservationTime,
    );
    if (picked != null && picked != reservationTime) {
      setState(() {
        reservationTime = picked;
        _reservationTimeController.text = "${reservationTime.hour}:${reservationTime.minute}";
      });
    }
  }


  String? convertirPoids(String input) {
    final mapping = {
      "Moins de 100 kg": "0-100",
      "100 à 300 kg": "100-300",
      "300 à 500kg": "300-500",
      "500 à 1000kg": "500-1000",
      "Plus de 1000 kg": "1000",
    };
    return mapping[input];
  }

  String? convertirVolume(String input) {
    final mapping = {
      "1 à 3 m³": "1-3",
      "3 à 5m³": "3-5",
      "5 à 7m³": "5-7",
      "7 à 10m³": "7-10",
      "10 à 20m³": "10-20",
      "Plus de 20m³": "20",
    };
    return mapping[input];
  }

  List<Map<String, String>> convertirEnConstituants(List<String> ids) {
    return ids.map((id) => {"constituant_id": id}).toList();
  }



}
