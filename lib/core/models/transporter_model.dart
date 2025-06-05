// To parse this JSON data, do
//
//     final transporter = transporterFromMap(jsonString);

import 'dart:convert';

Transporter transporterFromMap(String str) =>
    Transporter.fromMap(json.decode(str));

String transporterToMap(Transporter data) => json.encode(data.toMap());

class Transporter {
  String? id;
  String? userId;
  String? ribNumber;
  bool? isAccountValidated;
  String? identityCardUrl;
  String? facialPhotoUrl;
  String? licenceFileUrl;
  String? grayCardFileUrl;
  String? professionalRcUrl;
  String? controleTechnicalUrl;
  String? siretNumber;
  DateTime? createdAt;
  DateTime? updatedAt;

  Transporter({
    this.id,
    this.userId,
    this.ribNumber,
    this.isAccountValidated,
    this.identityCardUrl,
    this.facialPhotoUrl,
    this.licenceFileUrl,
    this.grayCardFileUrl,
    this.professionalRcUrl,
    this.controleTechnicalUrl,
    this.siretNumber,
    this.createdAt,
    this.updatedAt,
  });

  Transporter copyWith({
    String? id,
    String? userId,
    String? ribNumber,
    bool? isAccountValidated,
    String? identityCardUrl,
    String? facialPhotoUrl,
    String? licenceFileUrl,
    String? grayCardFileUrl,
    String? professionalRcUrl,
    String? controleTechnicalUrl,
    String? siretNumber,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Transporter(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    ribNumber: ribNumber ?? this.ribNumber,
    isAccountValidated: isAccountValidated ?? this.isAccountValidated,
    identityCardUrl: identityCardUrl ?? this.identityCardUrl,
    facialPhotoUrl: facialPhotoUrl ?? this.facialPhotoUrl,
    licenceFileUrl: licenceFileUrl ?? this.licenceFileUrl,
    grayCardFileUrl: grayCardFileUrl ?? this.grayCardFileUrl,
    professionalRcUrl: professionalRcUrl ?? this.professionalRcUrl,
    controleTechnicalUrl: controleTechnicalUrl ?? this.controleTechnicalUrl,
    siretNumber: siretNumber ?? this.siretNumber,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );

  factory Transporter.fromMap(Map<String, dynamic> json) => Transporter(
    id: json["id"],
    userId: json["user_id"],
    ribNumber: json["rib_number"],
    isAccountValidated: json["is_account_validated"],
    identityCardUrl: json["identity_card_url"],
    facialPhotoUrl: json["facial_photo_url"],
    licenceFileUrl: json["licence_file_url"],
    grayCardFileUrl: json["gray_card_file_url"],
    professionalRcUrl: json["professional_rc_url"],
    controleTechnicalUrl: json["controle_technical_url"],
    siretNumber: json["siret_number"],
    createdAt:
        json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt:
        json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toMap() => {
    "id": id,
    "user_id": userId,
    "rib_number": ribNumber,
    "is_account_validated": isAccountValidated,
    "identity_card_url": identityCardUrl,
    "facial_photo_url": facialPhotoUrl,
    "licence_file_url": licenceFileUrl,
    "gray_card_file_url": grayCardFileUrl,
    "professional_rc_url": professionalRcUrl,
    "controle_technical_url": controleTechnicalUrl,
    "siret_number": siretNumber,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };

  Map<String, dynamic> toCreate() => {
    "rib_number": ribNumber,
    "identity_card_url": identityCardUrl,
    "facial_photo_url": facialPhotoUrl,
    "licence_file_url": licenceFileUrl,
    "gray_card_file_url": grayCardFileUrl,
    "professional_rc_url": professionalRcUrl,
    "controle_technical_url": controleTechnicalUrl,
    "siret_number": siretNumber,
  };

  bool isValideToCreate() =>
      (identityCardUrl != null &&
          facialPhotoUrl != null &&
          licenceFileUrl != null &&
          grayCardFileUrl != null &&
          professionalRcUrl != null &&
          controleTechnicalUrl != null &&
          siretNumber != null &&
          ribNumber != null);
}
