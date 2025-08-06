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
import 'package:transplusconnect/core/config/providers.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/utils/app_constants.dart';
import 'package:transplusconnect/core/utils/loading.dart';
import 'package:transplusconnect/core/utils/storage_manager.dart';
import 'package:transplusconnect/core/widgets/app_button.dart';
import 'package:transplusconnect/core/widgets/app_text.dart';
import 'package:transplusconnect/gen/assets.gen.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';

import '../../core/models/user_model.dart';
import '../role-choosing/choose_role.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {




  bool isVisible = false;
  final _key = GlobalKey<FormBuilderState>();
  final _firstnameController = TextEditingController();
  final _lastnameController = TextEditingController();
  final _emailAddressController = TextEditingController();
  final _phoneNumberController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _loading = false;

  register () async {
    setState(() {
      _loading = true;
    });

    final user = ref.read(userController);
    FetchData f = await user.register(_firstnameController.text.trim(), _lastnameController.text.trim(), _emailAddressController.text.trim(), _passwordController.text.trim(), _phoneNumberController.text.trim());

    setState(() {
      _loading = false;
    });

    if(f.data !=null){
      if(!mounted) return;
      Loading.toast(text: AppLocalizations.of(context)!.sentVerificationMail, isSuccess: true);
      context.go(AppRoute.mailVerification, extra:{"isPasswordForget":false, "email":_emailAddressController.text.trim()});
    }else{
      if(!mounted) return;

      Loading.toast(text: AppLocalizations.of(context)!.registerFailed, isAlert: true);
    }
  }

  googleAuthentication () async {

    try{
      final user = ref.read(userController);
      FetchData f = await user.signInWithGoogle();

      if(f.data !=null){
        String? idToken = await f.data.user!.getIdToken();
        if(context.mounted && idToken != null){
          Loading.show();
          FetchData fSocialRegister =  await ref.read(userController).socialRegister(idToken);
          Loading.dismiss();
          if(fSocialRegister.data!=null){
            StorageManager.saveStringValue(AppConstants.ACCESSTOKEN, fSocialRegister.data["access_token"]);
            StorageManager.saveStringValue(AppConstants.USERID, fSocialRegister.data["user"]["id"]);
            UserModel userModel = UserModel.fromJson(fSocialRegister.data['user']);


            await ref.read(userStateNotifier.notifier).initState(userModel);
            if (userModel.role == 'Driver') {
              setState(() {
                isDriver = true;
              });
            }

            if (!mounted) return;
            Loading.toast(
              text: AppLocalizations.of(context)!.loggedIn,
              isSuccess: true,
            );

            if (isDriver) {
              if(userModel.isDocumentsSent == 1){
                context.go(AppRoute.startUpView);
              }else{
                context.go(AppRoute.driverAuthBegin, extra: f.data);
              }
            } else {
              context.go(AppRoute.startUpView);
            }
          }else if(fSocialRegister.error == "already-used"){
            Loading.toast(text: AppLocalizations.of(context)!.emailAlreadyUsed);
          }else{
            if (!mounted) return;
            Loading.toast(text: AppLocalizations.of(context)!.registerFailed, isAlert: true);
          }
        }else{
          if (!mounted) return;
          Loading.toast(text: AppLocalizations.of(context)!.registerFailed, isAlert: true);
        }
      } else if (f.error == "already-used" ){
        if (!mounted) return;
        Loading.toast(text: AppLocalizations.of(context)!.emailAlreadyUsed);
      }else{
        if (!mounted) return;
        Loading.toast(text: AppLocalizations.of(context)!.registerFailed, isAlert: true);
      }
    } catch (e) {
      print("Error during Google authentication: $e");
      if (!mounted) return;
      Loading.toast(text: AppLocalizations.of(context)!.registerFailed, isAlert: true);
    }
  }



  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;

    return Scaffold(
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
          child: FormBuilder(
            key: _key,
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 1.h, bottom: 5),
                  child: Assets.icons.logoOrange.image(
                    height: 100,
                    width: 100,
                  ),
                ),
          
                // Register Container
                Expanded(
                  child: SingleChildScrollView(
                    child: Container(
                      margin: EdgeInsets.symmetric(horizontal: 2.w),
                      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      width: 100.w,
                      decoration: BoxDecoration(
                        color: AppColors.white50,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                AppText(
                                  appLocalizations.userAccountCreation,
                                  size: 23,
                                  align: TextAlign.center,
                                  weight: FontWeight.w600,
                                ),
                              ],
                            ),
                          ),
                              
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    AppText(
                                      appLocalizations.name,
                                      weight: FontWeight.w600,
                                      size: 14,
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(
                                        top: 5,
                                        bottom: 8,
                                      ),
                                      child: FormBuilderTextField(
                                        controller: _lastnameController,
                                        name: 'name',
                                        validator: FormBuilderValidators.lastName(
                                          regex: RegExp(r"^[A-Za-zÀ-ÿ\-'\s]+$"),
                                          errorText:appLocalizations.required,
                                        ),
                                        keyboardType: TextInputType.name,
                                        textInputAction: TextInputAction.next,
                                        textCapitalization:
                                            TextCapitalization.words,
                                        decoration: InputDecoration(
                                          hintText: appLocalizations.name,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              
                              SizedBox(width: 20),
                              
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    AppText(
                                      appLocalizations.firstNameS,
                                      weight: FontWeight.w600,
                                      size: 14,
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(
                                        top: 5,
                                        bottom: 8,
                                      ),
                                      child: FormBuilderTextField(
                                        controller: _firstnameController,
                                        name: 'firstNameS',
                                        validator: FormBuilderValidators.required(
                                          errorText: appLocalizations.required,
                                        ),
                                        keyboardType: TextInputType.name,
                                        textInputAction: TextInputAction.next,
                                        textCapitalization:
                                            TextCapitalization.words,
                                        decoration: InputDecoration(
                                          hintText: appLocalizations.firstNameS,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                              
                          AppText(
                            appLocalizations.email,
                            weight: FontWeight.w600,
                            size: 14,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 5, bottom: 8),
                            child: FormBuilderTextField(
                              controller: _emailAddressController,
                              name: 'email',
                              validator: FormBuilderValidators.email(
                                errorText: AppLocalizations.of(context)!.enterValidEmail,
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
                            appLocalizations.phone,
                            weight: FontWeight.w600,
                            size: 14,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 5, bottom: 8),
                            child: FormBuilderTextField(
                              controller: _phoneNumberController,
                              name: 'phone',
                              validator: FormBuilderValidators.phoneNumber(
                                errorText: appLocalizations.enterValidPhone,
                              ),
                              keyboardType: TextInputType.phone,
                              textInputAction: TextInputAction.next,
                              textCapitalization: TextCapitalization.words,
                              decoration: InputDecoration(
                                hintText: appLocalizations.phoneNumber,
                              ),
                            ),
                          ),
                              
                          AppText(
                            appLocalizations.password,
                            weight: FontWeight.w600,
                            size: 14,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 5, bottom: 15),
                            child: FormBuilderTextField(
                              controller: _passwordController,
                              name: 'password',
                              validator: FormBuilderValidators.password(
                                  minLength: 6,
                                  errorText: AppLocalizations.of(context)!.enterValidPassword
                              ),
                              obscureText: !isVisible,
                              keyboardType: TextInputType.visiblePassword,
                              textInputAction: TextInputAction.done,
                              textCapitalization: TextCapitalization.none,
                              decoration: InputDecoration(
                                hintText: appLocalizations.password,
                                errorMaxLines: 3,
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
                              ),
                            ),
                          ),
                              
                          AppButton(
                            onPressed: () {
                              if (_key.currentState!.validate()) {
                                FocusScope.of(context).unfocus();
                                register();
                              }
                            },
                            loading: _loading,
                            backgroundColor: AppColors.orange700,
                            child: AppText(
                              appLocalizations.createMyAccount,
                              color: AppColors.white50,
                              size: 16,
                              weight: FontWeight.w600,
                            ),
                          ),
                              
                          Visibility(
                            // check platform
                            visible: Platform.isAndroid,
                            child: Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 10),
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
                  ),
                ),

                // already have account section

                Visibility(
                  visible: !(MediaQuery.of(context).viewInsets.bottom>0),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 15),
                        child: Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(text: '${appLocalizations.alreadyAccount} '),
                              TextSpan(
                                text: appLocalizations.login,
                                recognizer:
                                TapGestureRecognizer()
                                  ..onTap = () {
                                    log("on Tap");
                                    context.go(AppRoute.login);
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

                      Padding(
                        padding: const EdgeInsets.only(top: 10, bottom: 10),
                        child: Text.rich(
                          textAlign: TextAlign.center,
                          TextSpan(
                            children: [
                              TextSpan(text: '${appLocalizations.termPart1} '),
                              TextSpan(
                                text: appLocalizations.usingTermes,
                                recognizer:
                                TapGestureRecognizer()
                                  ..onTap = () {
                                    context.go(AppRoute.termsAndConditionsFromRegister);
                                  },
                                style: TextStyle(
                                  color: AppColors.orange700,
                                  decoration: TextDecoration.underline,
                                  decorationColor: AppColors.orange700,
                                ),
                              ),
                              TextSpan(text: ' ${appLocalizations.and} '),
                              TextSpan(
                                text: appLocalizations.privacyPolicy,
                                recognizer:
                                TapGestureRecognizer()
                                  ..onTap = () {
                                    context.go(AppRoute.privacyPolicyFromRegister);
                                  },
                                style: TextStyle(
                                  color: AppColors.orange700,
                                  decoration: TextDecoration.underline,
                                  decorationColor: AppColors.orange700,
                                ),
                              ),

                              TextSpan(text: ' ${appLocalizations.termPart2}'),
                            ],
                            style: TextStyle(
                              color: AppColors.black300,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                )

              ],
            ),
          ),
        ),
      ),
    );
  }
}
