// To parse this JSON data, do
//
//     final notification = notificationFromJson(jsonString);

import 'dart:convert';

NotificationModel notificationFromJson(String str) => NotificationModel.fromJson(json.decode(str));
List<NotificationModel> notificationListFromJson(String str) => List<NotificationModel>.from(json.decode(str).map((x) => NotificationModel.fromJson(x)));

String notificationToJson(NotificationModel data) => json.encode(data.toJson());

class NotificationModel {
  String id;
  String type;
  String title;
  String message;
  Data data;
  dynamic readAt;
  String userId;
  DateTime createdAt;
  DateTime updatedAt;
  dynamic deletedAt;

  NotificationModel({
    required this.id,
    required this.type,
    required this.title,
    required this.message,
    required this.data,
    required this.readAt,
    required this.userId,
    required this.createdAt,
    required this.updatedAt,
    required this.deletedAt,
  });

  NotificationModel copyWith({
    String? id,
    String? type,
    String? title,
    String? message,
    Data? data,
    dynamic readAt,
    String? userId,
    DateTime? createdAt,
    DateTime? updatedAt,
    dynamic deletedAt,
  }) =>
      NotificationModel(
        id: id ?? this.id,
        type: type ?? this.type,
        title: title ?? this.title,
        message: message ?? this.message,
        data: data ?? this.data,
        readAt: readAt ?? this.readAt,
        userId: userId ?? this.userId,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        deletedAt: deletedAt ?? this.deletedAt,
      );

  factory NotificationModel.fromJson(Map<String, dynamic> json) => NotificationModel(
    id: json["id"],
    type: json["type"],
    title: json["title"],
    message: json["message"],
    data: Data.fromJson(json["data"]),
    readAt: json["read_at"],
    userId: json["user_id"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
    deletedAt: json["deleted_at"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "type": type,
    "title": title,
    "message": message,
    "data": data.toJson(),
    "read_at": readAt,
    "user_id": userId,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
    "deleted_at": deletedAt,
  };
}

class Data {
  final String type;
  final String? orderId;

  Data({
    required this.type,
    this.orderId,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    type: json["type"],
    orderId: json["order_id"],
  );

  Map<String, dynamic> toJson() => {
    "type": type,
    if (orderId != null) "order_id": orderId,
  };

  Data copyWith({
    String? type,
    String? orderId,
  }) =>
      Data(
        type: type ?? this.type,
        orderId: orderId ?? this.orderId,
      );
}

