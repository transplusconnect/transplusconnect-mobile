

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:transplusconnect/core/models/address_model.dart';
import 'package:transplusconnect/core/models/create_order_model.dart';
import 'package:transplusconnect/core/utils/app_func.dart';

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
    logd("${state.markers} ${state.distance} ${state.price} ${state.estimatedDuration} ${state.polylines}");
  }

  setHelpToChargement(bool helpToChargement){
    state = state.copyWith(helpToChargement: helpToChargement);
  }

  setDescription(String description){
    state = state.copyWith(description: description);
  }
  setNbrEtage(int nbrEtage){
    state = state.copyWith(nbrEtage: nbrEtage);
  }

  removeElement(String element) {
    List<String> updatedElements = List.from(state.elements);
    updatedElements.remove(element);
    state = state.copyWith(elements: updatedElements);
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