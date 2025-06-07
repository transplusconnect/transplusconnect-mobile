// To parse this JSON data, do
//
//     final createOrderModel = createOrderModelFromJson(jsonString);

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:transplusconnect/core/models/address_model.dart';

CreateOrderModel createOrderModelFromJson(String str) => CreateOrderModel.fromJson(json.decode(str));

String createOrderModelToJson(CreateOrderModel data) => json.encode(data.toJson());

class CreateOrderModel {
  String natureId;
  List<String> elements;
  AddressModel? recoveryAddress;
  AddressModel? deliveryAddress;
  double distance = 0.0;
  double price = 0.0;
  String  estimatedDuration = "0 min";
  Set<Polyline> polylines = {};
   Set<Marker> markers = {};
   bool helpToChargement = false;
   String description = "";
   int nbrEtage = 0;
   String weight = "0.0 kg";
   bool isReservation = false;
   DateTime ? reservationDate;
   TimeOfDay ? reservationTime;
   double? height;
    double? width;
    double? length;
    String? volumePlage;

  CreateOrderModel({
    required this.natureId,
    required this.elements,
    required this.recoveryAddress,
    required this.deliveryAddress,
    this.distance = 0.0,
    this.price = 0.0,
    this.estimatedDuration = "0.0",
    this.polylines = const {},
    this.markers = const {},
    this.helpToChargement = false,
    this.description = "",
    this.nbrEtage = 0,
    this.weight = "0.0 kg",
    this.isReservation = false,
    this.reservationDate,
    this.reservationTime,
    this.height,
    this.width,
    this.length,
    this.volumePlage,

  });

  CreateOrderModel copyWith({
    String? natureId,
    List<String>? elements,
    AddressModel? recoveryAddress,
    AddressModel? deliveryAddress,
    double? distance,
    double? price,
    String? estimatedDuration,
    Set<Polyline>? polylines,
    Set<Marker>? markers,
    bool? helpToChargement,
    String? description,
    int? nbrEtage,
    String? weight,
    bool? isReservation,
    DateTime? reservationDate,
    TimeOfDay? reservationTime,
    double? height,
    double? width,
    double? length,
    String? volumePlage,
  }) =>
      CreateOrderModel(
        natureId: natureId ?? this.natureId,
        elements: elements ?? this.elements,
        recoveryAddress: recoveryAddress ?? this.recoveryAddress,
        deliveryAddress: deliveryAddress ?? this.deliveryAddress,
        distance: distance ?? this.distance,
        price: price ?? this.price,
        estimatedDuration: estimatedDuration ?? this.estimatedDuration,
        polylines: polylines ?? this.polylines,
        markers: markers ?? this.markers,
        helpToChargement: helpToChargement ?? this.helpToChargement,
        description: description ?? this.description,
        nbrEtage: nbrEtage ?? this.nbrEtage,
        weight: weight ?? this.weight,
        isReservation: isReservation ?? this.isReservation,
        reservationDate: reservationDate ?? this.reservationDate,
        reservationTime: reservationTime ?? this.reservationTime,
        height: height ?? this.height,
        width: width ?? this.width,
        length: length ?? this.length,
        volumePlage: volumePlage ?? this.volumePlage
      );

  factory CreateOrderModel.fromJson(Map<String, dynamic> json) => CreateOrderModel(
    natureId: json["natureId"],
    elements: List<String>.from(json["elements"].map((x) => x)),
    recoveryAddress: json["recoveryAddress"] != null ? AddressModel.fromJson(json["recoveryAddress"]) : null,
    deliveryAddress: json["deliveryAddress"] != null ? AddressModel.fromJson(json["deliveryAddress"]) : null,
    distance: json["distance"]?.toDouble() ?? 0.0,
    price: json["price"]?.toDouble() ?? 0.0,
    estimatedDuration: json["estimatedDuration"]?.toDouble() ?? 0.0,
    polylines:  {},
    markers: {},
    helpToChargement: json["helpToChargement"] ?? false,
  );

  Map<String, dynamic> toJson() => {
    "natureId": natureId,
    "elements": List<dynamic>.from(elements.map((x) => x)),
  };


}
