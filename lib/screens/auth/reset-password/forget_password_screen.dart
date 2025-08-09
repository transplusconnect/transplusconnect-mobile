
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/config/app_routes.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/widgets/app_button.dart';
import 'package:transplusconnect/core/widgets/app_text.dart';
import 'package:transplusconnect/gen/assets.gen.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';

import '../../../core/apiService/parser_result.dart';
import '../../../core/config/providers.dart';
import '../../../core/utils/loading.dart';

class ForgetPasswordScreen extends ConsumerStatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  _ForgetPasswordScreenState createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends ConsumerState<ForgetPasswordScreen> {
  final _key = GlobalKey<FormBuilderState>();
  final _emailAddressController = TextEditingController();

  bool loading = false;

  sendResetCode () async{
    setState(() {
      loading = true;
    });

    final user = ref.read(userController);
    FetchData f  = await user.forgotPassword(_emailAddressController.text.trim());

    setState(() {
      loading=false;
    });

    if(f.data !=null){
      Loading.toast(text: AppLocalizations.of(context)!.resetPasswordCodeSent, isSuccess: true);
      context.go(
        AppRoute.mailVerification,
        extra: {
          "isPasswordForget" : true,
          "email":_emailAddressController.text.trim()
        },
      );
    }else{
      Loading.toast(text: AppLocalizations.of(context)!.errorOccurred, isAlert: true);
    }
  }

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

                // Forget password Container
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
                              appLocalizations.forgetPassword,
                              size: 23,
                              align: TextAlign.center,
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
                              appLocalizations.forgetPasswordMsg,
                              align: TextAlign.center,
                              size: 16,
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
                            errorText:appLocalizations.enterValidEmail,
                          ),
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.done,
                          textCapitalization: TextCapitalization.none,
                          decoration: InputDecoration(
                            hintText: appLocalizations.email,
                          ),
                        ),
                      ),

                      Padding(
                        padding: EdgeInsets.only(top: 15),
                        child: AppButton(
                          onPressed: () {
                            if (_key.currentState!.validate()) {
                              FocusScope.of(context).unfocus();
                              sendResetCode();
                            }
                          },
                          loading: loading,
                          backgroundColor: AppColors.orange700,
                          child: AppText(
                            appLocalizations.sendMeCode,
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
