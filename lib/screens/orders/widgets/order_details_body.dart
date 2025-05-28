import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/widgets/app_button.dart';
import 'package:transplusconnect/core/widgets/app_text.dart';
import 'package:transplusconnect/gen/assets.gen.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';
import 'package:transplusconnect/screens/home/widgets/delivery_widget.dart';
import 'package:transplusconnect/screens/orders/widgets/star_rating_widget.dart';
import 'package:transplusconnect/screens/role-choosing/choose_role.dart';

class OrderDetailsBody extends StatefulWidget {
  const OrderDetailsBody({super.key, required this.deliveryState});
  final DeliveryState deliveryState;

  @override
  State<OrderDetailsBody> createState() => _OrderDetailsBodyState();
}

class _OrderDetailsBodyState extends State<OrderDetailsBody> {
  bool hasGiveOpinion = false;

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;

    if (widget.deliveryState == DeliveryState.delivered && !hasGiveOpinion) {
      return SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 5.w),
          child: Column(
            children: [
              AppText(
                appLocalizations.orderDelivered,
                weight: FontWeight.w600,
                size: 20,
              ),
              Padding(
                padding: const EdgeInsets.only(top: 10.0),
                child: AppText(
                  appLocalizations.orderDeliveredMsg,
                  weight: FontWeight.w400,
                  size: 16,
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(vertical: 25.0),
                child: StarRatingWidget(onChangedRate: (rate) {}),
              ),

              AppText(
                appLocalizations.addOpinion,
                weight: FontWeight.w600,
                size: 14,
              ),

              Padding(
                padding: const EdgeInsets.symmetric(vertical: 15.0),
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: appLocalizations.addOpinion,
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20.0),
                child: AppButton(
                  onPressed: () {
                    setState(() {
                      hasGiveOpinion = true;
                    });
                  },
                  title: appLocalizations.submit,
                ),
              ),

              Padding(
                padding: const EdgeInsets.only(bottom: 10.0),
                child: TextButton(
                  onPressed: () {},
                  child: AppText(
                    appLocalizations.orderNoGet,
                    color: AppColors.orange700,
                    weight: FontWeight.w600,
                    size: 16,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),

              Container(height: 300, color: Colors.white),
            ],
          ),
        ),
      );
    }

    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 5.w),
        child: Column(
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!isDriver && !(widget.deliveryState == DeliveryState.accepted ||
                widget.deliveryState == DeliveryState.pending))
              Column(
                children: [
                  DeliveryTransporterWidget(),
                  DeliveryOnComingTimeEstimation(
                    deliveryState: widget.deliveryState,
                  ),
                ],
              ),

            Padding(
              padding: EdgeInsets.only(top: 2.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  DeliveryIDWidget(),
                  DeliveryContainerShowState(
                    deliveryState: widget.deliveryState,
                  ),
                ],
              ),
            ),
            DeliveryWithdrawalDepositPoints(),
            if (widget.deliveryState == DeliveryState.accepted ||
                widget.deliveryState == DeliveryState.pending)
              DeliveryOnComingTimeEstimation(
                deliveryState: widget.deliveryState,
              ),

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
                            'Fauteil',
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

                  // help to decharge/charge
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: AppText(
                            '${appLocalizations.helpToChargeDecharge} :',
                            size: 13,
                            color: AppColors.black300,
                          ),
                        ),
                        Expanded(
                          child: AppText(
                            appLocalizations.yes,
                            size: 14,
                            weight: FontWeight.w600,
                            color: AppColors.black500,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // number etages
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: AppText(
                            '${appLocalizations.nbEtages} :',
                            size: 13,
                            color: AppColors.black300,
                          ),
                        ),
                        Expanded(
                          child: AppText(
                            '1',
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

            // Image
            if (widget.deliveryState != DeliveryState.pending &&
                widget.deliveryState != DeliveryState.accepted)
              Padding(
                padding: const EdgeInsets.only(top: 25.0),
                child: Row(
                  spacing: 10,
                  children: [
                    Container(
                      height: 68,
                      width: 68,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          fit: BoxFit.cover,
                          image: Assets.images.imgOrder1.provider(),
                        ),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    Container(
                      height: 68,
                      width: 68,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          fit: BoxFit.cover,
                          image: Assets.images.imgOrder2.provider(),
                        ),
                        borderRadius: BorderRadius.circular(4),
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
                                    widget.deliveryState !=
                                            DeliveryState.pending
                                        ? 'Denis Chateau'
                                        : null,
                                date:
                                    widget.deliveryState !=
                                            DeliveryState.pending
                                        ? '19 mars 2025 8:18'
                                        : null,
                              ),
                              _buildHistoryItem(
                                title: appLocalizations.recover,
                                subtitle:
                                    (widget.deliveryState !=
                                                DeliveryState.pending &&
                                            widget.deliveryState !=
                                                DeliveryState.accepted &&
                                            widget.deliveryState !=
                                                DeliveryState.inRoad)
                                        ? 'Angers, France'
                                        : null,
                                date:
                                    (widget.deliveryState !=
                                                DeliveryState.pending &&
                                            widget.deliveryState !=
                                                DeliveryState.accepted &&
                                            widget.deliveryState !=
                                                DeliveryState.inRoad)
                                        ? '19 mars 2025 8:30'
                                        : null,
                              ),
                              _buildHistoryItem(
                                title: appLocalizations.delivered,
                                subtitle:
                                    (widget.deliveryState !=
                                                DeliveryState.pending &&
                                            widget.deliveryState !=
                                                DeliveryState.accepted &&
                                            widget.deliveryState !=
                                                DeliveryState.inRoad &&
                                            widget.deliveryState !=
                                                DeliveryState.receive &&
                                            widget.deliveryState !=
                                                DeliveryState.inProgress)
                                        ? 'Poitiers, France'
                                        : null,
                                date:
                                    (widget.deliveryState !=
                                                DeliveryState.pending &&
                                            widget.deliveryState !=
                                                DeliveryState.accepted &&
                                            widget.deliveryState !=
                                                DeliveryState.inRoad &&
                                            widget.deliveryState !=
                                                DeliveryState.receive &&
                                            widget.deliveryState !=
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
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        appLocalizations.payment,
                        weight: FontWeight.w600,
                        size: 16,
                      ),
                      AppText('Stripe', size: 14),
                    ],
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
