// To parse this JSON data, do
//
//     final promotion = promotionFromJson(jsonString);

import 'dart:convert';

List<Promotion> promotionFromJson(String str) => List<Promotion>.from(jsonDecode(str).map((x)=>Promotion.fromJson(x))) ;

String promotionToJson(Promotion data) => json.encode(data.toJson());

class Promotion {
  int id;
  String code;
  int discount;
  int? availableUsage;
  int? usage;
  DateTime? startDate;
  DateTime? endDate;
  String status;
  DateTime createdAt;
  DateTime updatedAt;

  Promotion({
    required this.id,
    required this.code,
    required this.discount,
    this.availableUsage,
    this.usage,
    this.startDate,
    this.endDate,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  Promotion copyWith({
    int? id,
    String? code,
    int? discount,
    int? availableUsage,
    int? usage,
    DateTime? startDate,
    DateTime? endDate,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) =>
      Promotion(
        id: id ?? this.id,
        code: code ?? this.code,
        discount: discount ?? this.discount,
        availableUsage: availableUsage ?? this.availableUsage,
        usage: usage ?? this.usage,
        startDate: startDate ?? this.startDate,
        endDate: endDate ?? this.endDate,
        status: status ?? this.status,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );

  factory Promotion.fromJson(Map<String, dynamic> json) => Promotion(
    id: json["id"],
    code: json["code"],
    discount: json["discount"],
    availableUsage: json["available_usage"],
    usage: json["usage"],
    startDate: json["start_date"] == null ? null : DateTime.parse(json["start_date"]),
    endDate: json["end_date"] == null ? null : DateTime.parse(json["end_date"]),
    status: json["status"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "code": code,
    "discount": discount,
    "available_usage": availableUsage,
    "usage": usage,
    "start_date": "${startDate!.year.toString().padLeft(4, '0')}-${startDate!.month.toString().padLeft(2, '0')}-${startDate!.day.toString().padLeft(2, '0')}",
    "end_date": "${endDate!.year.toString().padLeft(4, '0')}-${endDate!.month.toString().padLeft(2, '0')}-${endDate!.day.toString().padLeft(2, '0')}",
    "status": status,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
  };
}
