import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/config/app_routes.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/widgets/app_text.dart';
import 'package:transplusconnect/core/widgets/circula_app_bar_botton.dart';
import 'package:transplusconnect/gen/assets.gen.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';

class PaymentPage extends StatelessWidget {
  const PaymentPage({super.key});

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(4.0),
          child: CircularAppBarBotton(
            onTap: () {
              context.go(AppRoute.startUpView);
            },
          ),
        ),
        title: Text(
          appLocalizations.paymentMethod,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColors.black400,
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 2.w),
          child: Column(
            children: [
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Assets.svgs.carIcon.svg(),
                title: AppText(
                  appLocalizations.paymentMethod,
                  size: 16,
                  weight: FontWeight.w600,
                ),
                trailing: Assets.svgs.arrowRight.svg(
                  colorFilter: ColorFilter.mode(
                    AppColors.orange700,
                    BlendMode.srcIn,
                  ),
                ),
              ),

              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(Icons.privacy_tip_outlined),
                title: AppText(
                  appLocalizations.paymentMethod,
                  size: 16,
                  weight: FontWeight.w600,
                ),
                trailing: Assets.svgs.arrowRight.svg(
                  colorFilter: ColorFilter.mode(
                    AppColors.orange700,
                    BlendMode.srcIn,
                  ),
                ),
              ),

              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Assets.svgs.facture.svg(),
                title: AppText(
                  appLocalizations.facturesGet,
                  size: 16,
                  weight: FontWeight.w600,
                ),
                trailing: Assets.svgs.arrowRight.svg(
                  colorFilter: ColorFilter.mode(
                    AppColors.orange700,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
