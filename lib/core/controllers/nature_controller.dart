import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:transplusconnect/core/apiService/parser_result.dart';
import 'package:transplusconnect/core/config/providers.dart';

class NatureController {
  Ref ref;

  NatureController(this.ref);

  Future<FetchData> getNatures() async {
    FetchData result = FetchData(data: null, error: "");
    result = await ref.read(natureRepository).getNatures();

    return result;
  }

  Future<FetchData> getNature(String id) async {
    FetchData result = FetchData(data: null, error: "");
    result = await ref.read(natureRepository).getNature(id);

    return result;
  }

}
