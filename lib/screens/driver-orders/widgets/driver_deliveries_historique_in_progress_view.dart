import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/screens/home/widgets/delivery_widget.dart';

class DriverDeliveriesHistoriqueInProgressView extends StatelessWidget {
  const DriverDeliveriesHistoriqueInProgressView({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 5.w),
        child: Column(
          children: [
            SizedBox(height: 20),

            DeliveryWidget(deliveryState: DeliveryState.pending),
            DeliveryWidget(deliveryState: DeliveryState.inRoad),
            DeliveryWidget(deliveryState: DeliveryState.accepted),
            DeliveryWidget(deliveryState: DeliveryState.delivered),
            DeliveryWidget(deliveryState: DeliveryState.inProgress),
            DeliveryWidget(deliveryState: DeliveryState.receive),

            //
            SizedBox(height: 77),
          ],
        ),
      ),
    );
  }
}
