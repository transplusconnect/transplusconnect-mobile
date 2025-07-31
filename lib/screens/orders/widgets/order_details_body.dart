import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/models/address_model.dart';
import 'package:transplusconnect/core/models/order_model.dart';
import 'package:transplusconnect/core/models/used_transporter_model.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/utils/app_func.dart';
import 'package:transplusconnect/core/utils/map_service.dart';
import 'package:transplusconnect/core/widgets/app_button.dart';
import 'package:transplusconnect/core/widgets/app_text.dart';
import 'package:transplusconnect/gen/assets.gen.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';
import 'package:transplusconnect/screens/home/widgets/delivery_widget.dart';
import 'package:transplusconnect/screens/orders/widgets/star_rating_widget.dart';
import 'package:transplusconnect/screens/role-choosing/choose_role.dart';

import '../../../core/apiService/parser_result.dart';
import '../../../core/config/providers.dart';
import '../../../core/utils/date.dart';
import '../../../core/utils/loading.dart';

class OrderDetailsBody extends ConsumerStatefulWidget {
  const OrderDetailsBody({super.key, required this.order});
  final OrderModel order;

  @override
  ConsumerState<OrderDetailsBody> createState() => _OrderDetailsBodyState();
}

class _OrderDetailsBodyState extends ConsumerState<OrderDetailsBody> {
  bool hasGiveOpinion = false;
  bool loading = false;
  bool reviewLoading = false;
   DeliveryState? status;
   String? estimatedDeliveryTime ;
   final TextEditingController reviewController = TextEditingController();
   final _key = GlobalKey<FormBuilderState>();
   int? rating;
   UserTransporterModel? transporterModel;


  void getDeliveryTime() async{
    setState(() {
      loading = true;
    });
      final departure = AddressModel(address: widget.order.locations[0].departure, lat: double.parse(widget.order.locations[0].departureLatitude), lng: double.parse(widget.order.locations[0].departureLongitude));
      final destination = AddressModel(address: widget.order.locations[0].destination, lat: double.parse(widget.order.locations[0].destinationLatitude), lng: double.parse(widget.order.locations[0].destinationLongitude));
      final response = await MapService.fetchDistanceAndTime(departure,destination);
      if(response!=null){
        final arrivalTime = widget.order.createdAt.add(Duration(seconds: response["durationInSecond"]));
        estimatedDeliveryTime = '${arrivalTime.hour}:${arrivalTime.minute.toString().padLeft(2,'0')}';
      }else{
        if(!mounted)return;
        Loading.toast(text: AppLocalizations.of(context)!.errorOccurred, isAlert: true , isSuccess: false);
      }

    setState(() {
      loading = false;
    });

  }

  void getTransporterInfo() async {
    setState(() {
      loading = true;
    });
    final transporter = ref.read(transporterController);
    FetchData f = await transporter.getTransporterById(widget.order.id);
    if (f.data != null) {
     transporterModel = UserTransporterModel.fromJson(f.data["data"]);
      setState(() {
        loading = false;
      });
    } else {
      if (!mounted) return;
      Loading.toast(text: AppLocalizations.of(context)!.errorOccurred, isAlert: true, isSuccess: false);
    }
  }

  void addReview() async {
    setState(() {
      reviewLoading = true;
    });
    if(rating==null){
      if(!mounted) return;
      Loading.toast(text: "Veuillez noter la commande avant de soumettre votre avis");
    }else{
      final order = ref.read(orderControllerProvider);
      FetchData f = await order.addReview(reviewController.text.trim(), rating!, widget.order.id);
      logd(f);
      setState(() {
        reviewLoading = false;
      });
      if (f.data != null) {
        setState(() {
          hasGiveOpinion = true;
        });
        if (!mounted) return;
        Loading.toast(text: "Avis publié", isSuccess: true);
      } else {
        if (!mounted) return;
        Loading.toast(text: AppLocalizations.of(context)!.errorOccurred,
            isAlert: true,
            isSuccess: false);
      }
    }

  }

