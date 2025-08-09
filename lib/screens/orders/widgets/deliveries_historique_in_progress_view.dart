import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/models/order_model.dart';
import 'package:transplusconnect/screens/home/widgets/delivery_widget.dart';

class DeliveriesHistoriqueInProgressView extends StatelessWidget {
  final List<OrderModel> orders;

  const DeliveriesHistoriqueInProgressView({super.key, required this.orders});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 5.w),
        child: Column(
          children: [
            SizedBox(height: 20),
            ...orders.map((order)=>DeliveryWidget(order: order)),
            //
            SizedBox(height: 77),
          ],
        ),
      ),
    );
  }
}
