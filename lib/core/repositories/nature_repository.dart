import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get_storage/get_storage.dart';
import 'package:transplusconnect/core/apiService/api_route.dart';
import 'package:transplusconnect/core/apiService/parser_result.dart';
import 'package:transplusconnect/core/config/providers.dart';
import 'package:transplusconnect/core/utils/app_constants.dart';
import 'package:transplusconnect/core/utils/app_func.dart';

class NatureRepository {
  Ref ref;

  NatureRepository(this.ref);

  Future<FetchData> getNatures() async {
    FetchData f = FetchData(data: null, error: null);
    // String token = '1|Spv6H2zR68463oKUnBxjHCI2iupAnT195lwIhBzU304c3291';
    String token = GetStorage().read(AppConstants.ACCESSTOKEN);
    try {
      String url = ApiRoute.baseAPIUrl + ApiRoute.natures;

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

  Future<FetchData> getNature(String id) async {
    FetchData f = FetchData(data: null, error: null);

    String token = GetStorage().read(AppConstants.ACCESSTOKEN);
    try {
      String url = ApiRoute.baseAPIUrl + ApiRoute.getNatureById(id);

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
}
