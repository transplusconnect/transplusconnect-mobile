import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/models/order_model.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/utils/app_func.dart';
import 'package:transplusconnect/core/widgets/app_text.dart';
import 'package:transplusconnect/core/widgets/circula_app_bar_botton.dart';
import 'package:transplusconnect/gen/assets.gen.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';
import 'package:transplusconnect/screens/driver-home/widgets/order_widget.dart';

import '../../core/apiService/parser_result.dart';
import '../../core/config/providers.dart';
import '../../core/utils/loading.dart';

class DriverHomeScreen extends ConsumerStatefulWidget {
  const DriverHomeScreen({super.key});

  @override
  ConsumerState<DriverHomeScreen> createState() => _DriverHomeScreenState();
}

class _DriverHomeScreenState extends ConsumerState<DriverHomeScreen> {

  List<OrderModel> orders = [];
  bool _loading = false;

  void getPendingOrders() async{
    setState(() {
      _loading = true;
    });
    final order = ref.read(orderControllerProvider);
    FetchData f = await order.getPendingOrders();
    setState(() {
      _loading = false;
    });
    logd(f);
    if(f.data!=null){
      orders = orderModelFromJson(jsonEncode(f.data['data']));
      orders = orders.take(6).toList();
    }else{
      if(!mounted)return;
      Loading.toast(text: AppLocalizations.of(context)!.errorOccurred, isAlert: true , isSuccess: false);
    }

  }

  @override
  void initState() {
    super.initState();
    getPendingOrders();
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 5.w),
        child: Column(
          children: [
            // My custom App Bar
            Padding(
              padding: EdgeInsets.symmetric(vertical: 2.h),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppText(
                          'Hello Mr Driver !',
                          color: AppColors.black400,
                          weight: FontWeight.w600,
                          size: 14,
                        ),
                        AppText(
                          'Angers, Rue 123 Parfum des fleurs',
                          color: AppColors.orange700,
                          weight: FontWeight.w600,
                          size: 16,
                        ),
                      ],
                    ),
                  ),

                  CircularAppBarBotton(iconSvg: Assets.svgs.notification),
                ],
              ),
            ),

            // body
            _loading?Center(child: CircularProgressIndicator(),) :Expanded(
              child:
                      orders.isEmpty? Center(
                        child: AppText(
                          appLocalizations.noOrderInWaiting,
                          weight: FontWeight.w600,
                          size: 16,
                          color: AppColors.black500,
                        ),
                      )
                      : SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                top: 30,
                                bottom: 20,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  AppText(
                                    appLocalizations.ordersInWaiting,
                                    weight: FontWeight.w600,
                                    size: 20,
                                  ),
                                  AppText(
                                    appLocalizations.lastUpdate('il y a 1 min'),
                                    weight: FontWeight.w400,
                                    size: 14,
                                  ),
                                ],
                              ),
                            ),
                            ...orders.map((order)=>OrderWidget(order: order)),
                            //bottom padding
                            SizedBox(height: 77),
                          ],
                        ),
                      ),
            ),
          ],
        ),
      ),
    );
  }
}
