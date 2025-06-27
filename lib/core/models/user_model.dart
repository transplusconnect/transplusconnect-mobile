// To parse this JSON data, do
//
//     final userModel = userModelFromJson(jsonString);

// To parse this JSON data, do
//
//     final userModel = userModelFromJson(jsonString);

import 'dart:convert';

UserModel userModelFromJson(String str) => UserModel.fromJson(json.decode(str));

String userModelToJson(UserModel data) => json.encode(data.toJson());

class UserModel {
  String id;
  String lastName;
  String firstName;
  String email;
  dynamic avatar;
  dynamic fcmToken;
  String role;
  String phoneNumber;
  bool verified;
  int isDocumentsSent;
  dynamic emailVerifiedAt;
  dynamic verificationCode;
  DateTime codeSentAt;
  String registrationCanal;
  dynamic lastSeenAt;
  dynamic firebaseToken;
  dynamic providerData;
  dynamic provider;
  dynamic refreshToken;
  DateTime createdAt;
  DateTime updatedAt;
  dynamic deletedAt;
  dynamic stripeId;
  dynamic pmType;
  dynamic pmLastFour;
  dynamic trialEndsAt;

  UserModel({
    required this.id,
    required this.lastName,
    required this.firstName,
    required this.email,
    required this.avatar,
    required this.fcmToken,
    required this.role,
    required this.phoneNumber,
    required this.verified,
    required this.isDocumentsSent,
    required this.emailVerifiedAt,
    required this.verificationCode,
    required this.codeSentAt,
    required this.registrationCanal,
    required this.lastSeenAt,
    required this.firebaseToken,
    required this.providerData,
    required this.provider,
    required this.refreshToken,
    required this.createdAt,
    required this.updatedAt,
    required this.deletedAt,
    required this.stripeId,
    required this.pmType,
    required this.pmLastFour,
    required this.trialEndsAt,
  });

