import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';

import '../utils/app_constants.dart';
import '../utils/app_func.dart';
import '../utils/storage_manager.dart';

import 'package:http/http.dart' as http;

import 'api_route.dart';

class LoggingInterceptor extends InterceptorsWrapper {
  int maxCharactersPerLine = 200;

  @override
  Future onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    logd("--> ${options.method} ${options.path}");
    logd("Headers: ${options.headers.toString()}");
    logd("<-- END HTTP");
    if(GetStorage().read(AppConstants.ACCESSTOKEN)!=null){
      final token = GetStorage().read(AppConstants.ACCESSTOKEN);
      options.headers['Authorization'] = 'Bearer $token';
    }

    return super.onRequest(options, handler);
  }

  @override
  Future onResponse(
      Response response, ResponseInterceptorHandler handler) async {
    logd(
        "<-- ${response.statusCode} ${response.requestOptions.method} ${response.requestOptions.path}");

    String responseAsString = response.data.toString();

    if (responseAsString.length > maxCharactersPerLine) {
      int iterations = (responseAsString.length / maxCharactersPerLine).floor();
      for (int i = 0; i <= iterations; i++) {
        int endingIndex = i * maxCharactersPerLine + maxCharactersPerLine;
        if (endingIndex > responseAsString.length) {
          endingIndex = responseAsString.length;
        }
        logd(responseAsString.substring(i * maxCharactersPerLine, endingIndex));
      }
    } else {
      // logd(response.data);
    }

    logd("<-- END HTTP");

    return super.onResponse(response, handler);
  }

  @override
  Future onError(DioException err, ErrorInterceptorHandler handler) async {
    logd(
        "ERROR[${err.response?.statusCode}] => PATH: ${err.requestOptions.path}");
    if(err.response?.statusCode == 401){
      logd("Non authorisé");
      String refreshUrl = ApiRoute.baseAPIUrl ;//+ ApiRoute.userRefresh;
      await http.post(
          Uri.parse(refreshUrl),
          body: jsonEncode({
            "refresh_token":GetStorage().read(AppConstants.REFRESHTOKEN)
          }),
          headers: {
            "Content-type":"application/json",
            "accept":"application/json"
          }
      ).then((response){
        if(response.statusCode == 200){
          logd(response.body);
          Map<String,dynamic> body = jsonDecode(response.body);
          logd(body['access_token']);
          logd(body['refresh_token']);
          StorageManager.saveStringValue(AppConstants.ACCESSTOKEN, body["access_token"]);
          StorageManager.saveStringValue(AppConstants.REFRESHTOKEN, body["refresh_token"]);

          err.requestOptions.headers["Authorization"] = "Bearer ${body['access_token']}";
        }
      });
    }
    return super.onError(err, handler);
  }
}
