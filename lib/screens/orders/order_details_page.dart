import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/config/app_routes.dart';
import 'package:transplusconnect/core/models/order_model.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/widgets/circula_app_bar_botton.dart';
import 'package:transplusconnect/core/widgets/slide_widget.dart';
import 'package:transplusconnect/gen/assets.gen.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';
import 'package:transplusconnect/screens/home/widgets/delivery_widget.dart';
import 'package:transplusconnect/screens/orders/widgets/order_details_body.dart';
import 'package:transplusconnect/screens/role-choosing/choose_role.dart';

import '../../core/apiService/parser_result.dart';
import '../../core/config/providers.dart';
import '../../core/utils/app_func.dart';
import '../../core/utils/loading.dart';

class OrderDetailsPage extends StatelessWidget {
  const OrderDetailsPage({super.key, required this.order});


  final OrderModel order;
  @override
  Widget build(BuildContext context,) {
    final appLocalizations = AppLocalizations.of(context)!;

    final DeliveryState status;
    if(order.isReserved ==1){
      status = DeliveryState.reservation;
    }else{
      status = DeliveryState.values.firstWhere((e)=>e.name == order.status);
    }
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(4.0),
          child: CircularAppBarBotton(
            onTap: () {
              context.go('/');
            },
          ),
        ),
        title: Text(
          appLocalizations.orderDetails,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColors.black400,
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child:
                (status == DeliveryState.pending ||
                        status == DeliveryState.accepted)
                    ? OrderDetailsBody( order: order,)
                    : Stack(
                      children: [
                        Container(
                          height: 100.h,
                          width: 100.w,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: Assets.images.map.provider(),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        LayoutBuilder(
                          builder:
                              (
                                context,
                                constraints,
                              ) => DraggableScrollableSheet(
                                initialChildSize: 0.5,
                                maxChildSize: 1,
                                minChildSize: 0.3,
                                expand: true,
                                // snap: true,
                                // snapSizes: [60 / constraints.maxHeight, 0.5],
                                builder:
                                    (
                                      context,
                                      scrollController,
                                    ) => SingleChildScrollView(
                                      controller: scrollController,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: AppColors.white50,
                                          borderRadius: BorderRadius.only(
                                            topLeft: Radius.circular(20.sp),
                                            topRight: Radius.circular(20.sp),
                                          ),
                                        ),
                                        child: Column(
                                          children: [
                                            Container(
                                              height: 4,
                                              width: 32,
                                              margin: EdgeInsets.symmetric(
                                                vertical: 15,
                                              ),
                                              decoration: BoxDecoration(
                                                color: AppColors.orange600,
                                                borderRadius:
                                                    BorderRadius.circular(100),
                                              ),
                                            ),
                                            OrderDetailsBody(
                                              order: order,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                              ),
                        ),
                      ],
                    ),
          ),

          if (isDriver &&
              (status == DeliveryState.pending ||
                  status == DeliveryState.accepted ||
                  status == DeliveryState.on_delivery ||
                  status == DeliveryState.receive))
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 5.w),
              child: Consumer(
                  builder: (context, ref, child) {

                    final userTransporter = ref.watch(userTransPorterStaterNotifier);

                    return userTransporter!.isAccountValidated ==1?SlideButton(
                      onSlideEnd: () {
                        if(status == DeliveryState.pending) {


                          acceptOrder(ref, order.id, context.mounted, context, appLocalizations);
                        } else if (status == DeliveryState.accepted) {
                          //  context.go(AppRoute.getOrder, extra: order);
                        } else if (status == DeliveryState.on_delivery) {
                          //   context.go(AppRoute.receiveOrder, extra: order);
                        } else if (status == DeliveryState.receive) {
                          //   context.go(AppRoute.deliverOrder, extra: order);
                        }
                        context.go(AppRoute.startUpView);
                      },
                      title: slideTitle(context, state: status),
                    ):SizedBox();
                  }
              ),
            ),
        ],
      ),
    );


  }

  void acceptOrder (WidgetRef ref, String orderId, bool mounted, BuildContext context, AppLocalizations appLocalization) async {

    final order = ref.read(orderControllerProvider);
    FetchData f = await order.acceptOrder(orderId);

    logd('accept order: $f');
    if (f.data!=null){
      if (!mounted) return;
      Loading.toast(text: "Commande acceptée", isSuccess: true);
    }else{
      if (!mounted) return;
      Loading.toast(text: appLocalization.errorOccurred, isAlert: true , isSuccess: false);
    }
  }

  String slideTitle(BuildContext context, {required DeliveryState state}) {
    final appLocalizations = AppLocalizations.of(context)!;
    switch (state) {
      case DeliveryState.pending:
        return appLocalizations.slideToAccept;
      case DeliveryState.accepted:
        return appLocalizations.slideToGet;
      case DeliveryState.on_delivery:
        return appLocalizations.slideToReceive;
      case DeliveryState.receive:
        return appLocalizations.slideToDelivered;
      default:
        return '';
    }
  }
}
