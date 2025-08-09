import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:transplusconnect/core/models/order_model.dart';
import 'package:transplusconnect/core/utils/app_func.dart';

import '../apiService/parser_result.dart';
import '../config/providers.dart';

class TransporterAssignedOrdersStaterNotifier extends StateNotifier<List<OrderModel>> {

  Ref ref;
  TransporterAssignedOrdersStaterNotifier(this.ref) : super([]);

  Future<void> transporterAssignedOrders() async {
    final order = ref.read(orderControllerProvider);
    FetchData f = await order.getCurrentTransporterAssignedOrders();

    if (f.data != null) {
      state = orderModelFromJson(jsonEncode(f.data["data"]));
    } else {
      state = [];
      // Handle error if needed
    }
    logd('state $state');
  }


  changeOrderStatus(String orderId, String status) async {
    final order = ref.read(orderControllerProvider);

    state = state.map((order) {
      if (order.id == orderId) {
        return order.copyWith(status: status);
      }
      return order;
    }).toList();

  }

}