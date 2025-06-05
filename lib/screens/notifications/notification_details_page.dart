import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/config/app_routes.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/widgets/app_button.dart';
import 'package:transplusconnect/core/widgets/app_text.dart';
import 'package:transplusconnect/core/widgets/circula_app_bar_botton.dart';
import 'package:transplusconnect/gen/assets.gen.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';
import 'package:transplusconnect/screens/notifications/widgets/notification_item.dart';

class NotificationDetailsPage extends StatelessWidget {
  const NotificationDetailsPage({super.key, required this.type});
  final NotificationType type;

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;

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
                'Titre de la notification',
                weight: FontWeight.w600,
                size: 20,
              ),
            ),

            AppText(
              'Last Wednesday at 9:42 AM',
              color: AppColors.black300,
              size: 14,
            ),

            Padding(
              padding: const EdgeInsets.only(top: 15),
              child: AppText(
                "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.",
                size: 16,
              ),
            ),

            if (type == NotificationType.invoice)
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
              ),

            if (type == NotificationType.newOrder) Spacer(),
            if (type == NotificationType.newOrder)
              Column(
                children: [
                  AppButton(onPressed: () {}, title: appLocalizations.approve),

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
