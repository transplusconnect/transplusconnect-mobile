import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:transplusconnect/core/apiService/api_route.dart';
import 'package:transplusconnect/core/apiService/parser_result.dart';
import 'package:transplusconnect/core/config/providers.dart';
import 'package:transplusconnect/core/utils/app_func.dart';
import 'package:transplusconnect/core/utils/storage_manager.dart';

class UserRepository {
  Ref ref;

  UserRepository(this.ref);

  Future<FetchData> login (Map<String,dynamic> data) async {
    FetchData f = FetchData(data: null, error: null);

    try{
      final url = ApiRoute.baseAPIUrl + ApiRoute.login;
      
      Response response =  await ref.read(dio).post(
        url,
        data: data,
        options: Options(
          headers: {
            "accept":"application/json",
            "content-type":"application/json",
          },
          followRedirects: false,
          validateStatus: (status)  {return status! <500;}
        ),
      );

      if(response.statusCode == 200 || response.statusCode==201){
        f.data = response.data;
      }else{
        Map<String,dynamic> res = jsonDecode(response.toString());
        f.error = res["message"];
      }
    } on DioException catch (e){
      logd(e.message);
      f.error = "Une erreur s'est produite";
    }

    return f;
  }


  Future<FetchData> resend2FACode (Map<String,dynamic> data) async {
    FetchData f = FetchData(data: null, error: null);

    try{
      final url = ApiRoute.baseAPIUrl + ApiRoute.resend2FACode;

      Response response =  await ref.read(dio).post(
        url,
        data: data,
        options: Options(
            headers: {
              "accept":"application/json",
              "content-type":"application/json",
            },
            followRedirects: false,
            validateStatus: (status)  {return status! <500;}
        ),
      );

      if(response.statusCode == 200 || response.statusCode==201){
        f.data = response.data;
      }else{
        Map<String,dynamic> res = jsonDecode(response.toString());
        f.error = res["message"];
      }
    } on DioException catch (e){
      logd(e.message);
      f.error = "Une erreur s'est produite";
    }

    return f;
  }

  Future<FetchData> validate2FA (Map<String,dynamic> data) async {
    FetchData f = FetchData(data: null, error: null);

    try{
      final url = ApiRoute.baseAPIUrl + ApiRoute.validate2FA;

      Response response =  await ref.read(dio).post(
        url,
        data: data,
        options: Options(
            headers: {
              "accept":"application/json",
              "content-type":"application/json",
            },
            followRedirects: false,
            validateStatus: (status)  {return status! <500;}
        ),
      );

      if(response.statusCode == 200 || response.statusCode==201){
        f.data = response.data;
      }else{
        Map<String,dynamic> res = jsonDecode(response.toString());
        f.error = res["message"];
      }
    } on DioException catch (e){
      logd(e.message);
      f.error = "Une erreur s'est produite";
    }

    return f;
  }


  Future<FetchData> forgotPassword (Map<String,dynamic> data) async {
    FetchData f = FetchData(data: null, error: null);

    try{
      final url = ApiRoute.baseAPIUrl + ApiRoute.forgotPassword;

      Response response =  await ref.read(dio).post(
        url,
        data: data,
        options: Options(
            headers: {
              "accept":"application/json",
              "content-type":"application/json",
            },
            followRedirects: false,
            validateStatus: (status)  {return status! <500;}
        ),
      );

      if(response.statusCode == 200 || response.statusCode==201){
        f.data = response.data;
      }else{
        Map<String,dynamic> res = jsonDecode(response.toString());
        f.error = res["message"];
      }
    } on DioException catch (e){
      logd(e.message);
      f.error = "Une erreur s'est produite";
    }

    return f;
  }

  Future<FetchData> resetPassword (Map<String,dynamic> data) async {
    FetchData f = FetchData(data: null, error: null);

    try{
      final url = ApiRoute.baseAPIUrl + ApiRoute.resetPassword;

      Response response =  await ref.read(dio).post(
        url,
        data: data,
        options: Options(
            headers: {
              "accept":"application/json",
              "content-type":"application/json",
            },
            followRedirects: false,
            validateStatus: (status)  {return status! <500;}
        ),
      );

      if(response.statusCode == 200 || response.statusCode==201){
        f.data = response.data;
      }else{
        Map<String,dynamic> res = jsonDecode(response.toString());
        f.error = res["message"];
      }
    } on DioException catch (e){
      logd(e.message);
      f.error = "Une erreur s'est produite";
    }

    return f;
  }

  Future<FetchData> register (Map<String, dynamic> data) async {
    FetchData f = FetchData(data: null, error: null);

    try{
      final url = ApiRoute.baseAPIUrl + ApiRoute.register;

      Response response =  await ref.read(dio).post(
        url,
        data: data,
        options: Options(
            headers: {
              "accept":"application/json",
              "content-type":"application/json",
            },
            followRedirects: false,
            validateStatus: (status)  {return status! <500;}
        ),
      );

      logd(response.data);

      if(response.statusCode == 200 || response.statusCode==201){
        f.data = response.data;
      }else{
        Map<String,dynamic> res = jsonDecode(response.toString());
        f.error = res["message"];
      }
    } on DioException catch (e){
      logd(e.message);
      f.error = "Une erreur s'est produite";
    }

    return f;
  }

