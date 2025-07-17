import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:transplusconnect/core/apiService/api_route.dart';
import 'package:transplusconnect/core/apiService/parser_result.dart';
import 'package:transplusconnect/core/config/providers.dart';
import 'package:transplusconnect/core/utils/app_constants.dart';
import 'package:transplusconnect/core/utils/app_func.dart';
import 'package:transplusconnect/core/utils/storage_manager.dart';

class TransporterRepository {
  Ref ref;
  TransporterRepository(this.ref);

  Future<FetchData> create(Map<String, dynamic> data) async {
    FetchData f = FetchData(data: null, error: null);

    try {
      final url = ApiRoute.baseAPIUrl + ApiRoute.transporters;

      String? token = StorageManager.retrieveStringValue(
        AppConstants.ACCESSTOKEN,
      );
      Response response = await ref
          .read(dio)
          .post(
            url,
            data: data,
            options: Options(
              headers: {
                "accept": "application/json",
                "content-type": "application/json",
                'Authorization': 'Bearer $token',
              },
              followRedirects: false,
              validateStatus: (status) {
                return true;
              },
            ),
          );

      logd("Data : ${response.data}");

      if (response.statusCode == 200 || response.statusCode == 201) {
        f.data = response.data;
      } else {
        Map<String, dynamic> res = jsonDecode(response.toString());
        f.error = jsonEncode(res["errors"]);
      }
    } on DioException catch (e) {
      logd(e.message);
      f.error = "Une erreur s'est produite";
    }

    return f;
  }

  Future<FetchData> getUserTransporter() async {
    FetchData f = FetchData(data: null, error: null);

    try {
      final url = ApiRoute.baseAPIUrl + ApiRoute.userTransporterInfo;

      String? token = StorageManager.retrieveStringValue(
        AppConstants.ACCESSTOKEN,
      );
      Response response = await ref
          .read(dio)
          .get(
             url,
        options: Options(
          headers: {
            "accept": "application/json",
            "content-type": "application/json",
            'Authorization': 'Bearer $token',
          },
          followRedirects: false,
          validateStatus: (status) {
            return true;
          },
        ),
      );

      logd("Data : ${response.data}");

      if (response.statusCode == 200 || response.statusCode == 201) {
        f.data = response.data;
      } else {
        Map<String, dynamic> res = jsonDecode(response.toString());
        f.error = res["error"];
      }
    } on DioException catch (e) {
      logd(e.message);
      f.error = "Une erreur s'est produite";
    }

    return f;
  }


  Future<FetchData> getTransporterById(String transporterId) async {
    FetchData f = FetchData(data: null, error: null);

    try {
      final url = ApiRoute.baseAPIUrl + ApiRoute.getTransporterById(transporterId);

      String? token = StorageManager.retrieveStringValue(
        AppConstants.ACCESSTOKEN,
      );
      Response response = await ref
          .read(dio)
          .get(
        url,
        options: Options(
          headers: {
            "accept": "application/json",
            "content-type": "application/json",
            'Authorization': 'Bearer $token',
          },
          followRedirects: false,
          validateStatus: (status) {
            return true;
          },
        ),
      );

      logd("Data : ${response.data}");

      if (response.statusCode == 200 || response.statusCode == 201) {
        f.data = response.data;
      } else {
        Map<String, dynamic> res = jsonDecode(response.toString());
        f.error = res["error"];
      }
    } on DioException catch (e) {
      logd(e.message);
      f.error = "Une erreur s'est produite";
    }

    return f;
  }

}
