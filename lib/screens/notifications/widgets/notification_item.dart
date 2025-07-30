import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/apiService/parser_result.dart';
import 'package:transplusconnect/core/config/app_routes.dart';
import 'package:transplusconnect/core/config/providers.dart';
import 'package:transplusconnect/core/models/notification_model.dart';
import 'package:transplusconnect/core/models/order_model.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/utils/date.dart';
import 'package:transplusconnect/core/widgets/app_button.dart';
import 'package:transplusconnect/core/widgets/app_text.dart';
import 'package:transplusconnect/gen/assets.gen.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';

import '../../../core/utils/loading.dart';

class NotificationItem extends ConsumerStatefulWidget {
  const NotificationItem({super.key, required this.notification});
  final NotificationModel notification;

  @override
  ConsumerState<NotificationItem> createState() => _NotificationItemState();
}

class _NotificationItemState extends ConsumerState<NotificationItem> {
  OrderModel? order;

  Future<void> getOrder(String id) async{
    final orderController = ref.read(orderControllerProvider);
    FetchData f = await orderController.getOrderById(id);

    if(f.data!=null){
      order = OrderModel.fromJson(f.data['data']);
    }else{
      if(!mounted) return;
      Loading.toast(text: AppLocalizations.of(context)!.errorOccurred, isAlert: true , isSuccess: false);
    }
  }
  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    final type = NotificationType.values.firstWhere((value)=>value.name == widget.notification.type);
    return Column(
      children: [
        Stack(
          children: [
            ListTile(
              onTap: () {
                context.go(AppRoute.notificationDetails, extra: widget.notification);
              },
              leading: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    height: 32,
                    width: 32,
                    padding: EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: AppColors.black50,
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        image: Assets.icons.logoOrange.provider(),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
              ),

              title:
                    Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text.rich(
                            TextSpan(
                              text: widget.notification.title,
                              style: TextStyle(
                                fontSize: 14,
                                color: AppColors.black500,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          (type == NotificationType.order_accepted ||
                              type == NotificationType.order_delivered ||
                          type == NotificationType.new_order ||
                          type == NotificationType.order_on_delivery ||
                          type == NotificationType.order_delivered)
                              ?Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(right: 10),
                                    child: AppButton(
                                      width: 150,
                                      onPressed: () async {
                                        if(widget.notification.data.orderId!=null){
                                          await getOrder(widget.notification.data.orderId!);
                                          if(!mounted) return;
                                          context.go(AppRoute.orderDetails, extra: order);
                                        }
                                      },
                                      title: appLocalizations.view,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ):SizedBox(),
                        ],
                      ),
              subtitle: Text(
                formatDateTime(widget.notification.createdAt),
                style: TextStyle(fontSize: 14, color: AppColors.black300),
              ),
            ),

            widget.notification.readAt==null ?Positioned(
              left: 3.5.w,
              top: 6,
              child: Container(
                height: 8,
                width: 8,
                decoration: BoxDecoration(
                  color: AppColors.orange200,
                  border: Border.all(color: AppColors.orange400),
                  shape: BoxShape.circle,
                ),
              ),
            ):SizedBox(),
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(top: 10),
          child: const Divider(
            color: AppColors.black50,
            endIndent: 20,
            indent: 20,
          ),
        ),
      ],
    );
  }
}

enum NotificationType {
  activation_sucess,
  order_on_road,
  order_accepted,
  order_on_delivery,
  order_delivered,
  new_order,
  activation_failed,
}
