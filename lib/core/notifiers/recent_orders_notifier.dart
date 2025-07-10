import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:transplusconnect/core/config/providers.dart';
import 'package:transplusconnect/core/models/order_model.dart';
import 'package:transplusconnect/core/utils/app_func.dart';

import '../apiService/parser_result.dart';

class RecentOrdersNotifier extends StateNotifier<List<OrderModel>?> {
  Ref ref;

  RecentOrdersNotifier({required this.ref}) : super(null);
  
  getRecentOrders()async{
    List<OrderModel> orders = [];
    
    final order = ref.read(orderControllerProvider);
    FetchData f = await order.getOrders();

    if(f.data!=null){
      orders = orderModelFromJson(jsonEncode(f.data['data']));
      orders = orders.take(6).toList();
      state = orders;
    }else{
      logd(f.data);
    }
  }

  initState(List<OrderModel> orders) async {
    state = orders;
  }
  
  
}
