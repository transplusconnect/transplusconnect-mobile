import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/utils/loading.dart';


import 'package:transplusconnect/l10n/app_localizations.dart';
import '../../../core/models/promotion_model.dart';
import '../../../core/utils/app_color.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text.dart';
import '../../../gen/assets.gen.dart';

class PromotionCard extends StatefulWidget {
  const PromotionCard({super.key,required this.promotion});
  final Promotion promotion;

  @override
  State<PromotionCard> createState() => _PromotionCardState();
}

class _PromotionCardState extends State<PromotionCard> {

  void promoCodeDialog() async {
    showDialog(context: context, builder: (context)=>AlertDialog(
      title: AppText(AppLocalizations.of(context)!.copyPromoCode),
      content: SizedBox(
        height: 10.h,
        child: Column(
          children: [
            Container(height: 50,
              width: 70.w,
              margin: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.white50,
                border: Border.all(color: AppColors.orange600),
                borderRadius: BorderRadius.circular(8)
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  AppText(widget.promotion.code,),
                  IconButton(
                    icon: Icon(Icons.copy),
                    onPressed: () async {
                      await Clipboard.setData(ClipboardData(text: widget.promotion.code));
                      if(!mounted) return;
                      Loading.toast(text: AppLocalizations.of(context)!.promoCodeCopied , isSuccess: true);
                    },
                  ),
                ],
              )
            )
          ],
        ),
      ),
      actions: [
        AppButton(onPressed: (){
          Navigator.pop(context);
        },
          title: AppLocalizations.of(context)!.close,
        )
      ],

    ));
  }
  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    return Container(
      height: 150,
      margin: EdgeInsets.only(top: 10, bottom: 40),
      decoration: BoxDecoration(
        color: AppColors.white50,
        border: Border.all(color: AppColors.black50),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 8,
                vertical: 12,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    appLocalizations.appSlogan,
                    weight: FontWeight.w700,
                    size: 13,
                  ),

                  //
                  Padding(
                    padding: EdgeInsets.only(
                      top: 10,
                      bottom: 8,
                    ),
                    child: AppText(
                      appLocalizations.discount(widget.promotion.discount),
                      size: 9,
                    ),
                  ),

                  //
                  SizedBox(
                    height: 30,
                    width: 90,
                    child: AppButton(
                      backgroundColor: AppColors.orange700,
                      onPressed: () {
                        promoCodeDialog();
                      },
                      child: AppText(
                        appLocalizations.get,
                        color: AppColors.white50,
                        weight: FontWeight.w700,
                        size: 11,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: Assets.images.boxes.provider(),
                  fit: BoxFit.cover,
                  alignment: Alignment.centerLeft,
                ),
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

