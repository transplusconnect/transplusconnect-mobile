import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:transplusconnect/core/apiService/parser_result.dart';
import 'package:transplusconnect/core/models/nature_model.dart';
import 'package:transplusconnect/core/utils/app_func.dart';
import 'package:transplusconnect/core/config/providers.dart';

class NatureNotifier extends StateNotifier<List<Nature>?> {
  Ref ref;
  NatureNotifier({required this.ref}) : super(null);

  getNatures() async {
    try {
      final natures = ref.read(natureController);
      List<Nature> naturesData = [];

      FetchData f = await natures.getNatures();
      if (f.data != null) {
        f.data["data"].forEach((json) {
          Nature nature = Nature.fromMap(json);
          naturesData.add(nature);
        });
        state = naturesData;
      }
    } catch (e) {
      logd('Error when fetching natures : $e');
    }
  }
}
