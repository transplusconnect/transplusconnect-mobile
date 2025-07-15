import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/config/app_routes.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/widgets/app_button.dart';
import 'package:transplusconnect/core/widgets/app_text.dart';
import 'package:transplusconnect/core/widgets/container_linear_gradient_widget.dart';
import 'package:transplusconnect/gen/assets.gen.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';

class MailVerificationSucessfullScreen extends StatelessWidget {
  const MailVerificationSucessfullScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    return Scaffold(
      body: ContainerLinearGradientWidget(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                backgroundImage: Assets.images.placeholder.provider(),
                radius: 75,
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  vertical: 25,
                ).copyWith(bottom: 15),
                child: AppText(
                  appLocalizations.emailVerifSuccessfully,
                  weight: FontWeight.w600,
                  size: 23,
                  align: TextAlign.center,
                ),
              ),
              AppText(
                appLocalizations.beginApp,
                align: TextAlign.center,
                size: 16,
              ),
              Padding(
                padding: const EdgeInsets.only(top: 50),
                child: AppButton(
                  child: AppText(
                    appLocalizations.continuous,
                    weight: FontWeight.w600,
                    size: 16,
                    color: AppColors.white50,
                  ),
                  onPressed: () {
                    context.go(AppRoute.startUpView);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
