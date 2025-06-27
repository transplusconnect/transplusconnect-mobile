import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/config/app_routes.dart';
import 'package:transplusconnect/core/config/providers.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/widgets/app_button.dart';
import 'package:transplusconnect/core/widgets/circula_app_bar_botton.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';
import 'package:transplusconnect/screens/driver-auth/widgets/driver_auth_dropdown_widget.dart';
import 'package:transplusconnect/screens/driver-auth/widgets/driver_auth_import_files_widget.dart';
import 'package:transplusconnect/screens/driver-auth/widgets/driver_auth_text_field_widget.dart';

import '../../core/widgets/app_text.dart';

class DriverAuthDocsProScreen extends ConsumerStatefulWidget {
  const DriverAuthDocsProScreen({super.key});

  @override
  ConsumerState<DriverAuthDocsProScreen> createState() =>
      _DriverAuthDocsProScreenState();
}

class _DriverAuthDocsProScreenState
    extends ConsumerState<DriverAuthDocsProScreen> {

  String? volumePlag;
  @override
  Widget build(BuildContext context) {
    String? licenceFileUrl =
        ref.watch(transporterStateNotifier).licenceFileUrl;
    String? siretNumber =
        ref.watch(transporterStateNotifier).siretNumber;
    final appLocalizations = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(4.0),
          child: CircularAppBarBotton(
            onTap: () {
              context.go(AppRoute.driverAuthDocsCar);
            },
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '3/4',
              style: TextStyle(fontSize: 13, color: AppColors.black400),
            ),
            Text(
              appLocalizations.docsPro,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: AppColors.black400,
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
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
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 5.w),
              child: Column(
                children: [
                  DriverAuthImportFilesWidget(
                    url: licenceFileUrl,
                    onChargedUrl: (url) {
                      debugPrint("########### URL ----> $url");
                      ref
                          .read(transporterStateNotifier.notifier)
                          .editLicenceFileUrl(url);
                    },
                    title: appLocalizations.permitDrive,
                    subTitle: appLocalizations.importPermitDrive,
                  ),

                  DriverAuthTextFieldWidget(
                    initValue: siretNumber,
                    onChanged: (value) {
                      debugPrint("########### SIRET Number ----> $value");
                      ref
                          .read(transporterStateNotifier.notifier)
                          .editSiretNumber(value);
                    },
                    title: appLocalizations.nbSIRET,
                    hintText: appLocalizations.enterNbSIRET,
                    subTitle: appLocalizations.nbSIRETMsg,
                    keyboardType: TextInputType.numberWithOptions(),
                  ),


                  DriverAuthDropdownWidget(
                      onChanged: (value){
                        debugPrint("########### Order Volume ----> $value");

                        ref.read(transporterStateNotifier.notifier).editOrderVolume(convertirVolume(value));
                      },
                      initValue: volumePlag,
                      title: "Volume maximal du véhicule",
                      hintText: "Sélectionnez le volume",
                      subTitle: "Indiquez la capacité maximale de votre véhicule pour le transport afin de filtrer les commandes adaptées.",
                      items: ["1 à 3 m³", "3 à 5m³", "5 à 7m³", "7 à 10m³", "10 à 20m³", "Plus de 20m³"]
                  ),


                  Padding(
                    padding: const EdgeInsets.only(bottom: 50, top: 25),
                    child: AppButton(
                      onPressed: () {
                        context.go(AppRoute.driverAuthInfosBank);
                      },
                      title: appLocalizations.next,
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


  String? convertirVolume(String? input) {
    final mapping = {
      "1 à 3 m³": "1-3",
      "3 à 5m³": "3-5",
      "5 à 7m³": "5-7",
      "7 à 10m³": "7-10",
      "10 à 20m³": "10-20",
      "Plus de 20m³": "20",
    };
    return mapping[input];
  }

}
