import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:transplusconnect/core/apiService/parser_result.dart';
import 'package:transplusconnect/core/config/providers.dart';

class PromotionController {
  final Ref ref;
  
  PromotionController(this.ref);
  
  Future<FetchData> fetchAvailablePromotions() async{
    // This method will fetch all the available promotion on the app
    FetchData fetchData = FetchData(data: null, error: null);
    fetchData = await ref.read(promotionRepositoryProvider).fetchAvailable();
    return fetchData;
  }
  
  Future<FetchData> checkUsability(String code) async {
    //This method will check if a promotion code is usable by the connected user
    FetchData fetchData = FetchData(data: null, error: null);
    fetchData = await ref.read(promotionRepositoryProvider).checkUsable(code);
    return fetchData;
  }
}