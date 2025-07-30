import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/apiService/parser_result.dart';
import 'package:transplusconnect/core/config/app_routes.dart';
import 'package:transplusconnect/core/config/providers.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/utils/app_func.dart';
import 'package:transplusconnect/core/widgets/app_button.dart';
import 'package:transplusconnect/core/widgets/app_text.dart';
import 'package:transplusconnect/core/widgets/container_linear_gradient_widget.dart';
import 'package:transplusconnect/gen/assets.gen.dart';
import 'package:transplusconnect/gen/fonts.gen.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';
import 'package:transplusconnect/screens/role-choosing/choose_role.dart';

import '../../core/models/user_model.dart';
import '../../core/utils/app_constants.dart';
import '../../core/utils/loading.dart';
import '../../core/utils/storage_manager.dart';

class MailVerificationScreen extends ConsumerStatefulWidget {
  final Map<String, dynamic> params;

  const MailVerificationScreen({super.key, required this.params});

  @override
  _MailVerificationScreenState createState() => _MailVerificationScreenState();
}

class _MailVerificationScreenState
    extends ConsumerState<MailVerificationScreen> {
  final _verificationCodeController = TextEditingController();
  bool loading = false;

  String maskUserMail() {
    List<String> parts = (widget.params['email'] as String).split('@');
    String name = parts[0];
    String maskedMail =
        name.length > 2
            ? '${name.substring(0, 2)}${'*' * (name.length - 2)}@${parts[1]}'
            : '***@${parts[1]}';
    return maskedMail;
  }

  verifyEmail() async {
    if (!(widget.params['isPasswordForget'] ?? false)) {
      setState(() {
        loading = true;
      });
      final user = ref.read(userController);
      FetchData f = await user.verifyEmail(
        widget.params["email"],
        _verificationCodeController.text.trim(),
      );

      setState(() {
        loading = false;
      });

      logd(f.error);
      if (f.data != null) {
        UserModel userModel = UserModel.fromJson(f.data['user']);
        StorageManager.saveStringValue(
          AppConstants.ACCESSTOKEN,
          f.data['token'],
        );

        StorageManager.saveStringValue(AppConstants.USERID, userModel.id);
        await ref.read(userStateNotifier.notifier).initState(userModel);
        if (userModel.role == 'Driver') {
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
            context.go(AppRoute.startUpView);
          }else{
            context.go(AppRoute.driverAuthBegin, extra: f.data);
          }
        } else {
          context.go(AppRoute.startUpView);
        }
        /*if (!(widget.params["isPasswordForget"] ?? false)) {
          context.go(AppRoute.mailVerificationSuccess);
        }*/
      } else if (f.error == "invalid_code") {
        if (!mounted) return;
        Loading.toast(
          text: AppLocalizations.of(context)!.invalidCode,
          isAlert: false,
        );
      } else {
        if (!mounted) return;
        Loading.toast(
          text: AppLocalizations.of(context)!.verificationFailed,
          isAlert: true,
        );
      }
    } else {
      context.go(
        AppRoute.resetPassword,
        extra: {
          "code": _verificationCodeController.text.trim(),
          "email": widget.params["email"],
        },
      );
    }
  }

  resendVerificationEmail() async {
    final user = ref.read(userController);
    FetchData f = await user.resendVerificationCode(widget.params["email"]);

    if (f.data != null) {
      Loading.toast(text: AppLocalizations.of(context)!.emailSent, isSuccess: true);
    } else {
      if (!mounted) return;
      Loading.toast(
        text: AppLocalizations.of(context)!.errorOccurred,
        isAlert: true,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;

    return Scaffold(
      body: ContainerLinearGradientWidget(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.only(top: 4.h, bottom: 3.h),
                child: Assets.icons.logoOrange.image(height: 100, width: 100),
              ),

              Container(
                margin: EdgeInsets.symmetric(horizontal: 2.w),
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 24),
                width: 100.w,
                decoration: BoxDecoration(
                  color: AppColors.white50,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: AppText(
                        appLocalizations.verifYourMails,
                        size: 23,
                        weight: FontWeight.w600,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 20),
                      child: Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(text: '${appLocalizations.codeSend} '),
                            TextSpan(
                              text: maskUserMail(),
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: FontFamily.figtree,
                          color: AppColors.black500,
                          fontWeight: FontWeight.w400,
                          fontSize: 16,
                        ),
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      child: PinCodeTextField(
                        controller: _verificationCodeController,
                        appContext: context,
                        length: 5,
                        animationType: AnimationType.fade,
                        keyboardType: TextInputType.number,
                        pinTheme: PinTheme(
                          shape: PinCodeFieldShape.box,
                          borderRadius: BorderRadius.circular(12),
                          borderWidth: 1.5,
                          fieldHeight: 50,
                          fieldWidth: 45,
                          activeFillColor: AppColors.orange50,
                          selectedFillColor: AppColors.orange50,
                          inactiveFillColor: Colors.transparent,
                          inactiveColor: AppColors.orange700,
                          selectedColor: AppColors.orange700,
                          activeColor: AppColors.orange700,
                        ),
                        hintCharacter: "-",
                        cursorColor: AppColors.orange700,
                        textStyle: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                        animationDuration: const Duration(milliseconds: 300),
                        backgroundColor: Colors.transparent,
                        enableActiveFill: true,
                      ),
                    ),

                    Visibility(
                      visible: !(widget.params["isPasswordForget"] ?? false),
                      child: Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: '${appLocalizations.codeNotReceive}\n',
                            ),
                            TextSpan(
                              text: appLocalizations.resend,
                              recognizer:
                                  TapGestureRecognizer()
                                    ..onTap = () {
                                      resendVerificationEmail();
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
                        textAlign: TextAlign.center,
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.only(top: 50),
                      child: AppButton(
                        loading: loading,
                        child: AppText(
                          appLocalizations.verifCode,
                          weight: FontWeight.w600,
                          size: 16,
                          color: AppColors.white50,
                        ),
                        onPressed: () {
                          verifyEmail();
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
