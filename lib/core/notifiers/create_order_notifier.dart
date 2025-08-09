

import 'package:flutter/material.dart';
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
    calculateTotalTarif();
  }

  setDescription(String description){
    state = state.copyWith(description: description);
  }
  setNbrEtage(int nbrEtage){
    if (nbrEtage < 0) {
      nbrEtage = 0; // Ensure nbrEtage is not negative
    }
    if(!state.helpToChargement){
      nbrEtage = 0; // If help to chargement is false, set nbrEtage to 0
    }
    state = state.copyWith(nbrEtage: nbrEtage);
    calculateTotalTarif();
  }

  removeElement(String element) {
    List<String> updatedElements = List.from(state.elements);
    updatedElements.remove(element);
    state = state.copyWith(elements: updatedElements);
  }
  setWeight(String weight) {
    state = state.copyWith(weight: weight);
  }

  setIsReservation(bool isReservation) {
    state = state.copyWith(isReservation: isReservation);
  }
  setReservationDate(DateTime? reservationDate) {
    state = state.copyWith(reservationDate: reservationDate);
  }
  setReservationTime(TimeOfDay? reservationTime) {
    state = state.copyWith(reservationTime: reservationTime);
  }
  setHeight(double? height) {
    state = state.copyWith(height: height);
  }
  setWidth(double? width) {
    state = state.copyWith(width: width);
  }
  setLength(double? length) {
    state = state.copyWith(length: length);
  }

  setVolume(String? volumePlage) {
    state = state.copyWith(volumePlage: volumePlage);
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

  void calculateTotalTarif() {
    const double tarifBase = 50.0;
    const double tarifParKmSupplementaire = 2.0;
    const double distanceIncluse = 15.0;
    const double tarifParEtage = 5.0;
    const double tarifAide = 15.0;

    double total = tarifBase;

    // Supplément distance
    if (state.distance > distanceIncluse) {
      double kmSup = state.distance - distanceIncluse;
      total += kmSup * tarifParKmSupplementaire;
    }

    // Supplément étages
    total += state.nbrEtage * tarifParEtage;

    // Aide chargement/déchargement
    if (state.helpToChargement) {
      total += tarifAide;
    }

    state = state.copyWith(price: total);
  }


  disposeNotifier() {
    state = CreateOrderModel(natureId: "", elements: [], recoveryAddress: null, deliveryAddress: null);
  }



}