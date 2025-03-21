import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/config/app_routes.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/widgets/app_button.dart';
import 'package:transplusconnect/core/widgets/app_text.dart';
import 'package:transplusconnect/gen/assets.gen.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _key = GlobalKey<FormBuilderState>();
  bool isVisible = false;
  bool isConfirmVisible = false;

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;

    return Scaffold(
      body: Container(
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
                  child: Assets.icons.logoOrange.image(height: 100, width: 100),
                ),

                // Reset password Container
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
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            AppText(
                              appLocalizations.changingPassword,
                              align: TextAlign.center,
                              size: 23,
                              weight: FontWeight.w600,
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 20),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            AppText(
                              appLocalizations.changingPasswordMsg,
                              align: TextAlign.center,
                              size: 16,
                            ),
                          ],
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
                          name: 'password',
                          validator: FormBuilderValidators.password(),
                          obscureText: !isVisible,
                          keyboardType: TextInputType.visiblePassword,
                          textInputAction: TextInputAction.next,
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
                          ),
                        ),
                      ),

                      AppText(
                        appLocalizations.confirmPassword,
                        weight: FontWeight.w600,
                        size: 14,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 6, bottom: 30),
                        child: FormBuilderTextField(
                          name: 'confPassword',
                          validator: FormBuilderValidators.password(),
                          obscureText: !isConfirmVisible,
                          keyboardType: TextInputType.visiblePassword,
                          textInputAction: TextInputAction.done,
                          textCapitalization: TextCapitalization.none,
                          decoration: InputDecoration(
                            hintText: appLocalizations.password,
                            suffixIcon: IconButton(
                              onPressed: () {
                                setState(() {
                                  isConfirmVisible = !isConfirmVisible;
                                });
                              },
                              icon:
                                  isConfirmVisible
                                      ? Assets.svgs.see.svg()
                                      : Assets.svgs.notSee.svg(),
                            ),
                          ),
                        ),
                      ),

                      Padding(
                        padding: EdgeInsets.only(top: 15),
                        child: AppButton(
                          onPressed: () {
                            if (_key.currentState!.validate()) {
                              log("onPressed");
                              context.go(AppRoute.login);
                            }
                          },
                          backgroundColor: AppColors.orange700,
                          child: AppText(
                            appLocalizations.createPassword,
                            color: AppColors.white50,
                            size: 16,
                            weight: FontWeight.w600,
                          ),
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
    );
  }
}
