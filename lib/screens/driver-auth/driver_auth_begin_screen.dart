import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/config/app_routes.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/widgets/app_button.dart';
import 'package:transplusconnect/gen/assets.gen.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';

class DriverAuthBeginScreen extends StatelessWidget {
  const DriverAuthBeginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            height: 100.h,
            width: 100.w,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [AppColors.white200, Color(0xffFFF1E6)],
              ),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 5.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 20),
                  Align(
                    alignment: Alignment.center,
                    child: SizedBox(
                      height: 120,
                      width: 120,
                      child: Assets.icons.logoOrange.image(),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.only(top: 0, bottom: 10),
                    child: Text(
                      appLocalizations.authYourAccount,
                      textAlign: TextAlign.center,
                      style: TextStyle(fontWeight: FontWeight.w600, fontSize: 23),
                    ),
                  ),
                  Text(
                    appLocalizations.authYourAccountMsg,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontWeight: FontWeight.w400, fontSize: 16),
                  ),
                  SizedBox(height: 15),

                  Text(
                    "Veuillez préparer les informations et documents suivants avant de commencer :",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 16),
                  Text("- Adresse complète (ligne 1, ligne 2, etc.)",
                    style: TextStyle(fontSize: 15, ), textAlign: TextAlign.left,
                  ),
                  /*Text("- Ville",
                    style: TextStyle(fontSize: 15, ), textAlign: TextAlign.left,
                  ),
                  Text("- Code postal",
                    style: TextStyle(fontSize: 15, ), textAlign: TextAlign.left,
                  ),*/
                  Text(
                    "- Numéro SIRET",
                    style: TextStyle(fontSize: 15, ), textAlign: TextAlign.left,

                  ),
                  Text(
                      "- Carte d'identité (recto et verso)",
                    style: TextStyle(fontSize: 15, ), textAlign: TextAlign.left,

                  ),
                  Text(
                      "- Photo d'identité récente",
                    style: TextStyle(fontSize: 15, ), textAlign: TextAlign.left,

                  ),
                  Text(
                      "- Permis de conduire",
                    style: TextStyle(fontSize: 15, ), textAlign: TextAlign.left,

                  ),
                  Text(
                      "- Carte grise du véhicule",
                    style: TextStyle(fontSize: 15, ), textAlign: TextAlign.left,

                  ),
                  Text(
                      "- Attestation RC professionnelle",
                    style: TextStyle(fontSize: 15, ), textAlign: TextAlign.left,

                  ),
                  Text(
                      "- Contrôle technique du véhicule",
                    style: TextStyle(fontSize: 15, ), textAlign: TextAlign.left,

                  ),
                  Text(
                      "- Numéro de compte bancaire (IBAN)",
                    style: TextStyle(fontSize: 15, ), textAlign: TextAlign.left,

                  ),

                  Padding(
                    padding: const EdgeInsets.only(top: 20),
                    child: AppButton(
                      onPressed: () {
                        context.go(AppRoute.driverAuthDocsID);
                      },
                      title: appLocalizations.beginAuth,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
