import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/apiService/parser_result.dart';
import 'package:transplusconnect/core/config/providers.dart';
import 'package:transplusconnect/core/models/notification_model.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/widgets/app_button.dart';
import 'package:transplusconnect/core/widgets/circula_app_bar_botton.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';
import 'package:transplusconnect/screens/notifications/widgets/notification_item.dart';

import '../../core/utils/loading.dart';

class NotificationsPage extends ConsumerStatefulWidget {
  const NotificationsPage({super.key});

  @override
  ConsumerState<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends ConsumerState<NotificationsPage> {
  bool isEmpty = false;
  List<NotificationModel>? notifications;
  bool loading = false;
  bool markAsReadLoading = false;
  bool deleteAllLoading = false;

  void getNotifications() async {
    setState(() {
      loading = true;
    });
    final notification = ref.read(notificationController);
    FetchData f = await notification.getNotifications();

    setState(() {
      loading = false;
    });

    if(f.data !=null){
      notifications = notificationListFromJson(jsonEncode(f.data['data']));
    }else{
      if(!mounted) return;
      Loading.toast(text: AppLocalizations.of(context)!.errorOccurred, isAlert: true , isSuccess: false);
    }
  }

  void updateNotifications() async{

    final notification = ref.read(notificationController);
    FetchData f = await notification.getNotifications();

    if(f.data !=null){
      notifications = notificationListFromJson(f.data['data']);
    }else{
      if(!mounted) return;
      Loading.toast(text: AppLocalizations.of(context)!.errorOccurred, isAlert: true , isSuccess: false);
    }
  }

  void markAllAsRead() async{
    setState(() {
      markAsReadLoading = true;
    });
    final notification = ref.read(notificationController);
    FetchData f = await notification.markAlAsRead();

    setState(() {
      markAsReadLoading = false;
    });

    if(f.data !=null){
      updateNotifications();
    }else{
      if(!mounted) return;
      Loading.toast(text: AppLocalizations.of(context)!.errorOccurred, isAlert: true , isSuccess: false);
    }
  }

  void deleteAll() async{
    setState(() {
      deleteAllLoading = true;
    });
    final notification = ref.read(notificationController);
    FetchData f = await notification.deleteAll();

    setState(() {
      deleteAllLoading = false;
    });

    if(f.data !=null){
     getNotifications();
    }else{
      if(!mounted) return;
      Loading.toast(text: AppLocalizations.of(context)!.errorOccurred, isAlert: true , isSuccess: false);
    }
  }

  @override
  void initState() {
    super.initState();
    getNotifications();
  }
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
                              loading: markAsReadLoading,
                              onPressed: () {
                                markAllAsRead();
                              },
                              title: appLocalizations.makeAsRead,
                            ),

                            Padding(
                              padding: const EdgeInsets.only(
                                top: 30,
                                bottom: 20,
                              ),
                              child: AppButton(
                                loading:  deleteAllLoading,
                                onPressed: () {
                                  deleteAll();
                                },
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
                child: loading?CircularProgressIndicator():
                (notifications!.isNotEmpty || notifications!=null)? Column(
                  children: [
                   ...notifications!.map((notification)=>NotificationItem(notification: notification))
                  ],
                ):SizedBox(),
              ),
    );
  }
}
