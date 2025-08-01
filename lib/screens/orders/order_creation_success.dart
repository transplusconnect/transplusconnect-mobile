import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/utils/app_constants.dart';
import 'package:transplusconnect/core/widgets/app_button.dart';
import 'package:transplusconnect/core/widgets/app_text.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';

import '../../core/utils/app_color.dart';

class SuccessfulOrderCreation extends StatefulWidget {
  final Map<String,dynamic> data;
  const SuccessfulOrderCreation({super.key, required this.data});

  @override
  State<SuccessfulOrderCreation> createState() => _SuccessfulOrderCreationState();
}

class _SuccessfulOrderCreationState extends State<SuccessfulOrderCreation> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 5.w),
          child: Column(
            children: [
              SizedBox(height: 15.h,),
              SizedBox(
                width: 100.w,
                child: Center(
                  child: Image.asset(
                    '${AppConstants.IMAGESBASE}check_mark.gif',
                    height: 150,
                    width: 150,
                  ),
                ),
              ),
              SizedBox(height: 5.h,),
              AppText(AppLocalizations.of(context)!.orderCreatedSuccessfully, weight: FontWeight.w600, size: 20,),
              SizedBox(height:3.h),
              AppText(
                AppLocalizations.of(context)!.orderProcessed,
                weight: FontWeight.w400,
                size: 16,
                align: TextAlign.center,
              ),
              SizedBox(height: 8.h,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: 36,
                    width: 36,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      color: AppColors.orange700,
                    ),
                    child: Image.asset('${AppConstants.IMAGESBASE}package_white.png'),
                  ),
                  SizedBox( width: 2.w,),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      AppText(
                        AppLocalizations.of(context)!.deliveryId,
                        weight: FontWeight.w400,
                        size: 11,
                      ),
                      AppText(widget.data["order_code"],
                        weight: FontWeight.w600,
                        size: 16,
                      ),
                    ],
                  ),
                ],
              ),
             // SizedBox(height: 3.h,),
             // AppText(AppLocalizations.of(context)!.followOrder, weight: FontWeight.w600, color: AppColors.orange700, size: 16, decoration: TextDecoration.underline,),
              SizedBox(height: 6.h,),
              AppButton(
                onPressed: () {
                  setState(() {
                    // TODO : Process payment
                    context.go('/');
                  });
                },
                backgroundColor: AppColors.orange700,
              shadow: false,
              child: AppText(AppLocalizations.of(context)!.goHome,
                color: Colors.white,
                weight: FontWeight.w600,
                size: 16,
              )
              ),
            ],
          ),
        ),
      ),
    );
  }
}
