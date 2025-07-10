// To parse this JSON data, do
//
//     final userTransporterModel = userTransporterModelFromJson(jsonString);

import 'dart:convert';

UserTransporterModel userTransporterModelFromJson(String str) => UserTransporterModel.fromJson(json.decode(str));

String userTransporterModelToJson(UserTransporterModel data) => json.encode(data.toJson());

class UserTransporterModel {
  String id;
  User user;
  dynamic ribNumber;
  String identityCardFrontUrl;
  String identityCardBackUrl;
  String facialPhotoUrl;
  String licenceFileUrl;
  String grayCardFileUrl;
  String professionalRcUrl;
  String controleTechnicalUrl;
  String siretNumber;
  dynamic isAccountValidated;
  String accountNumber;
  DateTime createdAt;
  DateTime updatedAt;

  UserTransporterModel({
    required this.id,
    required this.user,
    required this.ribNumber,
    required this.identityCardFrontUrl,
    required this.identityCardBackUrl,
    required this.facialPhotoUrl,
    required this.licenceFileUrl,
    required this.grayCardFileUrl,
    required this.professionalRcUrl,
    required this.controleTechnicalUrl,
    required this.siretNumber,
    required this.isAccountValidated,
    required this.accountNumber,
    required this.createdAt,
    required this.updatedAt,
  });

  UserTransporterModel copyWith({
    String? id,
    User? user,
    dynamic ribNumber,
    String? identityCardFrontUrl,
    String? identityCardBackUrl,
    String? facialPhotoUrl,
    String? licenceFileUrl,
    String? grayCardFileUrl,
    String? professionalRcUrl,
    String? controleTechnicalUrl,
    String? siretNumber,
    dynamic isAccountValidated,
    String? accountNumber,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) =>
      UserTransporterModel(
        id: id ?? this.id,
        user: user ?? this.user,
        ribNumber: ribNumber ?? this.ribNumber,
        identityCardFrontUrl: identityCardFrontUrl ?? this.identityCardFrontUrl,
        identityCardBackUrl: identityCardBackUrl ?? this.identityCardBackUrl,
        facialPhotoUrl: facialPhotoUrl ?? this.facialPhotoUrl,
        licenceFileUrl: licenceFileUrl ?? this.licenceFileUrl,
        grayCardFileUrl: grayCardFileUrl ?? this.grayCardFileUrl,
        professionalRcUrl: professionalRcUrl ?? this.professionalRcUrl,
        controleTechnicalUrl: controleTechnicalUrl ?? this.controleTechnicalUrl,
        siretNumber: siretNumber ?? this.siretNumber,
        isAccountValidated: isAccountValidated ?? this.isAccountValidated,
        accountNumber: accountNumber ?? this.accountNumber,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );

  factory UserTransporterModel.fromJson(Map<String, dynamic> json) => UserTransporterModel(
    id: json["id"],
    user: User.fromJson(json["user"]),
    ribNumber: json["rib_number"],
    identityCardFrontUrl: json["identity_card_front_url"],
    identityCardBackUrl: json["identity_card_back_url"],
    facialPhotoUrl: json["facial_photo_url"],
    licenceFileUrl: json["licence_file_url"],
    grayCardFileUrl: json["gray_card_file_url"],
    professionalRcUrl: json["professional_rc_url"],
    controleTechnicalUrl: json["controle_technical_url"],
    siretNumber: json["siret_number"],
    isAccountValidated: json["is_account_validated"],
    accountNumber: json["account_number"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user": user.toJson(),
    "rib_number": ribNumber,
    "identity_card_front_url": identityCardFrontUrl,
    "identity_card_back_url" : identityCardBackUrl,
    "facial_photo_url": facialPhotoUrl,
    "licence_file_url": licenceFileUrl,
    "gray_card_file_url": grayCardFileUrl,
    "professional_rc_url": professionalRcUrl,
    "controle_technical_url": controleTechnicalUrl,
    "siret_number": siretNumber,
    "is_account_validated": isAccountValidated,
    "account_number": accountNumber,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
  };
}

class User {
  String id;
  String lastName;
  String firstName;
  String email;
  String role;
  String phoneNumber;
  int verified;

  User({
    required this.id,
    required this.lastName,
    required this.firstName,
    required this.email,
    required this.role,
    required this.phoneNumber,
    required this.verified,
  });

  User copyWith({
    String? id,
    String? lastName,
    String? firstName,
    String? email,
    String? role,
    String? phoneNumber,
    int? verified,
  }) =>
      User(
        id: id ?? this.id,
        lastName: lastName ?? this.lastName,
        firstName: firstName ?? this.firstName,
        email: email ?? this.email,
        role: role ?? this.role,
        phoneNumber: phoneNumber ?? this.phoneNumber,
        verified: verified ?? this.verified,
      );

  factory User.fromJson(Map<String, dynamic> json) => User(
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
