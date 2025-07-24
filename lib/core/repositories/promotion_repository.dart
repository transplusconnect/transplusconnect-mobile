import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:transplusconnect/core/apiService/parser_result.dart';

import '../apiService/api_route.dart';
import '../config/providers.dart';
import '../utils/app_constants.dart';
import '../utils/app_func.dart';
import '../utils/storage_manager.dart';

class PromotionRepository {
  Ref ref;
  PromotionRepository(this.ref);

  Future<FetchData> fetchAvailable() async{
    FetchData f = FetchData(data: null, error: null);

    try{
      final url = ApiRoute.baseAPIUrl + ApiRoute.getAvailablePromotions;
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

  Future<FetchData> checkUsable(String code) async{
    FetchData f = FetchData(data: null, error: null);

    try{
      final url = ApiRoute.baseAPIUrl + ApiRoute.checkPromotionUsability(code);
      String? token = StorageManager.retrieveStringValue(AppConstants.ACCESSTOKEN);

      Response response =  await ref.read(dio).post(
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
}