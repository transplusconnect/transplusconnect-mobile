import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/screens/home/widgets/delivery_widget.dart';

class DriverDeliveriesHistoriqueReservation extends StatelessWidget {
  const DriverDeliveriesHistoriqueReservation({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 5.w),
        child: Column(
          children: [
            SizedBox(height: 20),

            DeliveryWidget(deliveryState: DeliveryState.reservation),
            DeliveryWidget(deliveryState: DeliveryState.reservation),
            SizedBox(height: 77),
          ],
        ),
      ),
    );
  }
}
