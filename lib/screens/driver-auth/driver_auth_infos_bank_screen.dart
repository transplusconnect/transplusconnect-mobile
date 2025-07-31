import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get_storage/get_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/config/app_routes.dart';
import 'package:transplusconnect/core/config/providers.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/utils/app_constants.dart';
import 'package:transplusconnect/core/utils/app_func.dart';
import 'package:transplusconnect/core/utils/loading.dart';
import 'package:transplusconnect/core/widgets/app_button.dart';
import 'package:transplusconnect/core/widgets/app_text.dart';
import 'package:transplusconnect/core/widgets/circula_app_bar_botton.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';
import 'package:transplusconnect/screens/driver-auth/widgets/driver_auth_text_field_widget.dart';
import 'package:transplusconnect/screens/driver-auth/widgets/driver_date_picker_widget.dart';
import 'package:url_launcher/url_launcher.dart';

class DriverAuthInfosBankScreen extends ConsumerStatefulWidget {
  const DriverAuthInfosBankScreen({super.key});

  @override
  ConsumerState<DriverAuthInfosBankScreen> createState() =>
      _DriverAuthInfosBankScreenState();
}

class _DriverAuthInfosBankScreenState
    extends ConsumerState<DriverAuthInfosBankScreen> {
  bool isLoading = false;
  bool acceptStripeTerms = false;

  @override
  Widget build(BuildContext context) {
    String? accountNumber = ref.watch(transporterStateNotifier).accountNumber;
    bool isValideForCreation =
        ref.watch(transporterStateNotifier.notifier).isValideForCreation;
    DateTime? birthday = ref.watch(transporterStateNotifier).birthday;
    String? countryCode = ref.watch(transporterStateNotifier).countryCode;
    String? city = ref.watch(transporterStateNotifier).city;
    String? postalCode = ref.watch(transporterStateNotifier).postalCode;
    String? addressLine_1 = ref.watch(transporterStateNotifier).addressLine1;
    String? addressLine_2 = ref.watch(transporterStateNotifier).addressLine2;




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

                  // IBAN
                  DriverAuthTextFieldWidget(
                    initValue: accountNumber,
                    onChanged: (value) {
                      debugPrint("########### URL ----> $value");
                      ref
                          .read(transporterStateNotifier.notifier)
                          .editAccountNumber(value);
                      setState(() {});
                    },
                    title: appLocalizations.rib,
                    hintText: appLocalizations.enterRIB,
                    subTitle: appLocalizations.ribMsg,
                    keyboardType: TextInputType.text,
                    isBan: true,
                  ),

                  // birthday
                  DriverDatePickerWidget(
                    title: AppLocalizations.of(context)!.birthday,
                    subTitle: 'Ex: 1990-06-10',
                    initialDate:birthday,
                    onChanged: (val) {
                      debugPrint("########### URL ----> $val");

                      // val = "1990-06-10"
                      ref.read(transporterStateNotifier.notifier).editBirthday(val);
                      setState(() {});
                    },
                  ),

                  // Country code
                  DriverAuthTextFieldWidget(
                    title: AppLocalizations.of(context)!.countryCode,
                    subTitle: AppLocalizations.of(context)!.exampleCountryCode,
                    hintText: 'Ex: FR',
                    initValue: countryCode?.toUpperCase(),
                    onChanged: (val) {
                      debugPrint("########### URL ----> $val");

                      ref.read(transporterStateNotifier.notifier).editCountryCode(val);
                      setState((){});
                    },
                    keyboardType: TextInputType.text,
                  ),


                  // City
                  DriverAuthTextFieldWidget(
                    title: AppLocalizations.of(context)!.city,
                    subTitle: AppLocalizations.of(context)!.residenceCity,
                    hintText: 'Ex: Paris',
                    initValue: city?.toUpperCase(),
                    onChanged: (val) {
                      debugPrint("########### URL ----> $val");
                      ref.read(transporterStateNotifier.notifier).editCity(val);
                      setState((){});                    },
                    keyboardType: TextInputType.text,
                  ),

                  // Postal Code
                  DriverAuthTextFieldWidget(
                    title: AppLocalizations.of(context)!.postalCode,
                    subTitle: AppLocalizations.of(context)!.yourPostalCode,
                    hintText: 'Ex: 75001',
                    initValue: postalCode,
                    onChanged: (val) {
                      debugPrint("########### URL ----> $val");

                      ref.read(transporterStateNotifier.notifier).editPostalCode(val);
                      setState(() {});
                    },
                    keyboardType: TextInputType.numberWithOptions(),
                  ),

                  // Address Line 1
                  DriverAuthTextFieldWidget(
                    title: AppLocalizations.of(context)!.addressLine1,
                    subTitle: AppLocalizations.of(context)!.roadNameAndNumber,
                    hintText: '12 rue de la Paix',
                    initValue: addressLine_1?.toUpperCase(),
                    onChanged: (val) {
                      debugPrint("########### URL ----> $val");

                      //     addressLine1 = val;
                      ref.read(transporterStateNotifier.notifier).editAddressLine1(val);
                      setState(() {});
                    },
                    keyboardType: TextInputType.text,
                  ),

                  // Address Line 2
                  DriverAuthTextFieldWidget(
                    title: AppLocalizations.of(context)!.addressLine2,
                    subTitle: AppLocalizations.of(context)!.completeAddress,
                    hintText: 'Bâtiment A',
                    initValue: addressLine_2,
                    onChanged: (val) {
                      debugPrint("########### URL ----> $val");
                      //  addressLine2 = val;
                      ref.read(transporterStateNotifier.notifier).editAddressLine2(val);
                      setState(() {});
                    },
                    keyboardType: TextInputType.text,
                  ),

                  AppText(
                    AppLocalizations.of(context)!.stripeConditions,size:16.sp, color: AppColors.black500,),
                  SizedBox(height: 10,),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Checkbox(
                        value: acceptStripeTerms,
                        onChanged: (value) {
                          setState(() {
                            acceptStripeTerms = value ?? false;
                          });
                        },
                      ),
                      Expanded(
                        child: Center(
                          child: GestureDetector(
                            onTap: () {
                              launchUrl(Uri.parse("https://docs.stripe.com/connect/updating-service-agreements#referencing-stripe%E2%80%99s-service-agreement"));
                            },
                            child: RichText(
                              text: TextSpan(
                                style: TextStyle(fontSize: 14, color: Colors.black),
                                children: [
                                  TextSpan(text:AppLocalizations.of(context)!.acceptTOS),
                                  TextSpan(
                                    text: AppLocalizations.of(context)!.stripeTOS,
                                    style: TextStyle(
                                      color: AppColors.orange700,
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                  TextSpan(text: "."),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),




                  Padding(
                    padding: const EdgeInsets.only(bottom: 50, top: 25),
                    child: AppButton(
                      onPressed:
                          (isValideForCreation && acceptStripeTerms)
                              ? () async {
                        
                                logd(GetStorage().read(AppConstants.ACCESSTOKEN));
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

                                logd("data du retour .... $data");
                                if (context.mounted) {
                                  if (data != null && data == "success") {
                                    Loading.toast(
                                      text:
                                          AppLocalizations.of(
                                            context,
                                          )!.driverAuthSubmitSuccessfully,
                                      isSuccess: true,
                                    );
                                    context.go(AppRoute.driverAuthState);
                                  } else {

                                    Map<String, dynamic> errors = jsonDecode(data!);
                                    logd("Errors : $errors");

                                    if (errors.containsKey('account_number')) {
                                      Loading.toast(text: AppLocalizations.of(context)!.invalidIBAN);
                                    } else{
                                      Loading.toast(
                                        text: AppLocalizations.of(context)!
                                            .errorOccurred,
                                        isAlert: true,
                                      );
                                    }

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
