import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/config/app_routes.dart';
import 'package:transplusconnect/core/config/providers.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/utils/loading.dart';
import 'package:transplusconnect/core/widgets/app_button.dart';
import 'package:transplusconnect/core/widgets/circula_app_bar_botton.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';
import 'package:transplusconnect/screens/driver-auth/widgets/driver_auth_text_field_widget.dart';

class DriverAuthInfosBankScreen extends ConsumerStatefulWidget {
  const DriverAuthInfosBankScreen({super.key});

  @override
  ConsumerState<DriverAuthInfosBankScreen> createState() =>
      _DriverAuthInfosBankScreenState();
}

class _DriverAuthInfosBankScreenState
    extends ConsumerState<DriverAuthInfosBankScreen> {
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    String? ribNumber = ref.watch(transporterStateNotifier).ribNumber;
    bool isValideForCreation =
        ref.watch(transporterStateNotifier.notifier).isValideForCreation;
    final appLocalizations = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(4.0),
          child: CircularAppBarBotton(
            onTap: () {
              context.go(AppRoute.driverAuthDocsPro);
            },
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '4/4',
              style: TextStyle(fontSize: 13, color: AppColors.black400),
            ),
            Text(
              appLocalizations.infosBank,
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
                  // DriverAuthImportFilesWidget(
                  //   onChargedUrl: (url) {
                  //     debugPrint("########### URL ----> $url");
                  //     ref
                  //         .read(transporterStateNotifier.notifier)
                  //         .editControleTechnicalUrl(url);
                  //   },
                  //   title: appLocalizations.permitBuild,
                  //   subTitle: appLocalizations.permitBuildMsg,
                  // ),
                  DriverAuthTextFieldWidget(
                    initValue: ribNumber,
                    onChanged: (value) {
                      debugPrint("########### URL ----> $value");
                      ref
                          .read(transporterStateNotifier.notifier)
                          .editRIBnumber(value);
                      setState(() {});
                    },
                    title: appLocalizations.rib,
                    hintText: appLocalizations.enterRIB,
                    subTitle: appLocalizations.ribMsg,
                  ),

                  Padding(
                    padding: const EdgeInsets.only(bottom: 50, top: 25),
                    child: AppButton(
                      onPressed:
                          (isValideForCreation)
                              ? () async {
                                setState(() {
                                  isLoading = true;
                                });
                                final data =
                                    await ref
                                        .read(transporterStateNotifier.notifier)
                                        .create();
                                setState(() {
                                  isLoading = false;
                                });
                                if (context.mounted) {
                                  if (data != null && data.data != null) {
                                    Loading.toast(
                                      text:
                                          AppLocalizations.of(
                                            context,
                                          )!.driverAuthSubmitSuccessfully,
                                      isSuccess: true,
                                    );
                                    context.go(AppRoute.driverAuthState);
                                  } else {
                                    Loading.toast(
                                      text:
                                          AppLocalizations.of(
                                            context,
                                          )!.connectionFailed,
                                      isAlert: true,
                                    );
                                  }
                                }
                              }
                              : null,
                      loading: isLoading,
                      title: appLocalizations.authMyAccount,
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
