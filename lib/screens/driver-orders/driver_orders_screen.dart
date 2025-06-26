import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/utils/app_func.dart';
import 'package:transplusconnect/core/widgets/app_text.dart';
import 'package:transplusconnect/core/widgets/circula_app_bar_botton.dart';
import 'package:transplusconnect/gen/assets.gen.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';
import 'package:transplusconnect/screens/driver-orders/widgets/driver_deliveries_historique_in_progress_view.dart';
import 'package:transplusconnect/screens/driver-orders/widgets/driver_deliveries_historique_reservation.dart';
import 'package:transplusconnect/screens/driver-orders/widgets/driver_deliveries_historique_view.dart';

import '../../core/apiService/parser_result.dart';
import '../../core/config/providers.dart';
import '../../core/models/order_model.dart';
import '../../core/utils/loading.dart';

class DriverOrdersPage extends ConsumerStatefulWidget {
  const DriverOrdersPage({super.key});

  @override
  ConsumerState<DriverOrdersPage> createState() => _DriverOrdersPageState();
}

class _DriverOrdersPageState extends ConsumerState<DriverOrdersPage> {
  List<OrderModel> orders = [];
  List<OrderModel> reservedOrders = [];
  List<OrderModel> inProgressOrders = [];
  bool _loading = false;

  void getUserOrders() async {
    setState(() {
      _loading = true;
    });
    final order = ref.read(orderControllerProvider);
    FetchData f = await order.getOrders();
    setState(() {
      _loading = false;
    });
    if (f.data != null) {
      orders = orderModelFromJson(jsonEncode(f.data["data"]));
      orders.map((e)=>{
        if (e.isReserved == 1 ){
          reservedOrders.add(e)
        }else if (e.status == 'processing' || e.status == 'on_delivery'){
          inProgressOrders.add(e)
        }
      });
    } else {
      if (!mounted) return;
      Loading.toast(text: AppLocalizations.of(context)!.errorOccurred,
          isAlert: true,
          isSuccess: false);
    }
  }

  @override
  void initState() {
    super.initState();
    getUserOrders();
  }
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
                  _loading?Center(child: CircularProgressIndicator(),):DriverDeliveriesHistoriqueInProgressView(orders: inProgressOrders,),
                  _loading?Center(child: CircularProgressIndicator(),):DriverDeliveriesHistoriqueReservation(orders: reservedOrders,),
                  _loading?Center(child: CircularProgressIndicator(),):DriverDeliveriesHistoriqueView(orders: orders),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
