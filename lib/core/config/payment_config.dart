import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:http/http.dart' as http;
import 'package:transplusconnect/core/apiService/api_route.dart';
import 'package:transplusconnect/core/utils/app_func.dart';

class StripeService {
  static String baseUrl = 'http://192.168.100.4:8000/api'; // À adapter

  static String? _paymentIntentId;

  static Future<void> initPaymentSheet(BuildContext context, int amount) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/create-payment-intent'),
        headers: {'Content-Type': 'application/json',"Accept": "application/json"},
        body: jsonEncode({'amount': amount}),
      );

      final data = jsonDecode(response.body);
      final clientSecret = data['paymentIntent'];
      _paymentIntentId = data['id'];

      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: clientSecret,
          merchantDisplayName: 'Ma Boutique Test',
        ),
      );

      await Stripe.instance.presentPaymentSheet();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Paiement autorisé (gelé)')),
      );
    } catch (e) {
      logd(e);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur: $e')),
      );
    }
  }

  static Future<void> capturePayment(BuildContext context) async {
    if (_paymentIntentId == null) return;

    final response = await http.post(
      Uri.parse('$baseUrl/capture-payment/$_paymentIntentId'),
    );

    final data = jsonDecode(response.body);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(data['message'])),
    );
  }
}
