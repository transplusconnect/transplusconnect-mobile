
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../apiService/parser_result.dart';
import '../config/providers.dart';

class PaymentController {
  // This class will handle
  // the logic related to orders in the application.
  // It will interact with the OrderRepository
  // to perform CRUD operations on orders.
  final Ref ref;

  PaymentController(this.ref);

  Future<FetchData> createPayment(Map<String, dynamic> data) async {
    // This method will add a new payment
    FetchData fetchData = FetchData(data: null, error: null);
    fetchData = await ref.read(paymentRepositoryProvider).createPayment(data);
    return fetchData;
  }

}