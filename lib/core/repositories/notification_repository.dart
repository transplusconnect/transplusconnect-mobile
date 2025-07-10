import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get_storage/get_storage.dart';

import '../apiService/api_route.dart';
import '../apiService/parser_result.dart';
import '../config/providers.dart';
import '../utils/app_constants.dart';
import '../utils/app_func.dart';

class NotificationRepository{
  Ref ref;

  NotificationRepository(this.ref);

  Future<FetchData> getNotifications() async {
    FetchData f = FetchData(data: null, error: null);
    String token = GetStorage().read(AppConstants.ACCESSTOKEN);
    try {
      String url = ApiRoute.baseAPIUrl + ApiRoute.notifications;

      Response response = await ref
          .read(dio)
          .get(
        url,
        options: Options(
          headers: {
            "accept": "application/json",
            'content-type': 'application/json',
            'Authorization': 'Bearer $token',
          },
          followRedirects: false,
          validateStatus: (status) {
            return status! < 500;
          },
        ),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        logd("200 OKKKK");
        f.data = response.data;
        logd(f.data);
      }
    } on DioException catch (e) {
      logd(e.message);
      f.error = "Une erreur s'est produite";
    }
    return f;
  }

  Future<FetchData> markAsRead(String id) async {
    FetchData f = FetchData(data: null, error: null);
    String token = GetStorage().read(AppConstants.ACCESSTOKEN);
    try {
      String url = ApiRoute.baseAPIUrl + ApiRoute.markNotificationAsRead(id);

      Response response = await ref
          .read(dio)
          .post(
        url,
        options: Options(
          headers: {
            "accept": "application/json",
            'content-type': 'application/json',
            'Authorization': 'Bearer $token',
          },
          followRedirects: false,
          validateStatus: (status) {
            return status! < 500;
          },
        ),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        logd("200 OKKKK");
        f.data = response.data;
        logd(f.data);
      }
    } on DioException catch (e) {
      logd(e.message);
      f.error = "Une erreur s'est produite";
    }
    return f;
  }

  Future<FetchData> markAllAsRead() async {
    FetchData f = FetchData(data: null, error: null);
    String token = GetStorage().read(AppConstants.ACCESSTOKEN);
    try {
      String url = ApiRoute.baseAPIUrl + ApiRoute.markAllNotificationsAsRead;

      Response response = await ref
          .read(dio)
          .post(
        url,
        options: Options(
          headers: {
            "accept": "application/json",
            'content-type': 'application/json',
            'Authorization': 'Bearer $token',
          },
          followRedirects: false,
          validateStatus: (status) {
            return status! < 500;
          },
        ),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        logd("200 OKKKK");
        f.data = response.data;
        logd(f.data);
      }
    } on DioException catch (e) {
      logd(e.message);
      f.error = "Une erreur s'est produite";
    }
    return f;
  }

  Future<FetchData> deleteAll() async {
    FetchData f = FetchData(data: null, error: null);
    String token = GetStorage().read(AppConstants.ACCESSTOKEN);
    try {
      String url = ApiRoute.baseAPIUrl + ApiRoute.notifications;

      Response response = await ref
          .read(dio)
          .delete(
        url,
        options: Options(
          headers: {
            "accept": "application/json",
            'content-type': 'application/json',
            'Authorization': 'Bearer $token',
          },
          followRedirects: false,
          validateStatus: (status) {
            return status! < 500;
          },
        ),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        logd("200 OKKKK");
        f.data = response.data;
        logd(f.data);
      }
    } on DioException catch (e) {
      logd(e.message);
      f.error = "Une erreur s'est produite";
    }
    return f;
  }

  Future<FetchData> delete(String id) async {
    FetchData f = FetchData(data: null, error: null);
    String token = GetStorage().read(AppConstants.ACCESSTOKEN);
    try {
      String url = ApiRoute.baseAPIUrl + ApiRoute.notification(id);

      Response response = await ref
          .read(dio)
          .delete(
        url,
        options: Options(
          headers: {
            "accept": "application/json",
            'content-type': 'application/json',
            'Authorization': 'Bearer $token',
          },
          followRedirects: false,
          validateStatus: (status) {
            return status! < 500;
          },
        ),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        logd("200 OKKKK");
        f.data = response.data;
        logd(f.data);
      }
    } on DioException catch (e) {
      logd(e.message);
      f.error = "Une erreur s'est produite";
    }
    return f;
  }


}