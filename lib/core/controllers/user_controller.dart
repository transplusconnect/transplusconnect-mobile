import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:transplusconnect/core/apiService/parser_result.dart';
import 'package:transplusconnect/core/config/providers.dart';
import 'package:transplusconnect/core/utils/app_constants.dart';
import 'package:transplusconnect/core/utils/app_func.dart';
import 'package:transplusconnect/core/utils/storage_manager.dart';
import 'package:transplusconnect/screens/role-choosing/choose_role.dart';

class UserController {

  Ref ref;

  UserController(this.ref);

  Future<FetchData> login (String email , String password ) async{
    Map<String, dynamic> data = {
      "email": email,
      "password":password
    };

    FetchData result = FetchData(data: null, error: "");
    result = await ref.read(userRepository).login(data);

    return result;
  }

  Future<FetchData> resend2FA (String email) async{
    Map<String, dynamic> data = {
      "email":email
    };

    FetchData result = FetchData(data: null, error: "");
    result = await ref.read(userRepository).resend2FACode(data);

    return result;
  }

  Future<FetchData> validate2FA (String email, String code) async{
    Map<String, dynamic> data = {
      "email":email,
      "code":code
    };

    FetchData result = FetchData(data: null, error: "");
    result = await ref.read(userRepository).validate2FA(data);

    return result;
  }

  Future<FetchData> forgotPassword (String email) async{
    Map<String, dynamic> data = {
      "email":email
    };

    FetchData result = FetchData(data: null, error: "");
    result = await ref.read(userRepository).forgotPassword(data);

    return result;
  }

  Future<FetchData> resetPassword (String email, int code, String password, String confirmPassword) async{
    Map<String, dynamic> data = {
      "email":email,
      "code": code,
      "password" : password,
      "password_confirmation" : confirmPassword,
    };

    FetchData result = FetchData(data: null, error: "");
    result = await ref.read(userRepository).resetPassword(data);

    return result;
  }

  Future<FetchData> changeUserInfos(Map<String, dynamic> data, String userId) async{
    FetchData result = FetchData(data: null, error: "");
    result = await ref.read(userRepository).changeUserInfos(data, userId);

    return result;
  }

  Future<FetchData> register (String firstName, String lastName, String email, String password, String phone /*MultipartFile avatar*/) async{
    /*FormData data = FormData();
    data.fields.addAll({
      MapEntry("first_name", firstName),
      MapEntry("last_name",lastName),
      MapEntry("email",email),
      MapEntry("password",password),
      MapEntry("phone_number",phone),
    });
    data.files.add(MapEntry("avatar", avatar));*/
    Map<String, dynamic> data = {
      "first_name":firstName,
      "last_name": lastName,
      "email":email,
      "password" : password,
      "phone_number":phone,
      if(isDriver) 'role': 'Driver',
      "avatar" : null,
      "fcm_token":StorageManager.retrieveStringValue(AppConstants.FCMTOKEN)
    };

    logd(data);

    FetchData result = FetchData(data: null, error: "");
   result = await ref.read(userRepository).register(data);

    return result;
  }

  Future<FetchData> resendVerificationCode (String email) async{
    Map<String, dynamic> data = {
      "email":email,
    };

    FetchData result = FetchData(data: null, error: "");
    result = await ref.read(userRepository).resendVerificationCode(data);

    return result;
  }

  Future<FetchData> verifyEmail (String email, String code) async{
    Map<String, dynamic> data = {
      "email":email,
      "code": code,
    };

    FetchData result = FetchData(data: null, error: "");
    result = await ref.read(userRepository).verifyEmail(data);

    return result;
  }

  Future<FetchData> getUserInfo () async{
    FetchData result = FetchData(data: null, error: "");
    result = await ref.read(userRepository).getUserInfo();

    return result;
  }

  Future <FetchData> signInWithGoogle () async {
    FetchData result = FetchData(data: null, error : "");
    result = await ref.read(userRepository).signInWithGoogle();

    return result;
  }

  Future<FetchData> socialLogin (String idToken) async{
    Map<String, dynamic> data = {
      "idToken" : idToken,
      "role": isDriver ? "Driver" : "Client",
      "fcmToken": StorageManager.retrieveStringValue(AppConstants.FCMTOKEN),
    };

    FetchData result = FetchData(data: null, error: "");
    result = await ref.read(userRepository).socialLogin(data);

    return result;
  }

  Future<FetchData> socialRegister (String idToken) async{
    Map<String, dynamic> data = {
      "idToken" : idToken,
      "role": isDriver ? "Driver" : "Client",
      "fcmToken": StorageManager.retrieveStringValue(AppConstants.FCMTOKEN),
    };

    FetchData result = FetchData(data: null, error: "");
    result = await ref.read(userRepository).socialRegister(data);

    return result;
  }

  Future<FetchData> changePassword(String oldPassword, String newPassword) async{
    Map<String, dynamic> data = {
      "old_password":oldPassword,
      "new_password":newPassword,
    };
    FetchData result = FetchData(data: null,error:"");
    result = await ref.read(userRepository).changePassword(data);
    return result;
  }

  Future<FetchData> deleteAccount() async{
    FetchData result = FetchData(data: null,error:"");
    result = await ref.read(userRepository).deleteAccount();
    return result;
  }

}