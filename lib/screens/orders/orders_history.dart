import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/config/app_routes.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/utils/app_constants.dart';
import 'package:transplusconnect/core/widgets/app_button.dart';
import 'package:transplusconnect/core/widgets/app_text.dart';
import 'package:transplusconnect/screens/home/widgets/delivery_widget.dart';

import '../../gen/assets.gen.dart';

class OrdersHistory extends StatefulWidget {
  const OrdersHistory({super.key});

  @override
  State<OrdersHistory> createState() => _OrdersHistoryState();
}

class _OrdersHistoryState extends State<OrdersHistory> with TickerProviderStateMixin{
  late TabController _tabController ;

  @override
  void initState() {
    // TODO: implement initState
    _tabController = TabController(length: 3, vsync: this);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 5.w),
            child: Stack(
              children: [
                Column(
                  children: [
                    SizedBox(height: 5.h,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AppText('Historique des livraisons',
                          size: 20,
                          weight: FontWeight.w600,
                          color: AppColors.black400,
                        ),
                        GestureDetector(
                          onTap : (){
                            //redirect to notification page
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
                              child: Assets.svgs.notification.svg(),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 2.h,
                    ),
                    TabBar(
                        controller: _tabController,
                        indicatorColor: AppColors.orange700,
                        indicatorSize: TabBarIndicatorSize.tab,
                        dividerColor: AppColors.orange100,
                        dividerHeight:2,
                        tabs: [Tab(text: 'Toutes',),
                          Tab(text: 'En attente',),
                          Tab(text: 'En cours',)]
                    ),
                    SizedBox(height: 2.h,),
                    Expanded(
                        child:TabBarView(
                          controller: _tabController,
                          children: [
                            SingleChildScrollView(
                              child: Column(children: [
                                DeliveryWidget(deliveryState: DeliveryState.accepted),
                                DeliveryWidget(deliveryState: DeliveryState.delivered),
                                DeliveryWidget(deliveryState: DeliveryState.inProgress),
                                DeliveryWidget(deliveryState: DeliveryState.inRoad),
                                DeliveryWidget(deliveryState: DeliveryState.pending),
                                DeliveryWidget(deliveryState: DeliveryState.receive),
                              ],),
                            ),
                            SingleChildScrollView(
                              child: Column(
                                children: [
                                  DeliveryWidget(deliveryState: DeliveryState.pending),
                                  DeliveryWidget(deliveryState: DeliveryState.pending),
                                  DeliveryWidget(deliveryState: DeliveryState.pending),
                                  DeliveryWidget(deliveryState: DeliveryState.pending),
                                  DeliveryWidget(deliveryState: DeliveryState.pending),
                                ],
                              ),
                            ),
                            SingleChildScrollView(
                              child: Column(
                                children: [
                                  DeliveryWidget(deliveryState: DeliveryState.inProgress),
                                  DeliveryWidget(deliveryState: DeliveryState.inRoad),
                                  DeliveryWidget(deliveryState: DeliveryState.delivered),
                                  DeliveryWidget(deliveryState: DeliveryState.inProgress),
                                  DeliveryWidget(deliveryState: DeliveryState.inRoad),
                                  DeliveryWidget(deliveryState: DeliveryState.delivered)
                                ],
                              ),
                            )
                          ],)
                    ),
                  ],
                ),
                Positioned(
                    bottom: 2.h,
                    right: 2.w,
                    child: ElevatedButton(
                        onPressed: () {
                          context.go(AppRoute.createOrder);
                        },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.orange700,
                        shape: CircleBorder(),

                      ),
                        child: Padding(
                            padding: EdgeInsets.all(6.w),
                            child: Image.asset('${AppConstants.IMAGESBASE}add.png'),
                        ),

                    ),
                ),
              ],
            )

          )
      ),
    );
  }
}
