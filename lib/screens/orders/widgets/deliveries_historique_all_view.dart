import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/screens/home/widgets/delivery_widget.dart';

import '../../../core/apiService/parser_result.dart';
import '../../../core/config/providers.dart';
import '../../../core/models/order_model.dart';
import '../../../core/utils/loading.dart';
import '../../../l10n/app_localizations.dart';

class DeliveriesHistoriqueAllView extends StatelessWidget {
  final List<OrderModel> orders;

  const DeliveriesHistoriqueAllView({super.key, required this.orders});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 5.w),
        child: Column(
          children: [
            SizedBox(height: 20),
            ...orders.map((order)=>DeliveryWidget(order: order)),
            SizedBox(height: 77),
          ],
        ),
      ),
    );
  }
}
