import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_stripe/flutter_stripe.dart';

import 'package:flutter/material.dart';

import '../utils/app_func.dart';
import '../utils/loading.dart';

class StripeService {
  static String? _paymentIntentId;

  static Future<String> initPaymentSheet(BuildContext context,String paymentIntendId) async {
    try {

      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: paymentIntendId,
          merchantDisplayName: 'TRANSPLUSCONNECT',
        ),
      );

      await Stripe.instance.presentPaymentSheet();

      Loading.toast(text: "Paiement réussi !");
      return "success";  // ✅  "success" ici

    } catch (e) {
      logd(e);
      logd("Erreur lors de l'initialisation de la feuille de paiement : $e");
      return "error";  // error
    }
  }
}
