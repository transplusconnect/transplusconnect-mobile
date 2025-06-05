import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/config/app_routes.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/widgets/app_button.dart';
import 'package:transplusconnect/core/widgets/app_text.dart';
import 'package:transplusconnect/gen/assets.gen.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';

class NotificationItem extends StatelessWidget {
  const NotificationItem({super.key, required this.type});
  final NotificationType type;

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;

    return Column(
      children: [
        Stack(
          children: [
            ListTile(
              onTap: () {
                context.go(AppRoute.notificationDetails, extra: type);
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
                        image:
                            type == NotificationType.orderAccepted
                                ? Assets.images.person.provider()
                                : Assets.icons.logoOrange.provider(),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
              ),
              title:
                  type == NotificationType.account
                      ? Text.rich(
                        TextSpan(
                          text: 'New Account',
                          children: [
                            TextSpan(
                              text: ' created',
                              style: TextStyle(fontWeight: FontWeight.w400),
                            ),
                          ],
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                            color: AppColors.black500,
                          ),
                        ),
                      )
                      : type == NotificationType.orderAccepted
                      ? Text.rich(
                        TextSpan(
                          text: 'Dennis Nedry',
                          children: [
                            TextSpan(
                              text: ' accepted your order ',
                              style: TextStyle(fontWeight: FontWeight.w400),
                            ),
                            TextSpan(
                              text: 'Isla Nublar SOC2 compliance report',
                            ),
                          ],
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                            color: AppColors.black500,
                          ),
                        ),
                      )
                      : type == NotificationType.invoice
                      ? Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text.rich(
                            TextSpan(
                              text: 'The invoice for your order ',
                              style: TextStyle(
                                fontSize: 14,
                                color: AppColors.black500,
                              ),

                              children: [
                                TextSpan(
                                  text: 'ord65432',
                                  style: TextStyle(fontWeight: FontWeight.w600),
                                ),
                                TextSpan(text: ' is ready. Check it out !'),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: Row(
                              children: [
                                Assets.svgs.file.svg(),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                  ),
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
                        ],
                      )
                      : Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text.rich(
                            TextSpan(
                              text: 'You have a new order nearby to ',
                              style: TextStyle(
                                fontSize: 14,
                                color: AppColors.black500,
                              ),

                              children: [
                                TextSpan(
                                  text: 'Angers 02 rue',
                                  style: TextStyle(fontWeight: FontWeight.w600),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(right: 10),
                                    child: AppButton(
                                      width: 150,
                                      onPressed: () {},
                                      title: appLocalizations.approve,
                                    ),
                                  ),
                                  AppButton(
                                    width: 150,
                                    backgroundColor: Colors.white,
                                    borderColor: AppColors.orange700,
                                    onPressed: () {},
                                    title: appLocalizations.decline,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
              subtitle: const Text(
                'Last Wednesday at 9:42 AM',
                style: TextStyle(fontSize: 14, color: AppColors.black300),
              ),
            ),

            Positioned(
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
            ),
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

enum NotificationType { account, orderAccepted, invoice, newOrder }
