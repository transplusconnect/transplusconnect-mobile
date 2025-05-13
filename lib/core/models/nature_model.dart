// To parse this JSON data, do
//
//     final nature = natureFromMap(jsonString);

import 'dart:convert';

Nature natureFromMap(String str) => Nature.fromMap(json.decode(str));

String natureToMap(Nature data) => json.encode(data.toMap());

class Nature {
  String? id;
  String? name;
  String? description;
  String? imageUrl;
  DateTime? createdAt;
  DateTime? updatedAt;
  List<Constituant>? constituants;

  Nature({
    this.id,
    this.name,
    this.description,
    this.imageUrl,
    this.createdAt,
    this.updatedAt,
    this.constituants,
  });

  Nature copyWith({
    String? id,
    String? name,
    String? description,
    String? imageUrl,
    DateTime? createdAt,
    DateTime? updatedAt,
    List<Constituant>? constituants,
  }) => Nature(
    id: id ?? this.id,
    name: name ?? this.name,
    description: description ?? this.description,
    imageUrl: imageUrl ?? this.imageUrl,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    constituants: constituants ?? this.constituants,
  );

  factory Nature.fromMap(Map<String, dynamic> json) => Nature(
    id: json["id"],
    name: json["name"],
    description: json["description"],
    imageUrl: json["image_url"],
    createdAt:
        json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt:
        json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    constituants:
        json["constituants"] == null
            ? []
            : List<Constituant>.from(
              json["constituants"]!.map((x) => Constituant.fromMap(x)),
            ),
  );

  Map<String, dynamic> toMap() => {
    "id": id,
    "name": name,
    "description": description,
    "image_url": imageUrl,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "constituants":
        constituants == null
            ? []
            : List<dynamic>.from(constituants!.map((x) => x.toMap())),
  };
}

class Constituant {
  String? id;
  String? name;
  DateTime? createdAt;
  DateTime? updatedAt;

  Constituant({this.id, this.name, this.createdAt, this.updatedAt});

  Constituant copyWith({
    String? id,
    String? name,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Constituant(
    id: id ?? this.id,
    name: name ?? this.name,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );

  factory Constituant.fromMap(Map<String, dynamic> json) => Constituant(
    id: json["id"],
    name: json["name"],
    createdAt:
        json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt:
        json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toMap() => {
    "id": id,
    "name": name,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}