  Future<FetchData> resendVerificationCode (Map<String,dynamic> data) async {
    FetchData f = FetchData(data: null, error: null);

    try{
      final url = ApiRoute.baseAPIUrl + ApiRoute.resendVerificationCode;

      Response response =  await ref.read(dio).post(
        url,
        data: data,
        options: Options(
            headers: {
              "accept":"application/json",
              "content-type":"application/json",
            },
            followRedirects: false,
            validateStatus: (status)  {return status! <500;}
        ),
      );

      if(response.statusCode == 200 || response.statusCode==201){
        f.data = response.data;
      }else{
        Map<String,dynamic> res = jsonDecode(response.toString());
        f.error = res["message"];
      }
    } on DioException catch (e){
      logd(e.message);
      f.error = "Une erreur s'est produite";
    }

    return f;
  }

  Future<FetchData> verifyEmail (Map<String,dynamic> data) async {
    FetchData f = FetchData(data: null, error: null);

    try{
      final url = ApiRoute.baseAPIUrl + ApiRoute.verifyEmail;

      Response response =  await ref.read(dio).post(
        url,
        data: data,
        options: Options(
            headers: {
              "accept":"application/json",
              "content-type":"application/json",
            },
            followRedirects: false,
            validateStatus: (status)  {return status! <500;}
        ),
      );

      if(response.statusCode == 200 || response.statusCode==201){
        f.data = response.data;
      }else{
        Map<String,dynamic> res = jsonDecode(response.toString());
        f.error = res["message"];
      }
    } on DioException catch (e){
      logd(e.message);
      f.error = "Une erreur s'est produite";
    }

    return f;
  }

  Future<FetchData> getUserInfo () async {
    FetchData f = FetchData(data: null, error: null);
    String token = StorageManager.retrieveStringValue("ACCESSTOKEN");
    try{
      final url = ApiRoute.baseAPIUrl + ApiRoute.connectedUser;

      Response response =  await ref.read(dio).get(
        url,
        options: Options(
            headers: {
              "accept":"application/json",
              "content-type":"application/json",
              'Authorization': 'Bearer $token'
            },
            followRedirects: false,
            validateStatus: (status)  {return status! <500;}
        ),
      );

      if(response.statusCode == 200 || response.statusCode==201){
        f.data = response.data;
      }else{
        Map<String,dynamic> res = jsonDecode(response.toString());
        f.error = res["message"];
      }
    } on DioException catch (e){
      logd(e.message);
      f.error = "Une erreur s'est produite";
    }

    return f;
  }

  Future<FetchData> socialLogin (Map<String,dynamic> data) async {
    FetchData f = FetchData(data: null, error: null);
    try{
      final url = ApiRoute.baseAPIUrl + ApiRoute.socialLogin;

      Response response =  await ref.read(dio).post(
        url,
        options: Options(
            headers: {
              "accept":"application/json",
              "content-type":"application/json",
            },
            followRedirects: false,
            validateStatus: (status)  {return status! <500;}
        ),
      );

      if(response.statusCode == 200 || response.statusCode==201){
        f.data = response.data;
      }else{
        Map<String,dynamic> res = jsonDecode(response.toString());
        f.error = res["message"];
      }
    } on DioException catch (e){
      logd(e.message);
      f.error = "Une erreur s'est produite";
    }

    return f;
  }

  Future<FetchData> socialRegister (Map<String,dynamic> data) async {
    FetchData f = FetchData(data: null, error: null);
    try{
      final url = ApiRoute.baseAPIUrl + ApiRoute.socialRegister;

      Response response =  await ref.read(dio).get(
        url,
        options: Options(
            headers: {
              "accept":"application/json",
              "content-type":"application/json",
            },
            followRedirects: false,
            validateStatus: (status)  {return status! <500;}
        ),
      );

      if(response.statusCode == 200 || response.statusCode==201){
        f.data = response.data;
      }else{
        Map<String,dynamic> res = jsonDecode(response.toString());
        f.error = res["message"];
      }
    } on DioException catch (e){
      logd(e.message);
      f.error = "Une erreur s'est produite";
    }

    return f;
  }

  Future<FetchData> logout (Map<String,dynamic> data) async {
    FetchData f = FetchData(data: null, error: null);

    try{
      final url = ApiRoute.baseAPIUrl + ApiRoute.logout;

      Response response =  await ref.read(dio).post(
        url,
        data: data,
        options: Options(
            headers: {
              "accept":"application/json",
              "content-type":"application/json",
            },
            followRedirects: false,
            validateStatus: (status)  {return status! <500;}
        ),
      );

      if(response.statusCode == 200 || response.statusCode==201){
        f.data = response.data;
      }else{
        Map<String,dynamic> res = jsonDecode(response.toString());
        f.error = res["message"];
      }
    } on DioException catch (e){
      logd(e.message);
      f.error = "Une erreur s'est produite";
    }

    return f;
  }
}

