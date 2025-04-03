import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/widgets/app_text.dart';
import 'package:transplusconnect/gen/assets.gen.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';
import 'package:transplusconnect/screens/home/widgets/delivery_widget.dart';

class OrderDetailsBody extends StatelessWidget {
  const OrderDetailsBody({super.key, required this.deliveryState});
  final DeliveryState deliveryState;

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;

    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 5.w),
        child: Column(
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!(deliveryState == DeliveryState.accepted ||
                deliveryState == DeliveryState.pending))
              Column(
                children: [
                  DeliveryTransporterWidget(),
                  DeliveryOnComingTimeEstimation(deliveryState: deliveryState),
                ],
              ),

            Padding(
              padding: EdgeInsets.only(top: 2.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  DeliveryIDWidget(),
                  DeliveryContainerShowState(deliveryState: deliveryState),
                ],
              ),
            ),
            DeliveryWithdrawalDepositPoints(),
            if (deliveryState == DeliveryState.accepted ||
                deliveryState == DeliveryState.pending)
              DeliveryOnComingTimeEstimation(deliveryState: deliveryState),

            // Package Details
            Padding(
              padding: const EdgeInsets.only(top: 25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    appLocalizations.packageDetails,
                    weight: FontWeight.w600,
                    size: 16,
                  ),

                  // nature
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: AppText(
                            '${appLocalizations.nature} :',
                            size: 13,
                            color: AppColors.black300,
                          ),
                        ),
                        Expanded(
                          child: AppText(
                            'Fragile',
                            size: 14,
                            weight: FontWeight.w600,
                            color: AppColors.black500,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // weight
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: AppText(
                            '${appLocalizations.weight} :',
                            size: 13,
                            color: AppColors.black300,
                          ),
                        ),
                        Expanded(
                          child: AppText(
                            '45 kg',
                            size: 14,
                            weight: FontWeight.w600,
                            color: AppColors.black500,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Description additionnal
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: AppText(
                            '${appLocalizations.additionnalDescription} :',
                            size: 13,
                            color: AppColors.black300,
                          ),
                        ),
                        Expanded(
                          child: AppText(
                            'Lorem ipsum bla bla bla lorem ipsum',
                            size: 14,
                            weight: FontWeight.w600,
                            color: AppColors.black500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Delivery History
            Padding(
              padding: const EdgeInsets.only(top: 25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    appLocalizations.history,
                    weight: FontWeight.w600,
                    size: 16,
                  ),

                  // history
                  Padding(
                    padding: const EdgeInsets.only(top: 15),
                    child: Stack(
                      children: [
                        SizedBox(height: 207),
                        Positioned(
                          top: 8,
                          left: 18,
                          child: VerticalDashedLine(
                            height: 180,
                            width: 2,
                            dashHeight: 10,
                            dashGap: 5,
                            borderRadius: 10,
                            color: AppColors.black100,
                          ),
                        ),

                        SizedBox(
                          height: 207,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _buildHistoryItem(
                                title: appLocalizations.created,
                                date: '19 mars 2025 8:15',
                              ),
                              _buildHistoryItem(
                                title: appLocalizations.accepted,
                                subtitle:
                                    deliveryState != DeliveryState.pending
                                        ? 'Denis Chateau'
                                        : null,
                                date:
                                    deliveryState != DeliveryState.pending
                                        ? '19 mars 2025 8:18'
                                        : null,
                              ),
                              _buildHistoryItem(
                                title: appLocalizations.recover,
                                subtitle:
                                    (deliveryState != DeliveryState.pending &&
                                            deliveryState !=
                                                DeliveryState.accepted &&
                                            deliveryState !=
                                                DeliveryState.inRoad)
                                        ? 'Angers, France'
                                        : null,
                                date:
                                    (deliveryState != DeliveryState.pending &&
                                            deliveryState !=
                                                DeliveryState.accepted &&
                                            deliveryState !=
                                                DeliveryState.inRoad)
                                        ? '19 mars 2025 8:30'
                                        : null,
                              ),
                              _buildHistoryItem(
                                title: appLocalizations.delivered,
                                subtitle:
                                    (deliveryState != DeliveryState.pending &&
                                            deliveryState !=
                                                DeliveryState.accepted &&
                                            deliveryState !=
                                                DeliveryState.inRoad &&
                                            deliveryState !=
                                                DeliveryState.receive &&
                                            deliveryState !=
                                                DeliveryState.inProgress)
                                        ? 'Poitiers, France'
                                        : null,
                                date:
                                    (deliveryState != DeliveryState.pending &&
                                            deliveryState !=
                                                DeliveryState.accepted &&
                                            deliveryState !=
                                                DeliveryState.inRoad &&
                                            deliveryState !=
                                                DeliveryState.receive &&
                                            deliveryState !=
                                                DeliveryState.inProgress)
                                        ? '19 mars 2025 8:50'
                                        : null,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // payment
            Padding(
              padding: const EdgeInsets.only(top: 20, bottom: 20),
              child: Row(
                children: [
                  AppText(
                    appLocalizations.payment,
                    weight: FontWeight.w600,
                    size: 16,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHistoryItem({
    required String title,
    String? subtitle,
    String? date,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 15),
              child: CircleAvatar(
                backgroundColor: AppColors.orange700,
                radius: 18,
                child: Assets.svgs.packWhite.svg(),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AppText(title, size: 13, color: AppColors.black500),
                if (subtitle != null)
                  AppText(
                    subtitle,
                    weight: FontWeight.w700,
                    size: 13,
                    color: AppColors.black500,
                  ),
              ],
            ),
          ],
        ),
        AppText(date ?? '-', size: 14, weight: FontWeight.w600),
      ],
    );
  }
}

class VerticalDashedLine extends StatelessWidget {
  final double height;
  final double width;
  final double dashGap;
  final double dashHeight;
  final double borderRadius;
  final Color color;

  const VerticalDashedLine({
    super.key,
    required this.height,
    required this.width,
    required this.color,
    this.dashGap = 4,
    this.dashHeight = 4,
    this.borderRadius = 5,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: CustomPaint(
        painter: _DashedLinePainter(
          color: color,
          dashWidth: width,
          dashGap: dashGap,
          dashHeight: dashHeight,
          borderRadius: borderRadius,
        ),
      ),
    );
  }
}

class _DashedLinePainter extends CustomPainter {
  final Color color;
  final double dashWidth;
  final double dashHeight;
  final double dashGap;
  final double borderRadius;

  _DashedLinePainter({
    required this.color,
    this.dashWidth = 2,
    this.dashHeight = 4,
    this.dashGap = 4,
    this.borderRadius = 5,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint =
        Paint()
          ..color = color
          ..strokeWidth = dashWidth;

    double startY = 0;
    while (startY < size.height) {
      final rrect = RRect.fromRectAndRadius(
        Rect.fromLTWH(0, startY, dashWidth, dashHeight),
        Radius.circular(borderRadius),
      );
      canvas.drawRRect(rrect, paint);
      startY += dashHeight + dashGap;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
