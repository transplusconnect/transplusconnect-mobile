import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/utils/app_constants.dart';
import 'package:transplusconnect/core/widgets/app_text.dart';

import '../../core/utils/app_color.dart';

class CreateOrder extends StatefulWidget {
  const CreateOrder({super.key});

  @override
  State<CreateOrder> createState() => _CreateOrderState();
}

class _CreateOrderState extends State<CreateOrder> {
  
  final int actualStep = 1; 
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child:Padding(
            padding: EdgeInsets.symmetric(horizontal: 5.w),
            child:Column(
              children: [
                SizedBox(height: 5.h,),
                Row(
                  children: [
                    GestureDetector(
                      onTap : (){
                        context.go('/');
                      },
                      child: Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                          color: AppColors.orange50,
                          borderRadius: BorderRadius.circular(25),
                          border: Border.all(color: AppColors.orange100),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Image.asset('${AppConstants.IMAGESBASE}arrow_back.png'),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 2.w,
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppText('$actualStep/4'),
                        AppText(
                          'Point de départ et destination',
                          color: AppColors.black400,
                          weight: FontWeight.w600,
                          size: 20,
                        )
                      ],
                    )
                  ],
                )
              ],
            ) ,
          )

      ),
    );
  }
}
