import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:transplusconnect/core/models/order_model.dart';

import '../apiService/parser_result.dart';
import '../config/providers.dart';
import '../utils/app_func.dart';

class PendingOrderNotifier extends StateNotifier<List<OrderModel>>{
  Ref ref;
  PendingOrderNotifier(this.ref) : super([]);

  bool loading = false;

  void getPendingOrders() async{

    List<OrderModel> orders = [];
    loading = true;
    final order = ref.read(orderControllerProvider);
    FetchData f = await order.getPendingOrders();
    loading = false;
    logd(f);
    if(f.data!=null){
      orders = orderModelFromJson(jsonEncode(f.data['data']));
      orders = orders.take(6).toList();
    }else{

      logd(f.error);
    }

    state = orders;
  }


  void addOrder(OrderModel order) {
    state = [...state, order];
  }

  void removeOrder(OrderModel order) {
    state = state.where((o) => o.id != order.id).toList();
  }

  void clearOrders() {
    state = [];
  }

}