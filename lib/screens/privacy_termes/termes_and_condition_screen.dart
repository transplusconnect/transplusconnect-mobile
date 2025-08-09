import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../core/utils/app_color.dart';
import '../../core/widgets/circula_app_bar_botton.dart';
import '../../l10n/app_localizations.dart';

class TermesAndConditionScreen extends StatefulWidget {
  const TermesAndConditionScreen({super.key});

  @override
  State<TermesAndConditionScreen> createState() => _TermesAndConditionScreenState();
}

class _TermesAndConditionScreenState extends State<TermesAndConditionScreen> {

  WebViewController? controller;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse("https://transplusconnect.fr/politique-de-confidentialite/"));
  }
  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(4.0),
          child: CircularAppBarBotton(
            onTap: () {
              Navigator.pop(context);
            },
          ),
        ),
        title: Text(
          appLocalizations.usingTermes,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColors.black400,
          ),
        ),
      ),

      body:controller!=null? WebViewWidget(
        controller: controller!,
      ): const Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}