  void init () async {
    getDeliveryTime();
    if(widget.order.isReserved ==1 && widget.order.status == "pending"){
      status = DeliveryState.reservation;
    }else{
      status = DeliveryState.values.firstWhere((e)=>e.name == widget.order.status);
    }


  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
     //hasGiveOpinion = widget.order.reviews.isNotEmpty ? true :false;
    init();
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    if (!isDriver && status == DeliveryState.delivered && widget.order.isReviewed==false) {
      return SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 5.w),
          child: Column(
            children: [
              AppText(
                appLocalizations.orderDelivered,
                weight: FontWeight.w600,
                size: 20,
              ),
              Padding(
                padding: const EdgeInsets.only(top: 10.0),
                child: AppText(
                  appLocalizations.orderDeliveredMsg,
                  weight: FontWeight.w400,
                  size: 16,
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(vertical: 25.0),
                child: StarRatingWidget(onChangedRate: (rate) {
                  setState(() {
                    rating = rate;
                  });
                }),
              ),

              AppText(
                appLocalizations.addOpinion,
                weight: FontWeight.w600,
                size: 14,
              ),

              Padding(
                padding: const EdgeInsets.symmetric(vertical: 15.0),
                child: FormBuilder(
                  key: _key,
                    child: FormBuilderTextField(
                      controller: reviewController,
                      name: 'review-content',
                      validator: FormBuilderValidators.required(
                        errorText: 'Veuillez ajouter un commentaire à vôtre avis'
                      ),
                      decoration: InputDecoration(
                        hintText: appLocalizations.addOpinion,
                      ),
                    ),
                )
              ),

              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20.0),
                child: AppButton(
                  loading: reviewLoading,
                  onPressed: () {
                    if(_key.currentState!.validate()){
                      if(rating==null){
                        Loading.toast(text: "Veuillez noter la commande avant de soumettre votre avis");
                      }
                      addReview();
                    }
                  },
                  title: appLocalizations.submit,
                ),
              ),

              Padding(
                padding: const EdgeInsets.only(bottom: 10.0),
                child: TextButton(
                  onPressed: () {

                  },
                  child: AppText(
                    appLocalizations.orderNoGet,
                    color: AppColors.orange700,
                    weight: FontWeight.w600,
                    size: 16,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),

              Container(height: 300, color: Colors.white),
            ],
          ),
        ),
      );
    }

    return SingleChildScrollView(
      child: status!=null? Padding(
        padding: EdgeInsets.symmetric(horizontal: 5.w),
        child: Column(
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
           if(!isDriver && status != DeliveryState.pending)
            DeliveryTransporterWidget(driverName: ""),

            if (!isDriver && !(status == DeliveryState.accepted ||
                status == DeliveryState.pending || status == DeliveryState.delivered ))
              Column(
                children: [
                  loading ?Center(child: CircularProgressIndicator(),):DeliveryOnComingTimeEstimation(
                    deliveryState: status!,
                    time: widget.order.expectedDeliveryTime ?? estimatedDeliveryTime,
                    deliveryRouteDurationEstimated: widget.order.estimatedTime,
                  ),
                ],
              ),

            Padding(
              padding: EdgeInsets.only(top: 2.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  DeliveryIDWidget(id: widget.order.code,),
                  DeliveryContainerShowState(
                    deliveryState: status!,
                  ),
                ],
              ),
            ),
            DeliveryWithdrawalDepositPoints(withdrawalPoint: widget.order.locations[0].departure, depositPoint: widget.order.locations[0].destination,),

            if (status == DeliveryState.accepted ||
                status == DeliveryState.pending)
              loading?Center(child: CircularProgressIndicator(),)
                  :
              DeliveryOnComingTimeEstimation(
                deliveryState: status!,
                time: widget.order.expectedDeliveryTime ??estimatedDeliveryTime,
                deliveryRouteDurationEstimated: widget.order.estimatedTime,
              ),

            // Package Details
            Padding(
              padding: const EdgeInsets.only(top: 25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    appLocalizations.packageDetails,
                    weight: FontWeight.w600,
                    size: 16,
                  ),

                  // nature
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: AppText(
                            '${appLocalizations.nature} :',
                            size: 13,
                            color: AppColors.black300,
                          ),
                        ),
                        Expanded(
                          child: AppText(
                            widget.order.nature.name,
                            size: 14,
                            weight: FontWeight.w600,
                            color: AppColors.black500,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // constituants
                  if(widget.order.constituants.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 45.w,
                            child: AppText(
                              '${appLocalizations.elements} :',
                              size: 13,
                              color: AppColors.black300,
                            ),
                          ),
                          for(var i = 0; i < widget.order.constituants.length; i++)
                            Expanded(
                              child: AppText(
                                widget.order.constituants[i].name,
                                size: 14,
                                weight: FontWeight.w600,
                                color: AppColors.black500,
                              ),
                            ),
                        ],
                      ),
                    ),

                  // weight
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: AppText(
                            '${appLocalizations.weight} :',
                            size: 13,
                            color: AppColors.black300,
                          ),
                        ),
                        Expanded(
                          child: AppText(
                            "${widget.order.weight} kg",
                            size: 14,
                            weight: FontWeight.w600,
                            color: AppColors.black500,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // help to decharge/charge
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: AppText(
                            '${appLocalizations.helpToChargeDecharge} :',
                            size: 13,
                            color: AppColors.black300,
                          ),
                        ),
                        Expanded(
                          child: AppText(
                            widget.order.helpLoading ==1? appLocalizations.yes:appLocalizations.no,
                            size: 14,
                            weight: FontWeight.w600,
                            color: AppColors.black500,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // number etages
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: AppText(
                            '${appLocalizations.nbEtages} :',
                            size: 13,
                            color: AppColors.black300,
                          ),
                        ),
                        Expanded(
                          child: AppText(
                            widget.order.floorNumber!=null? widget.order.floorNumber.toString():'0',
                            size: 14,
                            weight: FontWeight.w600,
                            color: AppColors.black500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // reservation details


                  if(widget.order.isReserved==1)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            width: 45.w,
                            child: AppText(
                              'Date de récupération',
                              weight: FontWeight.w400,
                              size: 13,
                              color: AppColors.black300,
                            ),
                          ),
                          SizedBox(
                            width: 45.w,
                            child: AppText(
                              widget.order.expectedDeliveryDate,
                              weight: FontWeight.w600,
                              size: 14,
                            ),
                          ),
                        ],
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
                            'Heure de récupération',
                            weight: FontWeight.w400,
                            size: 13,
                            color: AppColors.black300,
                          ),
                        ),
                        SizedBox(
                          width: 45.w,
                          child: AppText(
                            estimatedDeliveryTime!=null? estimatedDeliveryTime! : widget.order.expectedDeliveryTime ?? "-",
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
                          'Hauteur:',
                          weight: FontWeight.w400,
                          size: 13,
                          color: AppColors.black300,
                        ),
                      ),
                      SizedBox(
                        width: 45.w,
                        child: AppText(
                          widget.order.length !=null?  widget.order.length.toString() : "",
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
                          'Longueur:',
                          weight: FontWeight.w400,
                          size: 13,
                          color: AppColors.black300,
                        ),
                      ),
                      SizedBox(
                        width: 45.w,
                        child: AppText(
                          widget.order.height !=null?  widget.order.height.toString() : "",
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
                          'Largeur:',
                          weight: FontWeight.w400,
                          size: 13,
                          color: AppColors.black300,
                        ),
                      ),
                      SizedBox(
                        width: 45.w,
                        child: AppText(
                          widget.order.width !=null?  widget.order.width.toString() : "",
                          weight: FontWeight.w600,
                          size: 14,
                        ),
                      ),
                    ],
                  ),

                  // Description additionnal
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: AppText(
                            '${appLocalizations.additionnalDescription} :',
                            size: 13,
                            color: AppColors.black300,
                          ),
                        ),
                        Expanded(
                          child: widget.order.description!=null? AppText(
                            widget.order.description!,
                            size: 14,
                            weight: FontWeight.w600,
                            color: AppColors.black500,
                          ):SizedBox(),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Image
            /*if (status != DeliveryState.pending &&
                status != DeliveryState.accepted)*/
              Padding(
                padding: const EdgeInsets.only(top: 25.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  spacing: 10,
                  children: [
                    Container(
                      height: 140,
                      width: 43.w,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          fit: BoxFit.cover,
                          image: NetworkImage(
                            widget.order.photo1Url,),
                        ),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    widget.order.photo2Url!=null?Container(
                      height: 140,
                      width: 43.w,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          fit: BoxFit.cover,
                          image: NetworkImage(
                            widget.order.photo2Url,),
                        ),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ):SizedBox(),
                  ],
                ),
              ),

            // Delivery History
            Padding(
              padding: const EdgeInsets.only(top: 25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    appLocalizations.history,
                    weight: FontWeight.w600,
                    size: 16,
                  ),

                  // history
                  Padding(
                    padding: const EdgeInsets.only(top: 15),
                    child: Stack(
                      children: [
                        SizedBox(height: 207),
                        Positioned(
                          top: 8,
                          left: 18,
                          child: VerticalDashedLine(
                            height: 180,
                            width: 2,
                            dashHeight: 10,
                            dashGap: 5,
                            borderRadius: 10,
                            color: AppColors.black100,
                          ),
                        ),

                        SizedBox(
                          height: 207,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _buildHistoryItem(
                                title: appLocalizations.created,
                                date: formatDateTime(
                                  widget.order.createdAt,
                                ),
                              ),
                              _buildHistoryItem(
                                title: appLocalizations.accepted,
                                date: status !=
                                    DeliveryState.pending && widget.order.acceptedAt!=null
                                    ? formatDateTime(DateTime.parse(widget.order.acceptedAt!))
                                    : null,
                              ),
                              _buildHistoryItem(
                                title: appLocalizations.recover,
                                subtitle:
                                    (status !=
                                                DeliveryState.pending &&
                                            status !=
                                                DeliveryState.accepted &&
                                            status !=
                                                DeliveryState.on_road)
                                        ? widget.order.locations[0].departure.length >18 ? '${widget.order.locations[0].departure.substring(0,18).trimRight()}...':widget.order.locations[0].departure
                                        : null,
                                date:
                                    (status !=
                                                DeliveryState.pending &&
                                            status !=
                                                DeliveryState.accepted &&
                                            status !=
                                                DeliveryState.on_road &&
                                            widget.order.retrievedAt!=null)
                                        ? formatDateTime(DateTime.parse(widget.order.retrievedAt!))
                                        : null,
                              ),
                              _buildHistoryItem(
                                title: appLocalizations.delivered,
                                subtitle:
                                    (status !=
                                                DeliveryState.pending &&
                                            status !=
                                                DeliveryState.accepted &&
                                            status !=
                                            DeliveryState.on_road &&
                                            status !=
                                                DeliveryState.on_delivery
                                            )
                                        ? widget.order.locations[0].destination.length >18 ? '${widget.order.locations[0].destination.substring(0,18).trimRight()}...':widget.order.locations[0].destination
                                        : null,
                                date:
                                    (status !=
                                                DeliveryState.pending &&
                                            status !=
                                                DeliveryState.accepted &&
                                            status !=
                                                DeliveryState.on_road &&
                                        status !=
                                            DeliveryState.on_delivery
                                        && widget.order.deliveredAt!=null
                                    )
                                        ? formatDateTime(DateTime.parse(widget.order.deliveredAt!))
                                        : null,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // payment
            Padding(
              padding: const EdgeInsets.only(top: 20, bottom: 20),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        appLocalizations.payment,
                        weight: FontWeight.w600,
                        size: 16,
                      ),
                      AppText('Stripe', size: 14),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ):Center(
        child: CircularProgressIndicator(),
      ),
    );
  }

  Widget _buildHistoryItem({
    required String title,
    String? subtitle,
    String? date,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 5),
                child: CircleAvatar(
                  backgroundColor: AppColors.orange700,
                  radius: 18,
                  child: Assets.svgs.packWhite.svg(),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AppText(title, size: 13, color: AppColors.black500),
                  if (subtitle != null)
                    AppText(
                      subtitle,
                      weight: FontWeight.w700,
                      size: 13,
                      color: AppColors.black500,
                    ),
                ],
              ),
            ],
          ),
        ),
        AppText(date ?? '-', size: 14, weight: FontWeight.w600),
      ],
    );
  }
}

