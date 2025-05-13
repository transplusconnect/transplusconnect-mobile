

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:transplusconnect/core/models/create_order_model.dart';

class CreateOrderNotifier extends StateNotifier<CreateOrderModel>{
  Ref ref;
  CreateOrderNotifier(this.ref):super(CreateOrderModel(natureId: "",elements: []));



  setNatureId(String natureId){

    state = state.copyWith(natureId: natureId);
  }

  setNatureElements(List<String> elements){
    state = state.copyWith(elements: elements);
  }
}