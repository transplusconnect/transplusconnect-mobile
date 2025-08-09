import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/utils/app_func.dart';
import 'package:transplusconnect/core/widgets/app_text.dart';
import 'package:transplusconnect/core/widgets/circula_app_bar_botton.dart';
import 'package:transplusconnect/gen/assets.gen.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';
import 'package:transplusconnect/screens/orders/widgets/deliveries_historique_all_view.dart';
import 'package:transplusconnect/screens/orders/widgets/deliveries_historique_in_progress_view.dart';
import 'package:transplusconnect/screens/orders/widgets/deliveries_historique_pending_view.dart';

import '../../core/apiService/parser_result.dart';
import '../../core/config/app_routes.dart';
import '../../core/config/providers.dart';
import '../../core/models/order_model.dart';
import '../../core/utils/loading.dart';

class OrdersPage extends ConsumerStatefulWidget {
  const OrdersPage({super.key});

  @override
  ConsumerState<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends ConsumerState<OrdersPage> {

  List<OrderModel> orders = [];
  List<OrderModel> pendingOrders = [];
  List<OrderModel> inProgressOrders = [];
  bool _loading = false;
  Timer? _timer;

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
      orders = orderModelFromJson(jsonEncode(f.data['data']));
      pendingOrders= [];
      inProgressOrders = [];
      orders.forEach((e){
        if (e.status == 'pending'){

          pendingOrders.add(e);
        }else if (e.status == 'on_road' || e.status == 'on_delivery' ){
          inProgressOrders.add(e);
        }
      });
      logd("pending order: $pendingOrders");
      setState(() {});
    } else {
      if (!mounted) return;
      Loading.toast(text: AppLocalizations.of(context)!.errorOccurred,
          isAlert: true,
          isSuccess: false);
    }
  }

  @override
  void initState() {
    // TODO: implement initState


    getUserOrders();

    _timer= Timer.periodic(
      const Duration(minutes: 10),
          (timer) {
        getUserOrders();
      },
    );
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _timer?.cancel();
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
              child: CircularAppBarBotton(
                iconSvg: Assets.svgs.notification,
                onTap: () {
                  context.go(AppRoute.notifications);
                },
              ),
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
                  Tab(text: appLocalizations.all),
                  Tab(text: appLocalizations.inAttent),
                  Tab(text: appLocalizations.inProgess),
                ],
              ),
            ),

            Expanded(
              child: TabBarView(
                children: [
                  _loading?Center(child: CircularProgressIndicator(),):DeliveriesHistoriqueAllView(orders: orders,),
                  _loading?Center(child: CircularProgressIndicator(),):DeliveriesHistoriquePendingView(orders: pendingOrders,),
                  _loading?Center(child: CircularProgressIndicator(),):DeliveriesHistoriqueInProgressView(orders: inProgressOrders,),
                ],
              ),
            ),
          ],
        ),
        floatingActionButton: Padding(
          padding: const EdgeInsets.only(bottom: 77),
          child: FloatingActionButton(
            onPressed: () {
              context.go(AppRoute.createOrder);
            },
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            backgroundColor: AppColors.orange700,
            child: Icon(Icons.add, color: AppColors.white50),
          ),
        ),
      ),
    );
  }
}
