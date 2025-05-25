import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/widgets/app_text.dart';
import 'package:transplusconnect/core/widgets/circula_app_bar_botton.dart';
import 'package:transplusconnect/gen/assets.gen.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';
import 'package:transplusconnect/screens/driver-orders/widgets/driver_deliveries_historique_in_progress_view.dart';
import 'package:transplusconnect/screens/driver-orders/widgets/driver_deliveries_historique_reservation.dart';
import 'package:transplusconnect/screens/driver-orders/widgets/driver_deliveries_historique_view.dart';

class DriverOrdersPage extends StatelessWidget {
  const DriverOrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: AppText(
            appLocalizations.deliveriesHistory,
            weight: FontWeight.w600,
            size: 20,
            color: AppColors.black400,
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 20.0),
              child: CircularAppBarBotton(iconSvg: Assets.svgs.notification),
            ),
          ],
        ),
        body: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 5.w),
              child: TabBar(
                labelColor: AppColors.orange700,
                indicatorSize: TabBarIndicatorSize.tab,
                unselectedLabelColor: AppColors.black500,
                indicator: UnderlineTabIndicator(
                  borderSide: BorderSide(
                    width: 2.5,
                    color: AppColors.orange700,
                  ),
                  insets: EdgeInsets.symmetric(
                    horizontal: 0,
                  ), // Largeur de l'indicateur
                ),
                labelStyle: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
                tabs: [
                  Tab(text: appLocalizations.inProgess),
                  Tab(text: appLocalizations.reservation),
                  Tab(text: appLocalizations.history),
                ],
              ),
            ),

            Expanded(
              child: TabBarView(
                children: [
                  DriverDeliveriesHistoriqueInProgressView(),
                  DriverDeliveriesHistoriqueReservation(),
                  DriverDeliveriesHistoriqueView(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
