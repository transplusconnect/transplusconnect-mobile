// To parse this JSON data, do
//
//     final createOrderModel = createOrderModelFromJson(jsonString);

import 'dart:convert';

CreateOrderModel createOrderModelFromJson(String str) => CreateOrderModel.fromJson(json.decode(str));

String createOrderModelToJson(CreateOrderModel data) => json.encode(data.toJson());

class CreateOrderModel {
  String natureId;
  List<String> elements;

  CreateOrderModel({
    required this.natureId,
    required this.elements,
  });

  CreateOrderModel copyWith({
    String? natureId,
    List<String>? elements,
  }) =>
      CreateOrderModel(
        natureId: natureId ?? this.natureId,
        elements: elements ?? this.elements,
      );

  factory CreateOrderModel.fromJson(Map<String, dynamic> json) => CreateOrderModel(
    natureId: json["natureId"],
    elements: List<String>.from(json["elements"].map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "natureId": natureId,
    "elements": List<dynamic>.from(elements.map((x) => x)),
  };
}
