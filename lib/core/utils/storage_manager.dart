import 'dart:convert';

import 'package:get_storage/get_storage.dart';

import 'app_constants.dart';

class StorageManager {
  static Future<void> saveStringValue(
      String parameterName, String value) async {
    await GetStorage().write(parameterName, value);
  }

  static saveIntValue(String parameterName, int value) async {
    await GetStorage().write(parameterName, value);
  }

  static saveDoubleValue(String parameterName, double value) async {
    GetStorage().write(parameterName, value);
  }

  static saveBoolValue(String parameterName, bool value) async {
    GetStorage().write(parameterName, value);
  }

  static saveStringListValue(String parameterName, List<String> value) {
    GetStorage().write(parameterName, value);
  }

  static String? retrieveStringValue(String parameterName) {
    String? value = GetStorage().read<String>(parameterName);
    return value ;
  }

  static saveDynamicValue(String parameterName, dynamic value) {
    GetStorage().write(parameterName, jsonEncode(value));
  }

  static retrieveDynamicValue(String parameterName) {
    String? value = GetStorage().read(parameterName);
    return jsonDecode(value ?? "");
  }

  static int? retrieveIntValue(String parameterName) {
    int? value = GetStorage().read<int>(parameterName);
    return value;
  }

  static retrieveDoubleValue(String parameterName) {
    double? value = GetStorage().read(parameterName);
    return value;
  }

  static retrieveBooleanValue(String parameterName) {
    bool? value = GetStorage().read(parameterName);
    return value;
  }

  static retrieveStringListValue(String parameterName) {
    List<String>? foodList = GetStorage().read(parameterName);
    return foodList;
  }

  static retrieveDateTimeValue(String parameterName) {
    DateTime? value = GetStorage().read(parameterName);
    return value;
  }

  static deleteValue(String parameterName) async {
    GetStorage().remove(parameterName);
  }

  static clear() async {
    GetStorage().erase();
  }

  static Future<bool> checkKey(String parameterName) async {
    bool hasKey = GetStorage().hasData(parameterName);
    return hasKey;
  }

  static logout() {
    deleteValue(AppConstants.ACCESSTOKEN);
    deleteValue(AppConstants.REFRESHTOKEN);
  }
}
