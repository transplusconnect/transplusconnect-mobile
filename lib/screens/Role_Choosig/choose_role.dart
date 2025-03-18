import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/widgets/app_text.dart';

class ChooseRoleScreen extends StatefulWidget {
  const ChooseRoleScreen({super.key});

  @override
  State<ChooseRoleScreen> createState() => _ChooseRoleScreenState();
}

class _ChooseRoleScreenState extends State<ChooseRoleScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: 100.h,
        width: 100.w,

        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppColors.white200,
                Color(0xffFFF1E6)
              ]
          )
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 5.w,vertical: 4.h),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Image.asset("assets/icons/Logo_orange.png",height: 100,width: 100,),
                SizedBox(
                  height: 150,
                  width: double.maxFinite,
                  child: Stack(
                    children: [
                      Container(
                        height: 150,
                        width: 150,
                        margin: EdgeInsets.only(left: 5.w),
                        decoration: BoxDecoration(
                          border:Border.all(width: 6,color: Color(0xffFFBFeA)),
                          borderRadius: BorderRadius.circular(100)
                        ),
                      ),
                      Positioned(
                        left: 40.w,
                        //right: ,
                        child: Container(
                          height: 150,
                          width: 150,
                          decoration: BoxDecoration(
                              border:Border.all(width: 6,color: Color(0xffFFBF8A)),
                              borderRadius: BorderRadius.circular(100)
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                
                SizedBox(
                  height: 278,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      AppText("Sélectionnez votre rôle",weight: FontWeight.bold,),
                      SizedBox(height: 5,),
                      Container(
                       // height:96 ,
                        width: double.maxFinite,
                        padding: EdgeInsets.symmetric(horizontal: 2.w,vertical: 1.h),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: AppColors.white50,
                          border: Border.all(width: 1,color: AppColors.orange100),
                          boxShadow: [
                            BoxShadow(
                              blurRadius:12,
                              spreadRadius: 0,
                              color: const Color(0xffB55200).withAlpha(1),
                              offset: Offset(4, 4)
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Container(
                              height: 60,
                              width: 60,
                              decoration: BoxDecoration(
                                color: Colors.grey.withOpacity(0.3),
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            SizedBox(width: 2.w,),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  AppText("Client",color: AppColors.orange700,weight: FontWeight.bold,),
                                  AppText("Particuliers ou entreprises souhaitant déplacer des marchandises.",size: 15,)
                                ],
                              ),
                            ),
                            SizedBox(
                              height: 16,
                              width: 16,
                              child: IconButton(
                                style: IconButton.styleFrom(
                                  padding: EdgeInsets.zero
                                ),
                                  onPressed: (){},
                                  icon: Icon(Icons.arrow_forward_ios_sharp,color: AppColors.orange700,)
                              ),
                            )
                          ],
                        ),
                      ),
                      Container(
                        // height:96 ,
                        width: double.maxFinite,
                        padding: EdgeInsets.symmetric(horizontal: 2.w,vertical: 1.h),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: AppColors.white50,
                          border: Border.all(width: 1,color: AppColors.orange100),
                          boxShadow: [
                            BoxShadow(
                                blurRadius:12,
                                spreadRadius: 0,
                                color: const Color(0xffB55200).withAlpha(1),
                                offset: Offset(4, 4)
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Container(
                              height: 60,
                              width: 60,
                              decoration: BoxDecoration(
                                color: Colors.grey.withOpacity(0.3),
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            SizedBox(width: 2.w,),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  AppText("Conducteurs",color: AppColors.orange700,weight: FontWeight.bold,),
                                  AppText("Propriétaires de camions utilitaires (indépendants ou affiliés).",size: 15,)
                                ],
                              ),
                            ),
                            SizedBox(
                              height: 16,
                              width: 16,
                              child: IconButton(
                                  style: IconButton.styleFrom(
                                      padding: EdgeInsets.zero
                                  ),
                                  onPressed: (){},
                                  icon: Icon(Icons.arrow_forward_ios_sharp,color: AppColors.orange700,)
                              ),
                            )
                          ],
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
