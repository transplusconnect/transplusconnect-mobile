// To parse this JSON data, do
//
//     final orderModel = orderModelFromJson(jsonString);

import 'dart:convert';

List<OrderModel> orderModelFromJson(String str) => List <OrderModel>.from(jsonDecode(str).map((x)=> OrderModel.fromJson(x)));

String orderModelToJson(OrderModel data) => json.encode(data.toJson());

class OrderModel {
  String id;
  String userId;
  String natureId;
  String weight;
  String weightUnit;
  String code;
  String ? type;
  String ? volume;
  String ? description;
  String ? estimatedTime;
  String ? estimatedPrice;
  String ? estimatedDistance;
  int  ? floorNumber;
  String ? photo1Url;
  String ? photo2Url;
  int helpLoading;
  String status;
  int isReserved;
  dynamic  expectedDeliveryDate;
  dynamic  expectedDeliveryTime;
  dynamic transporterId;
  String ? deliveryPrice;
  String ? helpLoadingPrice;
  String ? appMaintenanceFee;
  String ? totalPrice;
  DateTime createdAt;
  DateTime updatedAt;

  OrderModel({
    required this.id,
    required this.userId,
    required this.natureId,
    required this.weight,
    required this.weightUnit,
    required this.code,
    this.type,
    this.volume,
    this.description,
     this.estimatedTime,
     this.estimatedPrice,
     this.estimatedDistance,
     this.floorNumber,
     this.photo1Url,
     this.photo2Url,
    required this.helpLoading,
    required this.status,
    required this.isReserved,
     this.expectedDeliveryDate,
     this.expectedDeliveryTime,
     this.transporterId,
     this.deliveryPrice,
     this.helpLoadingPrice,
     this.appMaintenanceFee,
     this.totalPrice,
    required this.createdAt,
    required this.updatedAt,
  });

  OrderModel copyWith({
    String? id,
    String? userId,
    String? natureId,
    String? weight,
    String? weightUnit,
    String? code,
    String? type,
    String? volume,
    String? description,
    String? estimatedTime,
    String? estimatedPrice,
    String? estimatedDistance,
    int? floorNumber,
    String? photo1Url,
    String? photo2Url,
    int? helpLoading,
    String? status,
    int? isReserved,
    dynamic expectedDeliveryDate,
    dynamic expectedDeliveryTime,
    dynamic transporterId,
    String? deliveryPrice,
    String? helpLoadingPrice,
    String? appMaintenanceFee,
    String? totalPrice,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) =>
      OrderModel(
        id: id ?? this.id,
        userId: userId ?? this.userId,
        natureId: natureId ?? this.natureId,
        weight: weight ?? this.weight,
        weightUnit: weightUnit ?? this.weightUnit,
        code: code ?? this.code,
        type: type ?? this.type,
        volume: volume ?? this.volume,
        description: description ?? this.description,
        estimatedTime: estimatedTime ?? this.estimatedTime,
        estimatedPrice: estimatedPrice ?? this.estimatedPrice,
        estimatedDistance: estimatedDistance ?? this.estimatedDistance,
        floorNumber: floorNumber ?? this.floorNumber,
        photo1Url: photo1Url ?? this.photo1Url,
        photo2Url: photo2Url ?? this.photo2Url,
        helpLoading: helpLoading ?? this.helpLoading,
        status: status ?? this.status,
        isReserved: isReserved ?? this.isReserved,
        expectedDeliveryDate: expectedDeliveryDate ?? this.expectedDeliveryDate,
        expectedDeliveryTime: expectedDeliveryTime ?? this.expectedDeliveryTime,
        transporterId: transporterId ?? this.transporterId,
        deliveryPrice: deliveryPrice ?? this.deliveryPrice,
        helpLoadingPrice: helpLoadingPrice ?? this.helpLoadingPrice,
        appMaintenanceFee: appMaintenanceFee ?? this.appMaintenanceFee,
        totalPrice: totalPrice ?? this.totalPrice,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );

  factory OrderModel.fromJson(Map<String, dynamic> json) => OrderModel(
    id: json["id"],
    userId: json["user_id"],
    natureId: json["nature_id"],
    weight: json["weight"],
    weightUnit: json["weight_unit"],
    code: json["code"],
    type: json["type"],
    volume: json["volume"],
    description: json["description"],
    estimatedTime: json["estimated_time"],
    estimatedPrice: json["estimated_price"],
    estimatedDistance: json["estimated_distance"],
    floorNumber: json["floor_number"],
    photo1Url: json["photo_1_url"],
    photo2Url: json["photo_2_url"],
    helpLoading: json["help_loading"],
    status: json["status"],
    isReserved: json["is_reserved"],
    expectedDeliveryDate: json["expected_delivery_date"],
    expectedDeliveryTime: json["expected_delivery_time"],
    transporterId: json["transporter_id"],
    deliveryPrice: json["delivery_price"],
    helpLoadingPrice: json["help_loading_price"],
    appMaintenanceFee: json["app_maintenance_fee"],
    totalPrice: json["total_price"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user_id": userId,
    "nature_id": natureId,
    "weight": weight,
    "weight_unit": weightUnit,
    "code": code,
    "type": type,
    "volume": volume,
    "description": description,
    "estimated_time": estimatedTime,
    "estimated_price": estimatedPrice,
    "estimated_distance": estimatedDistance,
    "floor_number": floorNumber,
    "photo_1_url": photo1Url,
    "photo_2_url": photo2Url,
    "help_loading": helpLoading,
    "status": status,
    "is_reserved": isReserved,
    "expected_delivery_date": expectedDeliveryDate,
    "expected_delivery_time": expectedDeliveryTime,
    "transporter_id": transporterId,
    "delivery_price": deliveryPrice,
    "help_loading_price": helpLoadingPrice,
    "app_maintenance_fee": appMaintenanceFee,
    "total_price": totalPrice,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
  };
}


