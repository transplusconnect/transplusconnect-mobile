// To parse this JSON data, do
//
//     final transporter = transporterFromMap(jsonString);

import 'dart:convert';

import 'package:intl/intl.dart';

Transporter transporterFromMap(String str) =>
    Transporter.fromMap(json.decode(str));

String transporterToMap(Transporter data) => json.encode(data.toMap());

class Transporter {
  String? id;
  String? userId;
  String? accountNumber;
  bool? isAccountValidated;
  String? identityCardFrontUrl;
  String? identityCardBackUrl;
  String? facialPhotoUrl;
  String? licenceFileUrl;
  String? grayCardFileUrl;
  String? professionalRcUrl;
  String? controleTechnicalUrl;
  String? siretNumber;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? orderVolume;
  String? countryCode;
  String? city;
  String? addressLine1;
  String? addressLine2;
  DateTime? birthday;
  String? postalCode;


  Transporter({
    this.id,
    this.userId,
    this.accountNumber,
    this.isAccountValidated,
    this.identityCardFrontUrl,
    this.identityCardBackUrl,
    this.facialPhotoUrl,
    this.licenceFileUrl,
    this.grayCardFileUrl,
    this.professionalRcUrl,
    this.controleTechnicalUrl,
    this.siretNumber,
    this.createdAt,
    this.updatedAt,
    this.orderVolume,
    this.countryCode,
    this.city,
    this.addressLine1,
    this.addressLine2,
    this.birthday,
    this.postalCode
  });

  Transporter copyWith({
    String? id,
    String? userId,
    String? accountNumber,
    bool? isAccountValidated,
    String? identityCardFrontUrl,
    String? identityCardBackUrl,
    String? facialPhotoUrl,
    String? licenceFileUrl,
    String? grayCardFileUrl,
    String? professionalRcUrl,
    String? controleTechnicalUrl,
    String? siretNumber,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? orderVolume,
    String? countryCode,
    String? city,
    String? addressLine1,
    String? addressLine2,
    DateTime? birthday,
    String? postalCode
  }) => Transporter(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    accountNumber: accountNumber ?? this.accountNumber,
    isAccountValidated: isAccountValidated ?? this.isAccountValidated,
    identityCardFrontUrl: identityCardFrontUrl ?? this.identityCardFrontUrl,
    identityCardBackUrl: identityCardBackUrl ?? this.identityCardBackUrl,
    facialPhotoUrl: facialPhotoUrl ?? this.facialPhotoUrl,
    licenceFileUrl: licenceFileUrl ?? this.licenceFileUrl,
    grayCardFileUrl: grayCardFileUrl ?? this.grayCardFileUrl,
    professionalRcUrl: professionalRcUrl ?? this.professionalRcUrl,
    controleTechnicalUrl: controleTechnicalUrl ?? this.controleTechnicalUrl,
    siretNumber: siretNumber ?? this.siretNumber,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    orderVolume: orderVolume ?? this.orderVolume,
    countryCode: countryCode?? this.countryCode,
    city: city ?? this.city,
    birthday: birthday?? this.birthday,
    addressLine1: addressLine1 ?? this.addressLine1,
    addressLine2: addressLine2 ?? this.addressLine2,
    postalCode: postalCode ?? this.postalCode
  );

  factory Transporter.fromMap(Map<String, dynamic> json) => Transporter(
    id: json["id"],
    userId: json["user_id"],
    accountNumber: json["account_number"],
    isAccountValidated: json["is_account_validated"],
    identityCardFrontUrl: json["identity_card_front_url"],
    identityCardBackUrl: json["identity_card_back_url"],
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
    orderVolume: json["order_volume"],
    countryCode: json["country_code"],
    city: json["city"],
    birthday: json["birthday"],
    addressLine1: json["address_line_1"],
    addressLine2: json["address_line_2"],
    postalCode: json["postal_code"]
  );

  Map<String, dynamic> toMap() => {
    "id": id,
    "user_id": userId,
    "account_number": accountNumber,
    "is_account_validated": isAccountValidated,
    "identity_card_front_url": identityCardFrontUrl,
    "identity_card_back_url": identityCardBackUrl,
    "facial_photo_url": facialPhotoUrl,
    "licence_file_url": licenceFileUrl,
    "gray_card_file_url": grayCardFileUrl,
    "professional_rc_url": professionalRcUrl,
    "controle_technical_url": controleTechnicalUrl,
    "siret_number": siretNumber,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "order_volume": orderVolume,
    "postal_code":postalCode,
    "city": city,
    "birthday":birthday?.toIso8601String(),
    "country_code":countryCode,
    "address_line_1":addressLine1,
    "address_line_2":addressLine2,
  };

  Map<String, dynamic> toCreate() => {
    "account_number": accountNumber,
    "identity_card_front_url": identityCardFrontUrl,
    "identity_card_back_url": identityCardBackUrl,
    "facial_photo_url": facialPhotoUrl,
    "licence_file_url": licenceFileUrl,
    "gray_card_file_url": grayCardFileUrl,
    "professional_rc_url": professionalRcUrl,
    "controle_technical_url": controleTechnicalUrl,
    "siret_number": siretNumber,
    "user_id": userId,
    "birthday":birthday is DateTime
        ? DateFormat('yyyy-MM-dd').format(birthday!)
        : birthday,
    "country_code": countryCode,
    'city':city,
    "address_line_1":addressLine1,
    "address_line_2": addressLine2,
    "postal_code":postalCode
  };

  bool isValideToCreate() =>
      (identityCardFrontUrl != null &&
          identityCardBackUrl != null &&
          facialPhotoUrl != null &&
          licenceFileUrl != null &&
          grayCardFileUrl != null &&
          professionalRcUrl != null &&
          controleTechnicalUrl != null &&
          siretNumber != null &&
          accountNumber != null && orderVolume !=null && birthday !=null && city!=null && countryCode!=null && postalCode!=null && addressLine1!=null && addressLine2!=null);
}
