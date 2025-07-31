import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:transplusconnect/core/apiService/parser_result.dart';
import 'package:transplusconnect/core/config/providers.dart';
import 'package:transplusconnect/core/models/order_model.dart';
import 'package:transplusconnect/core/utils/loading.dart';
import 'package:transplusconnect/core/widgets/app_text.dart';
import 'package:transplusconnect/screens/home/widgets/delivery_widget.dart';

import '../../l10n/app_localizations.dart';

class DeliveriesActivesTempPage extends ConsumerStatefulWidget {
  const DeliveriesActivesTempPage({super.key});

  @override
  ConsumerState<DeliveriesActivesTempPage> createState() => _DeliveriesActivesTempPageState();
}

class _DeliveriesActivesTempPageState extends ConsumerState<DeliveriesActivesTempPage> {
  List<OrderModel> orders = [];
  bool _loading = false;

  Timer? _timer;

  void getUserOrders() async{
    setState(() {
      _loading = true;
    });
    final order = ref.read(orderControllerProvider);
    FetchData f = await order.getOrders();
    setState(() {
      _loading = false;
    });

    if(f.data!=null){
      orders = orderModelFromJson(jsonEncode(f.data['data']));
      orders = orders.take(6).toList();
    }else{
      if(!mounted)return;
      Loading.toast(text: AppLocalizations.of(context)!.errorOccurred, isAlert: true , isSuccess: false);
    }

  }

  void updateOrdersPeriodically() async{
    List<OrderModel> newOrders = [];
    final order = ref.read(orderControllerProvider);
    FetchData f = await order.getOrders();
    if(f.data!=null){
      newOrders = orderModelFromJson(jsonEncode(f.data['data']));
      newOrders = newOrders.take(6).toList();
      setState(() {
          orders = newOrders;
      });
    }else{
      if(!mounted)return;
      Loading.toast(text: AppLocalizations.of(context)!.errorOccurred, isAlert: true , isSuccess: false);
    }
  }

  @override
  void initState() {
    super.initState();
    getUserOrders();
    _timer = Timer.periodic(Duration(seconds: 10), (timer) {
      updateOrdersPeriodically();
    });

  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            context.go('/');
          },
          icon: Icon(Icons.close),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                  physics: BouncingScrollPhysics(),
                  child:_loading?Center(child: CircularProgressIndicator(),):
                  orders.isEmpty?
                      Center(child: AppText(AppLocalizations.of(context)!.noOrderAvailable),)
                      :Column(
                    children: [
                      ...orders.map((order)=>DeliveryWidget(order: order))
                    ],
                  )

              ),
            ),
          ],
        ),
      ),
    );
  }
}
