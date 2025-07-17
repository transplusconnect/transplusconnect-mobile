import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:transplusconnect/core/apiService/parser_result.dart';
import 'package:transplusconnect/core/config/providers.dart';

class TransporterController {
  Ref ref;

  TransporterController(this.ref);

  Future<FetchData> create(Map<String, dynamic> data) async {
    FetchData result = FetchData(data: null, error: "");
    result = await ref.read(transporterRepository).create(data);

    return result;
  }

  Future<FetchData> getUserTransporter() async {
    FetchData result = FetchData(data: null, error: "");
    result = await ref.read(transporterRepository).getUserTransporter();

    return result;
  }


  Future<FetchData> getTransporterById(String transporterId) async {
    FetchData result = FetchData(data: null, error: "");
    result = await ref.read(transporterRepository).getTransporterById(transporterId);

    return result;
  }
}
