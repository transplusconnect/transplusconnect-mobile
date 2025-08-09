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
import 'package:transplusconnect/core/widgets/circula_app_bar_botton.dart';
import 'package:transplusconnect/gen/assets.gen.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';
import 'package:transplusconnect/screens/notifications/widgets/notification_item.dart';

import '../../core/utils/loading.dart';

class NotificationDetailsPage extends ConsumerStatefulWidget {
  const NotificationDetailsPage({super.key, required this.notification});
  final NotificationModel notification;

  @override
  ConsumerState<NotificationDetailsPage> createState() => _NotificationDetailsPageState();
}

class _NotificationDetailsPageState extends ConsumerState<NotificationDetailsPage> {
  OrderModel? order;

  void markAsRead () async{
    final notification = ref.read(notificationController);
    FetchData f = await notification.markAsRead(widget.notification.id);

    if(f.error!=null){
      if(!mounted) return;
      Loading.toast(text: AppLocalizations.of(context)!.errorOccurred, isAlert: true , isSuccess: false);
    }
  }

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
  void initState() {
    super.initState();
    markAsRead();
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    final type = NotificationType.values.firstWhere((value)=>value.name == widget.notification.type);
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(4.0),
          child: CircularAppBarBotton(
            onTap: () {
              context.go(AppRoute.notifications);
            },
          ),
        ),
        actions: [IconButton(onPressed: () {}, icon: Icon(Icons.more_vert))],
        title: Text(
          appLocalizations.notificationDetails,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColors.black400,
          ),
        ),
      ),

      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 2.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 15),
              child: AppText(
                widget.notification.title,
                weight: FontWeight.w600,
                size: 20,
              ),
            ),

            AppText(
              formatDateTime(widget.notification.createdAt),
              color: AppColors.black300,
              size: 14,
            ),

            Padding(
              padding: const EdgeInsets.only(top: 15),
              child: AppText(
                widget.notification.message,
                size: 16,
              ),
            ),

            /*if (type == NotificationType.invoice)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Row(
                  children: [
                    Assets.svgs.file.svg(),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: AppText('EY_review.pdf'),
                    ),
                    AppText(
                      '2mb',
                      color: AppColors.black200,
                      weight: FontWeight.w500,
                    ),
                  ],
                ),
              ),*/

            if  (type == NotificationType.order_accepted ||
                type == NotificationType.order_delivered ||
                type == NotificationType.new_order ||
                type == NotificationType.order_on_delivery ||
                type == NotificationType.order_delivered) Spacer(),
            if  (type == NotificationType.order_accepted ||
                type == NotificationType.order_delivered ||
                type == NotificationType.new_order ||
                type == NotificationType.order_on_delivery ||
                type == NotificationType.order_delivered)
              Column(
                children: [
                  AppButton(
                      onPressed: () async {
                        if(widget.notification.data.orderId!=null){
                          await getOrder(widget.notification.data.orderId!);
                          if(!mounted) return;
                          context.go(AppRoute.orderDetails, extra: order);
                        }
                      },
                      title: appLocalizations.consult),

                  Padding(
                    padding: const EdgeInsets.only(top: 20, bottom: 20),
                    child: AppButton(
                      backgroundColor: Colors.white,
                      borderColor: AppColors.orange700,
                      onPressed: () {},
                      title: appLocalizations.decline,
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
