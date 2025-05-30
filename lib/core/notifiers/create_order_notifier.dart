

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:transplusconnect/core/models/address_model.dart';
import 'package:transplusconnect/core/models/create_order_model.dart';

class CreateOrderNotifier extends StateNotifier<CreateOrderModel>{
  Ref ref;
  CreateOrderNotifier(this.ref):super(CreateOrderModel(natureId: "", elements: [], recoveryAddress: null, deliveryAddress: null));

  setNatureId(String natureId){

    state = state.copyWith(natureId: natureId);
  }

  setNatureElements(List<String> elements){
    state = state.copyWith(elements: elements);
  }

  setRecoveryAddress(AddressModel recoveryAddress){
    state = state.copyWith(recoveryAddress: recoveryAddress);
  }
  setDeliveryAddress(AddressModel deliveryAddress){
    state = state.copyWith(deliveryAddress: deliveryAddress);
  }

  setCompleteOrder(CreateOrderModel order){
    state = order;
  }


  double calculateDistancePrice(double distanceKm) {
    const double tarifBase = 50.0;
    const double tarifParKmSupplementaire = 2.0;
    const double distanceIncluse = 15.0;

    if (distanceKm <= distanceIncluse) {
      return tarifBase;
    } else {
      double kmSup = distanceKm - distanceIncluse;
      return tarifBase + (kmSup * tarifParKmSupplementaire);
    }
  }

  double calculateTotalTarif({
    required double distanceKm,
    required int etages,
    required bool aideChargement,
  }) {
    const double tarifBase = 50.0;
    const double tarifParKmSupplementaire = 2.0;
    const double distanceIncluse = 15.0;
    const double tarifParEtage = 5.0;
    const double tarifAide = 15.0;

    double total = tarifBase;

    // Supplément distance
    if (distanceKm > distanceIncluse) {
      double kmSup = distanceKm - distanceIncluse;
      total += kmSup * tarifParKmSupplementaire;
    }

    // Supplément étages
    total += etages * tarifParEtage;

    // Aide chargement/déchargement
    if (aideChargement) {
      total += tarifAide;
    }

    return total;
  }


}