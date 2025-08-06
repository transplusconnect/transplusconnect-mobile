import 'dart:developer';
import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/apiService/parser_result.dart';
import 'package:transplusconnect/core/config/app_routes.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/utils/app_func.dart';
import 'package:transplusconnect/core/utils/loading.dart';
import 'package:transplusconnect/core/widgets/app_button.dart';
import 'package:transplusconnect/core/widgets/app_text.dart';
import 'package:transplusconnect/gen/assets.gen.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';

import '../../core/config/providers.dart';
import '../../core/models/user_model.dart';
import '../../core/utils/app_constants.dart';
import '../../core/utils/storage_manager.dart';
import '../role-choosing/choose_role.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  bool isVisible = false;
  final _key = GlobalKey<FormBuilderState>();
  final TextEditingController _emailAddressController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _loading = false;

  void login() async {
    setState(() {
      _loading = true;
    });
    final user = ref.read(userController);
    FetchData f = await user.login(
      _emailAddressController.text.trim(),
      _passwordController.text.trim(),
    );

    setState(() {
      _loading = false;
    });
    logd(f.data);

    if (f.data != null) {
      if (!mounted) return;

      Loading.toast(
        text: f.data['message'] ?? AppLocalizations.of(context)!.loggedIn,
        isSuccess: true,
      );
      // if (isDriver) {
      //   if(mounted) {
      //     context.go(AppRoute.driverAuthBegin, extra: f.data);
      //   }
      // } else {
      if (mounted) {
        context.go(AppRoute.mailVerification, extra: f.data);
      }
      // }
    } else if (f.error == "wrong_password") {
      if (!mounted) return;
      Loading.toast(
        text: AppLocalizations.of(context)!.wrongPassword,
        isAlert: true,
      );
    }else if(f.error == "wrong_email"){
      if(!mounted) return;
      Loading.toast(
        text: AppLocalizations.of(context)!.noAccountFound,
        isAlert: true,
      );
    } else {
      if (!mounted) return;
      Loading.toast(
        text: AppLocalizations.of(context)!.connectionFailed,
        isAlert: true,
      );
    }
  }

  googleAuthentication() async {
    try {
      final user = ref.read(userController);
      FetchData f = await user.signInWithGoogle();
      if (f.data != null) {
        String? idToken = await f.data.user!.getIdToken();
        if (context.mounted && idToken != null) {
          Loading.show();
          FetchData fSocialLogin = await ref
              .read(userController)
              .socialLogin(idToken);
          Loading.dismiss();
          if (fSocialLogin.data != null) {
            StorageManager.saveStringValue(
              AppConstants.ACCESSTOKEN,
              fSocialLogin.data['access_token'],
            );

            final f2 = await user.getUserInfo();

            if(f2.data !=null){
              UserModel userModel = UserModel.fromJson(f2.data['data']?[0] ?? f2.data);
              ref.read(userStateNotifier.notifier).initState(userModel);

              if (fSocialLogin.data["user"]["role"] == 'Driver') {
                setState(() {
                  isDriver = true;
                });
              }else{
                setState(() {
                  isDriver = false;
                });
              }

              if (!mounted) return;
              Loading.toast(
                text: AppLocalizations.of(context)!.loggedIn,
                isSuccess: true,
              );
              if (isDriver) {
                if(userModel.isDocumentsSent == 1){
                  context.go(AppRoute.driverHomeScreen);
                }else{
                  context.go(AppRoute.driverAuthBegin, extra: f.data);

                }
              } else {
                context.go(AppRoute.startUpView);
              }
            } else {
              if (!mounted) return;

              Loading.toast(
                text: AppLocalizations.of(context)!.connectionFailed,
                isAlert: true,
              );
            }

          } else {
            if (!mounted) return;

            Loading.toast(
              text: AppLocalizations.of(context)!.connectionFailed,
              isAlert: true,
            );
          }
        } else {
          if (!mounted) return;

          Loading.toast(
            text: AppLocalizations.of(context)!.connectionFailed,
            isAlert: true,
          );
        }
      } else {
        if (!mounted) return;

        Loading.toast(
          text: AppLocalizations.of(context)!.connectionFailed,
          isAlert: true,
        );
      }
    } on Exception catch (e) {
      logd('Google authentication error: $e');

    } catch (e) {
      logd('Unexpected error during Google authentication: $e');

    }
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;

    return Scaffold(
      body: SafeArea(
        top: false,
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
            child: FormBuilder(
              key: _key,
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: 4.h, bottom: 3.h),
                    child: Assets.icons.logoOrange.image(
                      height: 100,
                      width: 100,
                    ),
                  ),

                  // Login Container
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 2.w),
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 24),
                    width: 100.w,
                    decoration: BoxDecoration(
                      color: AppColors.white50,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(bottom: 20),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              AppText(
                                appLocalizations.connection,
                                align: TextAlign.center,
                                size: 23,
                                weight: FontWeight.w600,
                              ),
                            ],
                          ),
                        ),

                        AppText(
                          appLocalizations.email,
                          weight: FontWeight.w600,
                          size: 14,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 6, bottom: 12),
                          child: FormBuilderTextField(
                            controller: _emailAddressController,
                            name: 'email',
                            validator: FormBuilderValidators.email(
                              errorText: appLocalizations.enterValidEmail,
                            ),
                            keyboardType: TextInputType.emailAddress,
                            textInputAction: TextInputAction.next,
                            textCapitalization: TextCapitalization.none,
                            decoration: InputDecoration(
                              hintText: appLocalizations.email,
                            ),
                          ),
                        ),

                        AppText(
                          appLocalizations.password,
                          weight: FontWeight.w600,
                          size: 14,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 6, bottom: 6),
                          child: FormBuilderTextField(
                            controller: _passwordController,
                            name: 'password',
                            validator: FormBuilderValidators.password(
                              minLength: 6,
                              errorText: appLocalizations.enterValidPassword,
                              minNumberCount: 0,
                              minSpecialCharCount: 0,
                              minLowercaseCount: 0,
                              minUppercaseCount: 0,
                            ),
                            obscureText: !isVisible,
                            keyboardType: TextInputType.visiblePassword,
                            textInputAction: TextInputAction.done,
                            textCapitalization: TextCapitalization.none,
                            decoration: InputDecoration(
                              hintText: appLocalizations.password,
                              suffixIcon: IconButton(
                                onPressed: () {
                                  setState(() {
                                    isVisible = !isVisible;
                                  });
                                },
                                icon:
                                    isVisible
                                        ? Assets.svgs.see.svg()
                                        : Assets.svgs.notSee.svg(),
                              ),
                              errorMaxLines: 3,
                            ),
                          ),
                        ),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            TextButton(
                              onPressed: () {
                                log('onPressed');
                                context.go(AppRoute.forgetPassword);
                              },
                              child: AppText(
                                appLocalizations.forgetPassword,
                                weight: FontWeight.w600,
                                size: 14,
                                color: AppColors.orange700,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ],
                        ),

                        Padding(
                          padding: EdgeInsets.only(top: 15),
                          child: AppButton(
                            onPressed: () {
                              if (_key.currentState!.validate()) {
                                FocusScope.of(context).unfocus();
                                login();
                              }
                            },
                            loading: _loading,
                            backgroundColor: AppColors.orange700,
                            child: AppText(
                              appLocalizations.connect,
                              color: AppColors.white50,
                              size: 16,
                              weight: FontWeight.w600,
                            ),
                          ),
                        ),

                        Visibility(
                          visible: Platform.isAndroid,
                          child: Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 20),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Divider(
                                        color: AppColors.black100,
                                        height: 0,
                                        endIndent: 10,
                                      ),
                                    ),
                                    AppText(
                                      appLocalizations.or,
                                      weight: FontWeight.w600,
                                      size: 14,
                                      color: AppColors.black500,
                                    ),
                                    Expanded(
                                      child: Divider(
                                        color: AppColors.black100,
                                        height: 0,
                                        indent: 10,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              AppButton(
                                onPressed: () {
                                  FocusScope.of(context).unfocus();
                                  googleAuthentication();
                                },
                                backgroundColor: AppColors.white50,
                                borderColor: AppColors.orange700,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(right: 5),
                                      child: Assets.svgs.pack.svg(),
                                    ),
                                    AppText(
                                      appLocalizations.continuousWithGoogle,
                                      color: AppColors.orange700,
                                      size: 16,
                                      weight: FontWeight.w600,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  Padding(
                    padding: EdgeInsets.only(
                      top: 30,
                      left: 2.w,
                      right: 2.w,
                      bottom: 50,
                    ),
                    child: Text.rich(
                      textAlign: TextAlign.center,
                      TextSpan(
                        children: [
                          TextSpan(text: '${appLocalizations.notHaveAccount} '),
                          TextSpan(
                            text: appLocalizations.createAccount,
                            recognizer:
                                TapGestureRecognizer()
                                  ..onTap = () {
                                    log("on Tap");
                                    context.go(AppRoute.chooseRole);
                                  },
                            style: TextStyle(
                              color: AppColors.orange700,
                              decoration: TextDecoration.underline,
                              decorationColor: AppColors.orange700,
                            ),
                          ),
                        ],
                        style: TextStyle(
                          color: AppColors.black500,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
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
