import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:transplusconnect/core/models/order_model.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/utils/app_func.dart';
import 'package:transplusconnect/core/widgets/app_button.dart';
import 'package:transplusconnect/core/widgets/app_text.dart';
import 'package:transplusconnect/gen/assets.gen.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';
import 'package:transplusconnect/screens/home/widgets/delivery_widget.dart';

import '../../../core/apiService/parser_result.dart';
import '../../../core/config/providers.dart';
import '../../../core/config/tracking_order_service.dart';
import '../../../core/utils/loading.dart';

class OrderWidget extends ConsumerStatefulWidget {
  const OrderWidget({super.key, required this.order});
  final OrderModel order;

  @override
  ConsumerState<OrderWidget> createState() => _OrderWidgetState();
}

class _OrderWidgetState extends ConsumerState<OrderWidget> {

  bool loading = false;
  bool _loading_accept_order = false;

  OrderState? myOrderState;




  void acceptOrder (String transporterId) async {
    setState(() {
      _loading_accept_order = true;
    });
    final order = ref.read(orderControllerProvider);

    FetchData f = await order.acceptOrder(widget.order.id);

    setState(() {
      _loading_accept_order = false;
    });
    logd('accept order: $f');
    if (f.data!=null){
      if (!mounted) return;
      Loading.toast(text: AppLocalizations.of(context)!.orderAccepted, isSuccess: true);
      // create order on cloud firestore
      TrackingOrderService().createTrackingOrder(
          orderId: widget.order.id,
          transporterId:transporterId,
          departure: GeoPoint(double.parse(widget.order.locations[0].departureLatitude), double.parse(widget.order.locations[0].departureLongitude)),
          destination: GeoPoint(double.parse(widget.order.locations[0].destinationLatitude), double.parse(widget.order.locations[0].destinationLongitude))
      );
      ref.read(pendingOrderStateNotifierProvider.notifier).getPendingOrders();
      // get user transporter orders
      ref.read(userTransPorterStaterNotifier.notifier).getUserTransporter();

    }else{
      if (!mounted) return;
      Loading.toast(text: AppLocalizations.of(context)!.errorOccurred, isAlert: true , isSuccess: false);
    }
  }


  @override
  void initState() {
    super.initState();
    if(widget.order.isReserved ==1 && widget.order.status =="pending"){
      myOrderState = OrderState.reservation;
    }else{
      myOrderState = OrderState.values.firstWhere((e)=>e.name == widget.order.status);
    }
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    final userTransporter = ref.watch(userTransPorterStaterNotifier);


    return userTransporter != null?Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 15),
      margin: EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: AppColors.white50,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              DeliveryIDWidget(id: widget.order.code,),

              // order State container
              OrderContainerShowState(orderState: myOrderState!),
            ],
          ),
          loading?
              Center(child: CircularProgressIndicator(),)
              :DeliveryWithdrawalDepositPoints(withdrawalPoint: widget.order.locations[0].departure, depositPoint: widget.order.locations[0].destination,),


          //
          Padding(
            padding: const EdgeInsets.only(top: 20.0),
            child: Column(
              children: [
                Center(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        loading?Center(child: CircularProgressIndicator(),):
                        orderDetail(
                          title: widget.order.nature.name,
                          image: Assets.svgs.orderNature,
                        ),
                        orderDetail(title: '${widget.order.weight}${widget.order.weightUnit}', image: Assets.svgs.weigth),
                        if(widget.order.floorNumber!=null)
                          orderDetail(
                          title: '${widget.order.floorNumber!}',
                          image: Assets.svgs.etage,
                         ),
                      ],
                    ),
                  ),
                ),
                if (myOrderState == OrderState.reservation)
                  Center(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        spacing: 10,
                        children: [
                          orderDetail(
                            title: widget.order.expectedDeliveryDate?? appLocalizations.notSpecified,
                            image: Assets.svgs.calendar,
                          ),
                          orderDetail(title: widget.order.expectedDeliveryTime?? appLocalizations.notSpecified, image: Assets.svgs.time),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),

          //
          widget.order.description != null?Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  '${appLocalizations.additionnalDescription} :',
                  size: 13,
                  color: AppColors.black300,
                ),
                AppText(
                  widget.order.description!,
                  size: 14,
                  weight: FontWeight.w600,
                ),
              ],
            ),
          ):SizedBox(),

          myOrderState == OrderState.pending || myOrderState == OrderState.reservation?AppButton(
            loading: _loading_accept_order,
            onPressed: () {
              if(userTransporter.isAccountValidated != null && userTransporter.isAccountValidated == 1){
                acceptOrder(userTransporter.id);
              }else{
                Loading.toast(text: appLocalizations.accountNotValidated, isAlert: true, isSuccess: false);
              }
            },
            backgroundColor:
              userTransporter.isAccountValidated != null && userTransporter.isAccountValidated==1
                    ? AppColors.orange700
                    : AppColors.orange100,
            title: appLocalizations.accepte,
          ):SizedBox(),
        ],
      ),
    ):Center(child: CircularProgressIndicator(),);
  }
}

enum OrderState {
  pending, // En attente
  accepted, // Accepté
  on_road ,// Réservation
  on_delivery, // En chemin
  delivered, // Livré
  reservation,
}

// order state to color
Color orderStateToColor(OrderState orderState) {
  switch (orderState) {
    case OrderState.pending:
      return AppColors.red500;
    case OrderState.on_road:
      return AppColors.brown;
    case OrderState.reservation:
      return AppColors.orange600;
    case OrderState.delivered:
      return AppColors.green500;
    case OrderState.accepted:
      return AppColors.indigo;
    case OrderState.on_delivery:
      return AppColors.orange600;
  }
}

// state to text
String orderStateToString(BuildContext context, OrderState orderState) {
  switch (orderState) {
    case OrderState.accepted:
      return AppLocalizations.of(context)!.accepted;

    case OrderState.delivered:
      return AppLocalizations.of(context)!.delivered;

    case OrderState.on_delivery:
      return AppLocalizations.of(context)!.inProgess;

    case OrderState.on_road:
      return AppLocalizations.of(context)!.inRoad;

    case OrderState.pending:
      return AppLocalizations.of(context)!.inAttent;

    case OrderState.reservation:
      return AppLocalizations.of(context)!.reservation;
  }
}

class OrderContainerShowState extends StatelessWidget {
  const OrderContainerShowState({super.key, required this.orderState});
  final OrderState orderState;
  @override
  Widget build(BuildContext context) {
    return // Order State container
    Container(
      height: 21,
      padding: EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: orderStateToColor(orderState),
      ),
      child: Center(
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 5),
              child: Icon(Icons.circle, color: AppColors.white50, size: 8),
            ),
            AppText(
              orderStateToString(context, orderState),
              weight: FontWeight.w700,
              size: 11,
              color: AppColors.white50,
            ),
          ],
        ),
      ),
    );
  }
}

Widget orderDetail({required String title, required SvgGenImage image}) {
  return Row(
    children: [
      image.svg(),
      Padding(
        padding: const EdgeInsets.only(left: 8.0),
        child: AppText(title, weight: FontWeight.w600, size: 16),
      ),
    ],
  );
}
