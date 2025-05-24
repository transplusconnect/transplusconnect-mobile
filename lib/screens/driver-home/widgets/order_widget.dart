import 'package:flutter/material.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/widgets/app_button.dart';
import 'package:transplusconnect/core/widgets/app_text.dart';
import 'package:transplusconnect/gen/assets.gen.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';
import 'package:transplusconnect/screens/home/widgets/delivery_widget.dart';

class OrderWidget extends StatefulWidget {
  const OrderWidget({super.key, required this.orderState});
  final OrderState orderState;

  @override
  State<OrderWidget> createState() => _OrderWidgetState();
}

class _OrderWidgetState extends State<OrderWidget> {
  OrderState? myOrderState;
  @override
  void initState() {
    myOrderState = widget.orderState;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    return Container(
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
              DeliveryIDWidget(),

              // order State container
              OrderContainerShowState(orderState: myOrderState!),
            ],
          ),
          DeliveryWithdrawalDepositPoints(),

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
                        orderDetail(
                          title: 'Fauteuil',
                          image: Assets.svgs.orderNature,
                        ),
                        orderDetail(title: '10 kg', image: Assets.svgs.weigth),
                        orderDetail(
                          title: '2 étages',
                          image: Assets.svgs.etage,
                        ),
                      ],
                    ),
                  ),
                ),
                if (widget.orderState == OrderState.reserve)
                  Center(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        spacing: 10,
                        children: [
                          orderDetail(
                            title: '20/05/2025',
                            image: Assets.svgs.calendar,
                          ),
                          orderDetail(title: '02:00', image: Assets.svgs.time),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),

          //
          Padding(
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
                  'Lorem ipsum bla bla bla lorem ipsum',
                  size: 14,
                  weight: FontWeight.w600,
                ),
              ],
            ),
          ),

          AppButton(
            onPressed: () {
              if (myOrderState != OrderState.inAttent) {
                myOrderState = OrderState.inAttent;
                setState(() {});
              }
            },
            backgroundColor:
                myOrderState == OrderState.inAttent
                    ? AppColors.orange100
                    : null,
            title: appLocalizations.accepte,
          ),
        ],
      ),
    );
  }
}

enum OrderState { immediately, reserve, inAttent }

// order state to color
Color orderStateToColor(OrderState orderState) {
  switch (orderState) {
    case OrderState.immediately:
      return AppColors.red500;
    case OrderState.inAttent:
      return AppColors.red500;
    case OrderState.reserve:
      return AppColors.orange600;
  }
}

// state to text
String orderStateToString(BuildContext context, OrderState orderState) {
  switch (orderState) {
    case OrderState.immediately:
      return AppLocalizations.of(context)!.immediate;
    case OrderState.inAttent:
      return AppLocalizations.of(context)!.inAttent;
    case OrderState.reserve:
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
