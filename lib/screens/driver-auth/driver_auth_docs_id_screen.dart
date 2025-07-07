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

class DriverAuthDocsIdScreen extends ConsumerStatefulWidget {
  const DriverAuthDocsIdScreen({super.key});

  @override
  ConsumerState<DriverAuthDocsIdScreen> createState() => _DriverAuthDocsIdScreenState();
}

class _DriverAuthDocsIdScreenState extends ConsumerState<DriverAuthDocsIdScreen> {
  @override
  Widget build(BuildContext context) {
    String? facialPhotoUrl =
        ref.watch(transporterStateNotifier).facialPhotoUrl;
    String? identityCardFrontUrl =
        ref.watch(transporterStateNotifier).identityCardFrontUrl;
    String ? identityCardBackUrl = ref.watch(transporterStateNotifier).identityCardBackUrl;
    final appLocalizations = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(4.0),
          child: CircularAppBarBotton(
            onTap: () {
              context.go(AppRoute.driverAuthBegin);
            },
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '1/4',
              style: TextStyle(fontSize: 13, color: AppColors.black400),
            ),
            Text(
              appLocalizations.docsID,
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
                    url: identityCardFrontUrl,
                    onChargedUrl: (url) {
                      debugPrint("########### URL ----> $url");
                      ref
                          .read(transporterStateNotifier.notifier)
                          .editIdentityCardFrontUrl(url);
                    },
                    title: "Face avant de votre carte d'identité nationale ou passport valide",
                    subTitle: "Importer le face avant de votre carte d'identité nationale ou passport valide",
                  ),

                  DriverAuthImportFilesWidget(
                    url: identityCardBackUrl,
                    onChargedUrl: (url) {
                      debugPrint("########### URL ----> $url");
                      ref
                          .read(transporterStateNotifier.notifier)
                          .editIdentityCardBackUrl(url);
                    },
                    title: "Face arrière de votre carte d'identité nationale ou passport valide",
                    subTitle: "Importer le face avant de votre carte d'identité nationale ou passport valide",
                  ),

                  DriverAuthImportFilesWidget(
                    url: facialPhotoUrl,
                    onChargedUrl: (url) {
                      debugPrint("########### URL ----> $url");
                      ref
                          .read(transporterStateNotifier.notifier)
                          .editFacialPhotoUrl(url);
                    },
                    isImages: true,
                    title: appLocalizations.photoID,
                    subTitle: appLocalizations.importPhotoID,
                  ),

                  Padding(
                    padding: const EdgeInsets.only(bottom: 50, top: 25),
                    child: AppButton(
                      onPressed: () {
                        context.go(AppRoute.driverAuthDocsCar);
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