class VerticalDashedLine extends StatelessWidget {
  final double height;
  final double width;
  final double dashGap;
  final double dashHeight;
  final double borderRadius;
  final Color color;

  const VerticalDashedLine({
    super.key,
    required this.height,
    required this.width,
    required this.color,
    this.dashGap = 4,
    this.dashHeight = 4,
    this.borderRadius = 5,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: CustomPaint(
        painter: _DashedLinePainter(
          color: color,
          dashWidth: width,
          dashGap: dashGap,
          dashHeight: dashHeight,
          borderRadius: borderRadius,
        ),
      ),
    );
  }
}

class _DashedLinePainter extends CustomPainter {
  final Color color;
  final double dashWidth;
  final double dashHeight;
  final double dashGap;
  final double borderRadius;

  _DashedLinePainter({
    required this.color,
    this.dashWidth = 2,
    this.dashHeight = 4,
    this.dashGap = 4,
    this.borderRadius = 5,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint =
        Paint()
          ..color = color
          ..strokeWidth = dashWidth;

    double startY = 0;
    while (startY < size.height) {
      final rrect = RRect.fromRectAndRadius(
        Rect.fromLTWH(0, startY, dashWidth, dashHeight),
        Radius.circular(borderRadius),
      );
      canvas.drawRRect(rrect, paint);
      startY += dashHeight + dashGap;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
