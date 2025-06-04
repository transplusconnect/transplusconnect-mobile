import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/widgets/app_button.dart';
import 'package:transplusconnect/core/widgets/circula_app_bar_botton.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';
import 'package:transplusconnect/screens/notifications/widgets/notification_item.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  bool isEmpty = false;
  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;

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
        actions: [
          IconButton(
            onPressed: () {
              showModalBottomSheet(
                context: context,

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                builder:
                    (context) => Container(
                      padding: EdgeInsets.only(top: 2.h, left: 5.w, right: 5.w),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(20),
                        ),
                        color: Colors.white,
                      ),

                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            Center(
                              child: Container(
                                width: 32,
                                height: 4,
                                margin: EdgeInsets.only(bottom: 30),
                                decoration: BoxDecoration(
                                  color: AppColors.orange500,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            ),

                            AppButton(
                              onPressed: () {},
                              title: appLocalizations.makeAsRead,
                            ),

                            Padding(
                              padding: const EdgeInsets.only(
                                top: 30,
                                bottom: 20,
                              ),
                              child: AppButton(
                                onPressed: () {},
                                backgroundColor: Colors.white,
                                borderColor: AppColors.orange700,
                                title: appLocalizations.deleteAll,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
              );
            },
            icon: Icon(Icons.more_vert),
          ),
        ],
        title: Text(
          appLocalizations.myNotifications,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColors.black400,
          ),
        ),
      ),

      // Body
      body:
          isEmpty
              ? Center(
                child: Text(
                  appLocalizations.noNotification,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.black500,
                  ),
                ),
              )
              : SingleChildScrollView(
                child: Column(
                  children: [
                    NotificationItem(type: NotificationType.account),
                    NotificationItem(type: NotificationType.orderAccepted),
                    NotificationItem(type: NotificationType.invoice),
                    NotificationItem(type: NotificationType.newOrder),
                  ],
                ),
              ),
    );
  }
}
