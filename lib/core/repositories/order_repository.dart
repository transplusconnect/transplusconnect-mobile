import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:transplusconnect/core/apiService/api_route.dart';
import 'package:transplusconnect/core/apiService/parser_result.dart';
import 'package:transplusconnect/core/config/providers.dart';
import 'package:transplusconnect/core/utils/app_constants.dart';
import 'package:transplusconnect/core/utils/app_func.dart';
import 'package:transplusconnect/core/utils/storage_manager.dart';
import 'package:google_sign_in/google_sign_in.dart';

class OrderRepository {
  Ref ref;

  OrderRepository(this.ref);

  Future<FetchData> addOrder (Map<String,dynamic> data) async {
    FetchData f = FetchData(data: null, error: null);

    try{
      final url = ApiRoute.baseAPIUrl + ApiRoute.createOrder;
      String? token = StorageManager.retrieveStringValue(AppConstants.ACCESSTOKEN);

      Response response =  await ref.read(dio).post(
        url,
        data: data,
        options: Options(
            headers: {
              "accept":"application/json",
              "content-type":"application/json",
              "Authorization": "Bearer $token"
            },
            followRedirects: false,
            validateStatus: (status)  {return status! <500;}
        ),
      );

      logd("le data ${response.data}");

      if(response.statusCode == 200 || response.statusCode==201){
        f.data = response.data;
      }else{
        Map<String,dynamic> res = jsonDecode(response.toString());
        f.error = res["error"];
      }
    } on DioException catch (e){
      logd(e.message);
      f.error = "Une erreur s'est produite";
    }

    return f;
  }


  Future<FetchData> getOrders () async {
    FetchData f = FetchData(data: null, error: null);

    try{
      final url = ApiRoute.baseAPIUrl + ApiRoute.getOrders;
      String? token = StorageManager.retrieveStringValue(AppConstants.ACCESSTOKEN);

      Response response =  await ref.read(dio).get(
        url,
        options: Options(
            headers: {
              "accept":"application/json",
              "content-type":"application/json",
              "Authorization": "Bearer $token"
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

  Future<FetchData> getOrderById (String orderId) async {
    FetchData f = FetchData(data: null, error: null);

    try{
      final url = ApiRoute.baseAPIUrl + ApiRoute.getOrderById(orderId);
      String? token = StorageManager.retrieveStringValue(AppConstants.ACCESSTOKEN);

      Response response =  await ref.read(dio).get(
        url,
        options: Options(
            headers: {
              "accept":"application/json",
              "content-type":"application/json",
              "Authorization": "Bearer $token"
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


  Future<FetchData> updateOrder (String id, Map<String,dynamic> data) async {
    FetchData f = FetchData(data: null, error: null);
    String? token = StorageManager.retrieveStringValue(AppConstants.ACCESSTOKEN);
    try{
      final url = ApiRoute.baseAPIUrl + ApiRoute.forgotPassword;

      Response response =  await ref.read(dio).post(
        url,
        data: data,
        options: Options(
            headers: {
              "accept":"application/json",
              "content-type":"application/json",
              "Authorization": "Bearer $token",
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

  Future<FetchData> getOrderLocation (String id) async {
    FetchData f = FetchData(data: null, error: null);
    String? token = StorageManager.retrieveStringValue(AppConstants.ACCESSTOKEN);
    try{
      final url = ApiRoute.baseAPIUrl + ApiRoute.getOrderLocations(id);

      Response response =  await ref.read(dio).get(
        url,
        options: Options(
            headers: {
              "accept":"application/json",
              "content-type":"application/json",
              "Authorization": "Bearer $token",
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

  Future<FetchData> acceptOrder (String id) async {
    FetchData f = FetchData(data: null, error: null);
    String? token = StorageManager.retrieveStringValue(AppConstants.ACCESSTOKEN);
    try{
      final url = ApiRoute.baseAPIUrl + ApiRoute.acceptOrder(id);

      Response response =  await ref.read(dio).put(
        url,
        options: Options(
            headers: {
              "accept":"application/json",
              "content-type":"application/json",
              "Authorization": "Bearer $token",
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

  Future<FetchData> setOnRoad (String id, int travelDuration) async {
    FetchData f = FetchData(data: null, error: null);
    String? token = StorageManager.retrieveStringValue(AppConstants.ACCESSTOKEN);
    try{
      final url = ApiRoute.baseAPIUrl + ApiRoute.setOnRoad(id);

      Response response =  await ref.read(dio).patch(
        url,
        data:{
          "travel_duration": travelDuration
        },
        options: Options(
            headers: {
              "accept":"application/json",
              "content-type":"application/json",
              "Authorization": "Bearer $token",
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

  Future<FetchData> setOnDelivery (String id) async {
    FetchData f = FetchData(data: null, error: null);
    String? token = StorageManager.retrieveStringValue(AppConstants.ACCESSTOKEN);
    try{
      final url = ApiRoute.baseAPIUrl + ApiRoute.setOnDelivery(id);

      Response response =  await ref.read(dio).patch(
        url,
        options: Options(
            headers: {
              "accept":"application/json",
              "content-type":"application/json",
              "Authorization": "Bearer $token",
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

  Future<FetchData> deliver (String id) async {
    FetchData f = FetchData(data: null, error: null);
    String? token = StorageManager.retrieveStringValue(AppConstants.ACCESSTOKEN);
    try{
      final url = ApiRoute.baseAPIUrl + ApiRoute.deliver(id);

      Response response =  await ref.read(dio).patch(
        url,
        options: Options(
            headers: {
              "accept":"application/json",
              "content-type":"application/json",
              "Authorization": "Bearer $token",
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

  Future<FetchData> getPendingOrders () async {
    FetchData f = FetchData(data: null, error: null);
    String? token = StorageManager.retrieveStringValue(AppConstants.ACCESSTOKEN);
    try{
      final url = ApiRoute.baseAPIUrl + ApiRoute.getPendingOrders;

      Response response =  await ref.read(dio).get(
        url,
        options: Options(
            headers: {
              "accept":"application/json",
              "content-type":"application/json",
              "Authorization": "Bearer $token",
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

  Future<FetchData> getCurrentTransporterOrders () async {
    FetchData f = FetchData(data: null, error: null);
    String? token = StorageManager.retrieveStringValue(AppConstants.ACCESSTOKEN);
    try{
      final url = ApiRoute.baseAPIUrl + ApiRoute.getCurrentTransporterAssignedOrders;

      Response response =  await ref.read(dio).get(
        url,
        options: Options(
            headers: {
              "accept":"application/json",
              "content-type":"application/json",
              "Authorization": "Bearer $token",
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

  Future<FetchData> addReview (Map<String,dynamic> data) async {
    FetchData f = FetchData(data: null, error: null);
    String? token = StorageManager.retrieveStringValue(AppConstants.ACCESSTOKEN);
    try{
      final url = ApiRoute.baseAPIUrl + ApiRoute.addReview;

      Response response =  await ref.read(dio).post(
        url,
        data: data,
        options: Options(
            headers: {
              "accept":"application/json",
              "content-type":"application/json",
              "Authorization": "Bearer $token",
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