  UserModel copyWith({
    String? id,
    String? lastName,
    String? firstName,
    String? email,
    dynamic avatar,
    dynamic fcmToken,
    String? role,
    String? phoneNumber,
    bool? verified,
    int? isDocumentsSent,
    dynamic emailVerifiedAt,
    dynamic verificationCode,
    DateTime? codeSentAt,
    String? registrationCanal,
    dynamic lastSeenAt,
    dynamic firebaseToken,
    dynamic providerData,
    dynamic provider,
    dynamic refreshToken,
    DateTime? createdAt,
    DateTime? updatedAt,
    dynamic deletedAt,
    dynamic stripeId,
    dynamic pmType,
    dynamic pmLastFour,
    dynamic trialEndsAt,
  }) =>
      UserModel(
        id: id ?? this.id,
        lastName: lastName ?? this.lastName,
        firstName: firstName ?? this.firstName,
        email: email ?? this.email,
        avatar: avatar ?? this.avatar,
        fcmToken: fcmToken ?? this.fcmToken,
        role: role ?? this.role,
        phoneNumber: phoneNumber ?? this.phoneNumber,
        verified: verified ?? this.verified,
        isDocumentsSent: isDocumentsSent ?? this.isDocumentsSent,
        emailVerifiedAt: emailVerifiedAt ?? this.emailVerifiedAt,
        verificationCode: verificationCode ?? this.verificationCode,
        codeSentAt: codeSentAt ?? this.codeSentAt,
        registrationCanal: registrationCanal ?? this.registrationCanal,
        lastSeenAt: lastSeenAt ?? this.lastSeenAt,
        firebaseToken: firebaseToken ?? this.firebaseToken,
        providerData: providerData ?? this.providerData,
        provider: provider ?? this.provider,
        refreshToken: refreshToken ?? this.refreshToken,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        deletedAt: deletedAt ?? this.deletedAt,
        stripeId: stripeId ?? this.stripeId,
        pmType: pmType ?? this.pmType,
        pmLastFour: pmLastFour ?? this.pmLastFour,
        trialEndsAt: trialEndsAt ?? this.trialEndsAt,
      );

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    id: json["id"],
    lastName: json["last_name"],
    firstName: json["first_name"],
    email: json["email"],
    avatar: json["avatar"],
    fcmToken: json["fcm_token"],
    role: json["role"],
    phoneNumber: json["phone_number"],
    verified: verifiedFunction(json["verified"]),
    isDocumentsSent: json["is_documents_sent"],
    emailVerifiedAt: json["email_verified_at"],
    verificationCode: json["verification_code"],
    codeSentAt: DateTime.parse(json["code_sent_at"]),
    registrationCanal: json["registration_canal"],
    lastSeenAt: json["last_seen_at"],
    firebaseToken: json["firebase_token"],
    providerData: json["provider_data"],
    provider: json["provider"],
    refreshToken: json["refresh_token"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
    deletedAt: json["deleted_at"],
    stripeId: json["stripe_id"],
    pmType: json["pm_type"],
    pmLastFour: json["pm_last_four"],
    trialEndsAt: json["trial_ends_at"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "last_name": lastName,
    "first_name": firstName,
    "email": email,
    "avatar": avatar,
    "fcm_token": fcmToken,
    "role": role,
    "phone_number": phoneNumber,
    "verified": verified,
    "is_documents_sent": isDocumentsSent,
    "email_verified_at": emailVerifiedAt,
    "verification_code": verificationCode,
    "code_sent_at": codeSentAt.toIso8601String(),
    "registration_canal": registrationCanal,
    "last_seen_at": lastSeenAt,
    "firebase_token": firebaseToken,
    "provider_data": providerData,
    "provider": provider,
    "refresh_token": refreshToken,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
    "deleted_at": deletedAt,
    "stripe_id": stripeId,
    "pm_type": pmType,
    "pm_last_four": pmLastFour,
    "trial_ends_at": trialEndsAt,
  };
}



/*import 'dart:convert';

UserModel userModelFromJson(String str) => UserModel.fromJson(json.decode(str));

String userModelToJson(UserModel data) => json.encode(data.toJson());

class UserModel {
  String id;
  String lastName;
  String firstName;
  String email;
  String? avatar;
  dynamic fcmToken;
  String role;
  String phoneNumber;
  bool verified;
  dynamic emailVerifiedAt;
  dynamic verificationCode;
  DateTime codeSentAt;
  String registrationCanal;
  dynamic lastSeenAt;
  dynamic firebaseToken;
  dynamic providerData;
  dynamic provider;
  dynamic refreshToken;
  DateTime createdAt;
  DateTime updatedAt;

  UserModel({
    required this.id,
    required this.lastName,
    required this.firstName,
    required this.email,
    required this.avatar,
    required this.fcmToken,
    required this.role,
    required this.phoneNumber,
    required this.verified,
    required this.emailVerifiedAt,
    required this.verificationCode,
    required this.codeSentAt,
    required this.registrationCanal,
    required this.lastSeenAt,
    required this.firebaseToken,
    required this.providerData,
    required this.provider,
    required this.refreshToken,
    required this.createdAt,
    required this.updatedAt,
  });

  UserModel copyWith({
    String? id,
    String? lastName,
    String? firstName,
    String? email,
    String? avatar,
    dynamic fcmToken,
    String? role,
    String? phoneNumber,
    bool? verified,
    dynamic emailVerifiedAt,
    dynamic verificationCode,
    DateTime? codeSentAt,
    String? registrationCanal,
    dynamic lastSeenAt,
    dynamic firebaseToken,
    dynamic providerData,
    dynamic provider,
    dynamic refreshToken,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => UserModel(
    id: id ?? this.id,
    lastName: lastName ?? this.lastName,
    firstName: firstName ?? this.firstName,
    email: email ?? this.email,
    avatar: avatar ?? this.avatar,
    fcmToken: fcmToken ?? this.fcmToken,
    role: role ?? this.role,
    phoneNumber: phoneNumber ?? this.phoneNumber,
    verified: verified ?? this.verified,
    emailVerifiedAt: emailVerifiedAt ?? this.emailVerifiedAt,
    verificationCode: verificationCode ?? this.verificationCode,
    codeSentAt: codeSentAt ?? this.codeSentAt,
    registrationCanal: registrationCanal ?? this.registrationCanal,
    lastSeenAt: lastSeenAt ?? this.lastSeenAt,
    firebaseToken: firebaseToken ?? this.firebaseToken,
    providerData: providerData ?? this.providerData,
    provider: provider ?? this.provider,
    refreshToken: refreshToken ?? this.refreshToken,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    id: json["id"],
    lastName: json["last_name"],
    firstName: json["first_name"],
    email: json["email"],
    avatar: json["avatar"],
    fcmToken: json["fcm_token"],
    role: json["role"],
    phoneNumber: json["phone_number"],
    verified: verifiedFunction(json["verified"]),
    emailVerifiedAt: json["email_verified_at"],
    verificationCode: json["verification_code"],
    codeSentAt: DateTime.parse(json["code_sent_at"]),
    registrationCanal: json["registration_canal"],
    lastSeenAt: json["last_seen_at"],
    firebaseToken: json["firebase_token"],
    providerData: json["provider_data"],
    provider: json["provider"],
    refreshToken: json["refresh_token"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "last_name": lastName,
    "first_name": firstName,
    "email": email,
    "avatar": avatar,
    "fcm_token": fcmToken,
    "role": role,
    "phone_number": phoneNumber,
    "verified": verified,
    "email_verified_at": emailVerifiedAt,
    "verification_code": verificationCode,
    "code_sent_at": codeSentAt.toIso8601String(),
    "registration_canal": registrationCanal,
    "last_seen_at": lastSeenAt,
    "firebase_token": firebaseToken,
    "provider_data": providerData,
    "provider": provider,
    "refresh_token": refreshToken,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
  };
}*/



bool verifiedFunction(dynamic entry){
  
  if(entry == true || entry == false){
    return entry;
  }else if(entry == 1){
    return true;
  }else{
    return false;
  }
}