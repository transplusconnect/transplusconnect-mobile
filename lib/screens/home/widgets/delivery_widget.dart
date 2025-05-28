import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:transplusconnect/core/config/app_routes.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/widgets/app_text.dart';
import 'package:transplusconnect/gen/assets.gen.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';
import 'package:transplusconnect/screens/role-choosing/choose_role.dart';

class DeliveryWidget extends StatelessWidget {
  const DeliveryWidget({super.key, required this.deliveryState});
  final DeliveryState deliveryState;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.go(AppRoute.orderDetails, extra: deliveryState);
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 15),
        margin: EdgeInsets.only(bottom: 20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: AppColors.white50,
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                DeliveryIDWidget(),

                // Delivery State container
                DeliveryContainerShowState(deliveryState: deliveryState),
              ],
            ),

            // Map
            if (!isDriver &&
                (deliveryState != DeliveryState.accepted &&
                    deliveryState != DeliveryState.pending))
              Container(
                height: 140,
                margin: EdgeInsets.only(top: 20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.black50),
                  image: DecorationImage(
                    image: Assets.svgs.mapSample.provider(),
                    fit: BoxFit.cover,
                  ),
                ),
              ),

            if (deliveryState != DeliveryState.delivered)
              DeliveryOnComingTimeEstimation(deliveryState: deliveryState),

            DeliveryWithdrawalDepositPoints(),

            // Transporter
            if (!isDriver && deliveryState != DeliveryState.pending)
              DeliveryTransporterWidget(),
          ],
        ),
      ),
    );
  }
}

enum DeliveryState {
  pending, // En attente
  inProgress, // En cours
  delivered, // Livré
  accepted, // Accepté
  inRoad, // En chemin
  receive, // Récupérer
  reservation, // Réservation
}

// delivery state to color
Color deliveryStateToColor(DeliveryState deliveryState) {
  switch (deliveryState) {
    case DeliveryState.pending:
      return AppColors.red500;
    case DeliveryState.inProgress:
      return AppColors.orange600;
    case DeliveryState.reservation:
      return AppColors.orange600;
    case DeliveryState.delivered:
      return AppColors.green500;
    case DeliveryState.accepted:
      return AppColors.indigo;
    case DeliveryState.inRoad:
      return AppColors.brown;
    case DeliveryState.receive:
      return AppColors.purple;
  }
}

// state to text
String deliveryStateToString(
  BuildContext context,
  DeliveryState deliveryState,
) {
  switch (deliveryState) {
    case DeliveryState.accepted:
      return AppLocalizations.of(context)!.accepted;

    case DeliveryState.delivered:
      return AppLocalizations.of(context)!.delivered;

    case DeliveryState.inProgress:
      return AppLocalizations.of(context)!.inProgess;

    case DeliveryState.inRoad:
      return AppLocalizations.of(context)!.inRoad;

    case DeliveryState.pending:
      return AppLocalizations.of(context)!.inAttent;

    case DeliveryState.receive:
      return AppLocalizations.of(context)!.recover;

    case DeliveryState.reservation:
      return AppLocalizations.of(context)!.reservation;
  }
}

class DeliveryContainerShowState extends StatelessWidget {
  const DeliveryContainerShowState({super.key, required this.deliveryState});
  final DeliveryState deliveryState;
  @override
  Widget build(BuildContext context) {
    return // Delivery State container
    Container(
      height: 21,
      padding: EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: deliveryStateToColor(deliveryState),
      ),
      child: Center(
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 5),
              child: Icon(Icons.circle, color: AppColors.white50, size: 8),
            ),
            AppText(
              deliveryStateToString(context, deliveryState),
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

class DeliveryIDWidget extends StatelessWidget {
  const DeliveryIDWidget({super.key, this.id = 'ID-000223'});
  final String id; //'ID-000223'
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Padding(
          padding: const EdgeInsets.only(right: 8),
          child: CircleAvatar(
            backgroundColor: AppColors.orange700,
            radius: 18,
            child: Assets.svgs.packWhite.svg(),
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppText(
              AppLocalizations.of(context)!.id,
              weight: FontWeight.w400,
              size: 11,
            ),
            AppText(id, weight: FontWeight.w600, size: 16),
          ],
        ),
      ],
    );
  }
}

class DeliveryOnComingTimeEstimation extends StatelessWidget {
  const DeliveryOnComingTimeEstimation({
    super.key,
    this.time = '08:40',
    required this.deliveryState,
  });
  final String time;
  final DeliveryState deliveryState;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Column(
        children: [
          AppText(
            AppLocalizations.of(context)!.estimatedOncomingHour,
            weight: FontWeight.w600,
            size: 16,
          ),
          AppText(
            deliveryState == DeliveryState.inProgress
                ? '08:45'
                : deliveryState == DeliveryState.delivered
                ? '08:50'
                : time,
            weight: FontWeight.w700,
            size: 41,
          ),
        ],
      ),
    );
  }
}

class DeliveryWithdrawalDepositPoints extends StatelessWidget {
  const DeliveryWithdrawalDepositPoints({
    super.key,
    this.withdrawalPoint = 'Angers, France',
    this.depositPoint = 'Poitiers, France',
  });
  final String withdrawalPoint;
  final String depositPoint;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                AppLocalizations.of(context)!.withdrawalPoint,
                weight: FontWeight.w400,
                size: 11,
              ),
              AppText(withdrawalPoint, weight: FontWeight.w600, size: 14),
            ],
          ),

          Container(
            height: 36,
            width: 36,
            padding: EdgeInsets.all(9),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.black100),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Assets.svgs.arrowRight.svg(),
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                AppLocalizations.of(context)!.depositPoint,
                weight: FontWeight.w400,
                size: 11,
              ),
              AppText(depositPoint, weight: FontWeight.w600, size: 14),
            ],
          ),
        ],
      ),
    );
  }
}

class DeliveryTransporterWidget extends StatelessWidget {
  const DeliveryTransporterWidget({
    super.key,
    this.driverName = 'Denis Chateau',
  });
  final String driverName;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                height: 36,
                width: 36,
                margin: EdgeInsets.only(right: 5),
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: Assets.images.avatar.provider(),
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    AppLocalizations.of(context)!.transporter,
                    weight: FontWeight.w400,
                    size: 11,
                  ),
                  AppText(driverName, weight: FontWeight.w600, size: 14),
                ],
              ),
            ],
          ),
          Container(
            margin: EdgeInsets.only(bottom: 10),
            height: 45,
            width: 45,
            decoration: BoxDecoration(
              color: AppColors.orange50,
              borderRadius: BorderRadius.circular(22.5),
              border: Border.all(color: AppColors.orange700),
            ),
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Assets.svgs.call.svg(),
            ),
          ),
        ],
      ),
    );
  }
}
