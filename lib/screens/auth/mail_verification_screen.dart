import 'dart:developer';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/config/app_routes.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/widgets/app_button.dart';
import 'package:transplusconnect/core/widgets/app_text.dart';
import 'package:transplusconnect/core/widgets/container_linear_gradient_widget.dart';
import 'package:transplusconnect/gen/assets.gen.dart';
import 'package:transplusconnect/gen/fonts.gen.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';

class MailVerificationScreen extends StatelessWidget {
  const MailVerificationScreen({super.key, this.isPasswordForget = false});
  final bool isPasswordForget;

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
                              text: 'be******@gmail.com',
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

                    Text.rich(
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
                                    log("on Tap");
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

                    Padding(
                      padding: const EdgeInsets.only(top: 50),
                      child: AppButton(
                        child: AppText(
                          appLocalizations.verifCode,
                          weight: FontWeight.w600,
                          size: 16,
                          color: AppColors.white50,
                        ),
                        onPressed: () {
                          if (isPasswordForget) {
                            context.go(AppRoute.resetPassword);
                          } else {
                            context.go(AppRoute.mailVerificationSuccess);
                          }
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
