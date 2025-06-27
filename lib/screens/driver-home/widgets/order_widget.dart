import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:transplusconnect/core/models/location_model.dart';
import 'package:transplusconnect/core/models/nature_model.dart';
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
  LocationModel? orderLocation;
  Nature? orderNature;

  void getOrderNature () async {
    setState(() {
      loading = true;
    });

    final nature = ref.read(natureController);
    FetchData f = await nature.getNature(widget.order.id);

    setState(() {
      loading = false;
    });
    if(f.data !=null){
      orderNature = Nature.fromMap(f.data);
    }else{
      if (!mounted) return;
      Loading.toast(text: AppLocalizations.of(context)!.errorOccurred, isAlert: true , isSuccess: false);
    }
  }

  void getOrderLocations () async {
    setState(() {
      loading = true;
    });
    final order = ref.read(orderControllerProvider);

    FetchData f = await order.getOrderLocations(widget.order.id);

    setState(() {
      loading = false;
    });
    logd('get order locations: $f');
    if (f.data!=null){
      orderLocation = LocationModel.fromJson(f.data["data"][0]);

    }else{
      if (!mounted) return;
      Loading.toast(text: AppLocalizations.of(context)!.errorOccurred, isAlert: true , isSuccess: false);
    }
  }

  void acceptOrder () async {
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
      Loading.toast(text: "Commande acceptée", isSuccess: true);
    }else{
      if (!mounted) return;
      Loading.toast(text: AppLocalizations.of(context)!.errorOccurred, isAlert: true , isSuccess: false);
    }
  }


  @override
  void initState() {
    super.initState();
    getOrderLocations();
    getOrderNature();
    if(widget.order.isReserved ==1){
      myOrderState = OrderState.reservation;
    }else{
      myOrderState = OrderState.values.firstWhere((e)=>e.name == widget.order.status);
    }
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    final user = ref.watch(userStateNotifier);
    return user!=null?Container(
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
              :orderLocation!=null
                ?DeliveryWithdrawalDepositPoints(withdrawalPoint: orderLocation!.departure, depositPoint: orderLocation!.destination,)
                :SizedBox(),

          //
          Padding(
            padding: const EdgeInsets.only(top: 20.0),
            child: Column(
              children: [
                Center(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: 10,
                      children: [
                        loading?Center(child: CircularProgressIndicator(),):
                        orderNature!=null? orderDetail(
                          title: orderNature!.name!,
                          image: Assets.svgs.orderNature,
                        ):SizedBox(),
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
                            title: widget.order.expectedDeliveryDate,
                            image: Assets.svgs.calendar,
                          ),
                          orderDetail(title: widget.order.expectedDeliveryTime, image: Assets.svgs.time),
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

          myOrderState == OrderState.pending?AppButton(
            loading: _loading_accept_order,
            onPressed: () {
              if(user.verified){
                acceptOrder();
              }
            },
            backgroundColor:
              user.verified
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
  reservation, // Réservation
  immediately,
}

// order state to color
Color orderStateToColor(OrderState orderState) {
  switch (orderState) {
    case OrderState.immediately:
      return AppColors.red500;
    case OrderState.pending:
      return AppColors.red500;
    case OrderState.reservation:
      return AppColors.orange600;
  }
}

// state to text
String orderStateToString(BuildContext context, OrderState orderState) {
  switch (orderState) {
    case OrderState.immediately:
      return AppLocalizations.of(context)!.immediate;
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
