// To parse this JSON data, do
//
//     final orderModel = orderModelFromJson(jsonString);

import 'dart:convert';

import 'location_model.dart';


List<OrderModel> orderModelFromJson(String str) => List<OrderModel>.from(json.decode(str).map((x) => OrderModel.fromJson(x)));

String orderModelToJson(List<OrderModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class OrderModel {
  String id;
  int? height;
  int? width;
  int? length;
  String userId;
  String natureId;
  String weight;
  String weightUnit;
  String code;
  String type;
  String volume;
  String? description;
  int estimatedTime;
  String estimatedPrice;
  String estimatedDistance;
  int? floorNumber;
  String photo1Url;
  dynamic photo2Url;
  int helpLoading;
  String status;
  String? acceptedAt;
  String? retrievedAt;
  String? deliveredAt;
  int isReserved;
  dynamic expectedDeliveryDate;
  dynamic expectedDeliveryTime;
  bool isReviewed;
  dynamic transporterId;
  String deliveryPrice;
  String helpLoadingPrice;
  String? appMaintenanceFee;
  String totalPrice;
  dynamic expressPrice;
  dynamic waitMinutes;
  dynamic waitPrice;
  int? insurance;
  dynamic insurancePrice;
  DateTime createdAt;
  DateTime updatedAt;
  dynamic deletedAt;
  OrderNature nature;
  List<OrderConstituant> constituants;
  List<LocationModel> locations;
  TransporterOrderUser? transporterUser;


  OrderModel({
    required this.id,
    required this.height,
    required this.width,
    required this.length,
    required this.userId,
    required this.natureId,
    required this.weight,
    required this.weightUnit,
    required this.code,
    required this.type,
    required this.volume,
    required this.description,
    required this.estimatedTime,
    required this.estimatedPrice,
    required this.estimatedDistance,
    required this.floorNumber,
    required this.photo1Url,
    required this.photo2Url,
    required this.helpLoading,
    required this.status,
    required this.acceptedAt,
    required this.retrievedAt,
    required this.deliveredAt,
    required this.isReserved,
    required this.expectedDeliveryDate,
    required this.expectedDeliveryTime,
    required this.isReviewed,
    required this.transporterId,
    required this.deliveryPrice,
    required this.helpLoadingPrice,
    required this.appMaintenanceFee,
    required this.totalPrice,
    required this.expressPrice,
    required this.waitMinutes,
    required this.waitPrice,
    required this.insurance,
    required this.insurancePrice,
    required this.createdAt,
    required this.updatedAt,
    required this.deletedAt,
    required this.nature,
    required this.constituants,
    required this.locations,
    this.transporterUser
  });

  OrderModel copyWith({
    String? id,
    int? height,
    int? width,
    int? length,
    String? userId,
    String? natureId,
    String? weight,
    String? weightUnit,
    String? code,
    String? type,
    String? volume,
    String? description,
    int? estimatedTime,
    String? estimatedPrice,
    String? estimatedDistance,
    int? floorNumber,
    String? photo1Url,
    dynamic photo2Url,
    int? helpLoading,
    String? status,
    String? acceptedAt,
    String? retrievedAt,
    String? deliveredAt,
    int? isReserved,
    dynamic expectedDeliveryDate,
    dynamic expectedDeliveryTime,
    bool? isReviewed,
    dynamic transporterId,
    String? deliveryPrice,
    String? helpLoadingPrice,
    String? appMaintenanceFee,
    String? totalPrice,
    int? express,
    dynamic expressPrice,
    dynamic waitMinutes,
    dynamic waitPrice,
    int? insurance,
    dynamic insurancePrice,
    DateTime? createdAt,
    DateTime? updatedAt,
    dynamic deletedAt,
    OrderNature? nature,
    List<OrderConstituant>? constituants,
    List<LocationModel>? locations,
    TransporterOrderUser? transporterUser,
  }) =>
      OrderModel(
        id: id ?? this.id,
        height: height ?? this.height,
        width: width ?? this.width,
        length: length ?? this.length,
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
        acceptedAt: acceptedAt ?? this.acceptedAt,
        deliveredAt: deliveredAt ?? this.deliveredAt,
        retrievedAt: retrievedAt ?? this.retrievedAt,
        isReserved: isReserved ?? this.isReserved,
        expectedDeliveryDate: expectedDeliveryDate ?? this.expectedDeliveryDate,
        expectedDeliveryTime: expectedDeliveryTime ?? this.expectedDeliveryTime,
        isReviewed: isReviewed ?? this.isReviewed,
        transporterId: transporterId ?? this.transporterId,
        deliveryPrice: deliveryPrice ?? this.deliveryPrice,
        helpLoadingPrice: helpLoadingPrice ?? this.helpLoadingPrice,
        appMaintenanceFee: appMaintenanceFee ?? this.appMaintenanceFee,
        totalPrice: totalPrice ?? this.totalPrice,
        expressPrice: expressPrice ?? this.expressPrice,
        waitMinutes: waitMinutes ?? this.waitMinutes,
        waitPrice: waitPrice ?? this.waitPrice,
        insurance: insurance ?? this.insurance,
        insurancePrice: insurancePrice ?? this.insurancePrice,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        deletedAt: deletedAt ?? this.deletedAt,
        nature: nature ?? this.nature,
        constituants: constituants ?? this.constituants,
        locations: locations ?? this.locations,
        transporterUser: transporterUser ?? this.transporterUser,

      );

  factory OrderModel.fromJson(Map<String, dynamic> json) => OrderModel(
    id: json["id"],
    height: json["height"],
    width: json["width"],
    length: json["length"],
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
    acceptedAt: json["accepted_at"],
    retrievedAt: json["retrieved_at"],
    deliveredAt: json["delivered_at"],
    isReserved: json["is_reserved"],
    expectedDeliveryDate: json["expected_delivery_date"],
    expectedDeliveryTime: json["expected_delivery_time"],
    isReviewed: json["is_reviewed"]==1 ? true:false,
    transporterId: json["transporter_id"],
    deliveryPrice: json["delivery_price"],
    helpLoadingPrice: json["help_loading_price"],
    appMaintenanceFee: json["app_maintenance_fee"],
    totalPrice: json["total_price"],
    expressPrice: json["express_price"],
    waitMinutes: json["wait_minutes"],
    waitPrice: json["wait_price"],
    insurance: json["insurance"],
    insurancePrice: json["insurance_price"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
    deletedAt: json["deleted_at"],
    nature: OrderNature.fromJson(json["nature"]),
    constituants: List<OrderConstituant>.from(json["constituants"].map((x) => OrderConstituant.fromJson(x))),
    locations: List<LocationModel>.from(json["locations"].map((x) => LocationModel.fromJson(x))),
    transporterUser: json["transporter"] != null
        ? TransporterOrderUser.fromJson(json["transporter"]['user']) : null,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "height": height,
    "width": width,
    "length": length,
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
    "accepted_at" : acceptedAt,
    "retrieved_at" : retrievedAt,
    "delivered_at" : deliveredAt,
    "is_reserved": isReserved,
    "expected_delivery_date": expectedDeliveryDate,
    "expected_delivery_time": expectedDeliveryTime,
    "is_reviewed":isReviewed,
    "transporter_id": transporterId,
    "delivery_price": deliveryPrice,
    "help_loading_price": helpLoadingPrice,
    "app_maintenance_fee": appMaintenanceFee,
    "total_price": totalPrice,
    "express_price": expressPrice,
    "wait_minutes": waitMinutes,
    "wait_price": waitPrice,
    "insurance": insurance,
    "insurance_price": insurancePrice,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
    "deleted_at": deletedAt,
    "nature": nature.toJson(),
    "constituants": List<dynamic>.from(constituants.map((x) => x.toJson())),
    "locations": List<dynamic>.from(locations.map((x) => x.toJson())),
  };
}

class OrderConstituant {
  String id;
  String natureId;
  String name;


  OrderConstituant({
    required this.id,
    required this.natureId,
    required this.name,

  });

  OrderConstituant copyWith({
    String? id,
    String? natureId,
    String? name,

  }) =>
      OrderConstituant(
        id: id ?? this.id,
        natureId: natureId ?? this.natureId,
        name: name ?? this.name,
      );

  factory OrderConstituant.fromJson(Map<String, dynamic> json) => OrderConstituant(
    id: json["id"],
    natureId: json["nature_id"],
    name: json["name"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "nature_id": natureId,
    "name": name,
  };
}



class OrderNature {
  String id;
  String name;
  String description;
  String imageUrl;

  OrderNature({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,

  });

  OrderNature copyWith({
    String? id,
    String? name,
    String? description,
    String? imageUrl,

  }) =>
      OrderNature(
        id: id ?? this.id,
        name: name ?? this.name,
        description: description ?? this.description,
        imageUrl: imageUrl ?? this.imageUrl,
      );

  factory OrderNature.fromJson(Map<String, dynamic> json) => OrderNature(
    id: json["id"],
    name: json["name"],
    description: json["description"],
    imageUrl: json["image_url"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "description": description,
    "image_url": imageUrl,

  };

}

class Review {
  String id;
  String content;
  int rating;
  String userId;

  Review({
    required this.id,
    required this.content,
    required this.rating,
    required this.userId,
  });

  Review copyWith({
    String? id,
    String? content,
    int? rating,
    String? userId,
  }) =>
      Review(
        id: id ?? this.id,
        content: content ?? this.content,
        rating: rating ?? this.rating,
        userId: userId ?? this.userId,
      );

  factory Review.fromJson(Map<String, dynamic> json) => Review(
    id: json["id"],
    content: json["content"],
    rating: json["rating"],
    userId: json["user_id"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "content": content,
    "rating": rating,
    "user_id": userId,
  };
}

class TransporterOrderUser {
  String id;
  String lastName;
  String firstName;
  String email;
  String role;
  String phoneNumber;
  int verified;

  TransporterOrderUser({
    required this.id,
    required this.lastName,
    required this.firstName,
    required this.email,
    required this.role,
    required this.phoneNumber,
    required this.verified,
  });

  TransporterOrderUser copyWith({
    String? id,
    String? lastName,
    String? firstName,
    String? email,
    String? role,
    String? phoneNumber,
    int? verified,
  }) =>
      TransporterOrderUser(
        id: id ?? this.id,
        lastName: lastName ?? this.lastName,
        firstName: firstName ?? this.firstName,
        email: email ?? this.email,
        role: role ?? this.role,
        phoneNumber: phoneNumber ?? this.phoneNumber,
        verified: verified ?? this.verified,
      );

  factory TransporterOrderUser.fromJson(Map<String, dynamic> json) => TransporterOrderUser(
    id: json["id"],
    lastName: json["last_name"],
    firstName: json["first_name"],
    email: json["email"],
    role: json["role"],
    phoneNumber: json["phone_number"],
    verified: json["verified"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "last_name": lastName,
    "first_name": firstName,
    "email": email,
    "role": role,
    "phone_number": phoneNumber,
    "verified": verified,
  };
}
