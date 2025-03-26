import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/screens/home/widgets/delivery_widget.dart';

class DeliveriesActivesTempPage extends StatelessWidget {
  const DeliveriesActivesTempPage({super.key});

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
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 5.w),
          child: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            child: Column(
              children: [
                DeliveryWidget(deliveryState: DeliveryState.pending),
                DeliveryWidget(deliveryState: DeliveryState.accepted),
                DeliveryWidget(deliveryState: DeliveryState.inRoad),
                DeliveryWidget(deliveryState: DeliveryState.receive),
                DeliveryWidget(deliveryState: DeliveryState.inProgress),
                DeliveryWidget(deliveryState: DeliveryState.delivered),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
