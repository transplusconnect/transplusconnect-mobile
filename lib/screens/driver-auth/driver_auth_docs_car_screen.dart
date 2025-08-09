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
import 'package:transplusconnect/screens/driver-auth/widgets/driver_auth_import_files_widget.dart';

class DriverAuthDocsCarScreen extends ConsumerStatefulWidget {
  const DriverAuthDocsCarScreen({super.key});

  @override
  ConsumerState<DriverAuthDocsCarScreen> createState() =>
      _DriverAuthDocsCarScreenState();
}

class _DriverAuthDocsCarScreenState
    extends ConsumerState<DriverAuthDocsCarScreen> {
  @override
  Widget build(BuildContext context) {
    String? grayCardFileUrl =
        ref.watch(transporterStateNotifier).grayCardFileUrl;
    String? professionalRcUrl =
        ref.watch(transporterStateNotifier).professionalRcUrl;
    String? controleTechnicalUrl =
        ref.watch(transporterStateNotifier).controleTechnicalUrl;
    final appLocalizations = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(4.0),
          child: CircularAppBarBotton(
            onTap: () {
              context.go(AppRoute.driverAuthDocsID);
            },
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '2/4',
              style: TextStyle(fontSize: 13, color: AppColors.black400),
            ),
            Text(
              appLocalizations.docsCar,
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
                    url: grayCardFileUrl,
                    onChargedUrl: (url) {
                      debugPrint("########### URL ----> $url");
                      ref
                          .read(transporterStateNotifier.notifier)
                          .editGrayCardFileUrl(url);
                    },
                    title: appLocalizations.carCard,
                    subTitle: appLocalizations.importCarCard,
                  ),

                  DriverAuthImportFilesWidget(
                    url: professionalRcUrl,
                    onChargedUrl: (url) {
                      debugPrint("########### URL ----> $url");
                      ref
                          .read(transporterStateNotifier.notifier)
                          .editProfessionalRcUrl(url);
                    },
                    title: appLocalizations.assuranceAndTransport,
                    subTitle: appLocalizations.importAssuranceAndTransport,
                  ),

                  DriverAuthImportFilesWidget(
                    url: controleTechnicalUrl,
                    onChargedUrl: (url) {
                      debugPrint("########### URL ----> $url");
                      ref
                          .read(transporterStateNotifier.notifier)
                          .editControleTechnicalUrl(url);
                    },
                    title: appLocalizations.techControle,
                    subTitle: appLocalizations.importTechControle,
                  ),

                  Padding(
                    padding: const EdgeInsets.only(bottom: 50, top: 25),
                    child: AppButton(
                      onPressed: () {
                        context.go(AppRoute.driverAuthDocsPro);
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
}
