import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_stripe/flutter_stripe.dart';

import 'package:flutter/material.dart';
import 'package:transplusconnect/core/utils/app_color.dart';

import '../models/user_model.dart';
import '../utils/app_func.dart';
import '../utils/loading.dart';

class StripeService {
  static String? _paymentIntentId;

  static Future<String> initPaymentSheet(BuildContext context,String paymentIntendId, UserModel user) async {
    try {

      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: paymentIntendId,
          merchantDisplayName: 'TRANSPLUSCONNECT',
            allowsDelayedPaymentMethods: true,

            appearance: PaymentSheetAppearance(
            colors: PaymentSheetAppearanceColors(
              primary: AppColors.orange700,
              background: Colors.white,
              componentBorder: AppColors.orange700,
              componentBackground: Colors.white,
              componentText: AppColors.black500,
              secondaryText: AppColors.black500,
              placeholderText: AppColors.black400,
            ),
            primaryButton: PaymentSheetPrimaryButtonAppearance(
              colors: PaymentSheetPrimaryButtonTheme(
                light: PaymentSheetPrimaryButtonThemeColors(
                  background: AppColors.orange700,
                  text: Colors.white,
                )
              ),
            ),
          ),
          primaryButtonLabel: "Payer maintenant",
          style: ThemeMode.light,
          billingDetails: BillingDetails(
            email:user.email,
            phone: user.phoneNumber,
            name: "${user.firstName} ${user.lastName}",
          )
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
