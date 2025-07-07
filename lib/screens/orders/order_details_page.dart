import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/config/app_routes.dart';
import 'package:transplusconnect/core/config/tracking_order_service.dart';
import 'package:transplusconnect/core/models/order_model.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/widgets/circula_app_bar_botton.dart';
import 'package:transplusconnect/core/widgets/slide_widget.dart';
import 'package:transplusconnect/gen/assets.gen.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';
import 'package:transplusconnect/screens/home/widgets/delivery_widget.dart';
import 'package:transplusconnect/screens/orders/widgets/order_details_body.dart';
import 'package:transplusconnect/screens/role-choosing/choose_role.dart';

import '../../core/apiService/parser_result.dart';
import '../../core/config/providers.dart';
import '../../core/models/address_model.dart';
import '../../core/utils/app_func.dart';
import '../../core/utils/loading.dart';
import '../../core/utils/map_service.dart';

class OrderDetailsPage extends ConsumerStatefulWidget {
  const OrderDetailsPage({super.key, required this.order});


  final OrderModel order;

  @override
  ConsumerState<OrderDetailsPage> createState() => _OrderDetailsPageState();
}

class _OrderDetailsPageState extends ConsumerState<OrderDetailsPage> {

  bool loading = false;

  Set<Marker> _marker ={};
  Set<Polyline> _polylines = {};
  String duration = "";
  GoogleMapController? _mapController;

  void setOnRoad () async {
    final order = ref.read(orderControllerProvider);
    FetchData f = await order.setOnRoad(widget.order.id);

    if (f.data != null) {
      if (!mounted) return;
      Loading.toast(text: "Status mis à jour", isSuccess: true);
    } else {
      if (!mounted) return;
      Loading.toast(text: AppLocalizations.of(context)!.errorOccurred,
          isAlert: true,
          isSuccess: false);
    }
  }

  void setOnDelivery () async {
    final order = ref.read(orderControllerProvider);
    FetchData f = await order.setOnDelivery(widget.order.id);

    if (f.data != null) {
      if (!mounted) return;
      Loading.toast(text: "Status mis à jour", isSuccess: true);
    } else {
      if (!mounted) return;
      Loading.toast(text: AppLocalizations.of(context)!.errorOccurred,
          isAlert: true,
          isSuccess: false);
    }
  }

  void deliver () async {
    final order = ref.read(orderControllerProvider);
    FetchData f = await order.deliver(widget.order.id);

    if (f.data != null) {
      if (!mounted) return;
      Loading.toast(text: "Status mis à jour", isSuccess: true);
    } else {
      if (!mounted) return;
      Loading.toast(text: AppLocalizations.of(context)!.errorOccurred,
          isAlert: true,
          isSuccess: false);
    }
  }

  void mapInit () async {
    setState(() {
      loading= true;
    });
    final orderStart = AddressModel(address: widget.order.locations[0].departure, lat: double.parse(widget.order.locations[0].departureLatitude), lng: double.parse(widget.order.locations[0].departureLongitude) );
    final orderDestination = AddressModel(address: widget.order.locations[0].destination, lat: double.parse(widget.order.locations[0].destinationLatitude), lng: double.parse(widget.order.locations[0].destinationLongitude));
    final road = await MapService.drawRoad(orderStart, orderDestination);

    logd("le condtenu de $road");
    setState(() {
      loading = false;
    });
    if(road!=null){
      setState(() {
        _marker = road["markers"];
        _polylines = {}..add(
          Polyline(
            polylineId: PolylineId('route'),
            points: road["points"],
            color: AppColors.orange700,
            width: 3,
          ),
        );
        final arrivalTime = widget.order.createdAt.add(Duration(seconds: road["durationInSecond"]));
        duration = '${arrivalTime.hour}:${arrivalTime.minute.toString().padLeft(2,'0')}';
      });


      logd("le contenu de _marker $_marker _polylines ${_polylines}");
    }else{
      if(!mounted)return;

      Loading.toast(text: AppLocalizations.of(context)!.errorOccurred, isAlert: true , isSuccess: false);
    }

  }

@override
  void initState() {

    super.initState();
    mapInit();
  }

  @override
  Widget build(BuildContext context,) {
    final appLocalizations = AppLocalizations.of(context)!;

    final DeliveryState status;
    if(widget.order.isReserved ==1 && widget.order.status == "pending"){
      status = DeliveryState.reservation;
    }else{
      status = DeliveryState.values.firstWhere((e)=>e.name == widget.order.status);
    }
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(4.0),
          child: CircularAppBarBotton(
            onTap: () {
              context.go('/');
            },
          ),
        ),
        title: Text(
          appLocalizations.orderDetails,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColors.black400,
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child:
                (/*status == DeliveryState.pending ||*/
                        status == DeliveryState.accepted)
                    ? OrderDetailsBody( order: widget.order,)
                    : Stack(
                      children: [
                        Container(
                          height: 100.h,
                          width: 100.w,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: Assets.images.map.provider(),
                              fit: BoxFit.cover,
                            ),
                          ),
                          child: GoogleMap(
                              initialCameraPosition: CameraPosition(target: LatLng(double.parse(widget.order.locations[0].departureLatitude), double.parse(widget.order.locations[0].departureLongitude))),
                              markers: _marker,
                              polylines: _polylines,
                            onMapCreated: (controller){
                                setState(() {
                                  _mapController = controller;
                                });

                                updateCameraLocation(
                                  LatLng(double.parse(widget.order.locations[0].departureLatitude), double.parse(widget.order.locations[0].departureLongitude)),
                                  LatLng(double.parse(widget.order.locations[0].destinationLatitude), double.parse(widget.order.locations[0].destinationLongitude)),
                                  controller,);                      
                            },

                          ),
                        ),
                        LayoutBuilder(
                          builder:
                              (
                                context,
                                constraints,
                              ) => DraggableScrollableSheet(
                                initialChildSize: 0.5,
                                maxChildSize: 0.9,
                                minChildSize: 0.3,
                                expand: true,
                                // snap: true,
                                // snapSizes: [60 / constraints.maxHeight, 0.5],
                                builder:
                                    (
                                      context,
                                      scrollController,
                                    ) => SingleChildScrollView(
                                      controller: scrollController,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: AppColors.white50,
                                          borderRadius: BorderRadius.only(
                                            topLeft: Radius.circular(20.sp),
                                            topRight: Radius.circular(20.sp),
                                          ),
                                        ),
                                        child: Column(
                                          children: [
                                            Container(
                                              height: 4,
                                              width: 32,
                                              margin: EdgeInsets.symmetric(
                                                vertical: 15,
                                              ),
                                              decoration: BoxDecoration(
                                                color: AppColors.orange600,
                                                borderRadius:
                                                    BorderRadius.circular(100),
                                              ),
                                            ),
                                            OrderDetailsBody(
                                              order: widget.order,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                              ),
                        ),
                      ],
                    ),
          ),

          if (isDriver &&
              (status == DeliveryState.pending ||
                  status == DeliveryState.accepted ||
                  status == DeliveryState.on_delivery
                  ))
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 1.h),
              child: Consumer(
                  builder: (context, ref, child) {

                    final userTransporter = ref.watch(userTransPorterStaterNotifier);

                    return userTransporter!.isAccountValidated ==1?SlideButton(
                      onSlideEnd: () async {
                        if(status == DeliveryState.pending) {
                          Loading.show();
                          await acceptOrder(ref, widget.order.id,userTransporter.id, context.mounted, context, appLocalizations);
                          Loading.dismiss();
                        } else if (status == DeliveryState.accepted) {
                          Loading.show();
                          setOnRoad();
                          Loading.dismiss();
                          //  context.go(AppRoute.getOrder, extra: order);
                        } else if (status == DeliveryState.on_road) {
                          Loading.show();
                          setOnDelivery();
                          Loading.dismiss();
                          //   context.go(AppRoute.receiveOrder, extra: order);
                        } else if (status == DeliveryState.on_delivery) {
                          Loading.show();
                          deliver();
                          Loading.dismiss();
                          if(!context.mounted) return;
                          context.go(AppRoute.startUpView);
                          //   context.go(AppRoute.receiveOrder, extra: order);
                        }
                      },
                      title: slideTitle(context, state: status),
                    ):SizedBox();
                  }
              ),
            ),
        ],
      ),
    );


  }

  Future<void> acceptOrder (WidgetRef ref, String orderId, String transporterId, bool mounted, BuildContext context, AppLocalizations appLocalization) async {

    final order = ref.read(orderControllerProvider);
    FetchData f = await order.acceptOrder(orderId);

    logd('accept order: $f');
    if (f.data!=null){
      Loading.dismiss();
      ref.read(pendingOrderStateNotifierProvider.notifier).getPendingOrders();

      // create order on cloud firestore
      TrackingOrderService().createTrackingOrder(
          orderId: orderId,
          transporterId:transporterId,
          departure: GeoPoint(double.parse(widget.order.locations[0].departureLatitude), double.parse(widget.order.locations[0].departureLongitude)),
          destination: GeoPoint(double.parse(widget.order.locations[0].destinationLatitude), double.parse(widget.order.locations[0].destinationLongitude))
      );
      
      if (!mounted) return;
      Loading.toast(text: "Commande acceptée", isSuccess: true);
    }else{
      if (!mounted) return;
      Loading.toast(text: appLocalization.errorOccurred, isAlert: true , isSuccess: false);
    }
  }

  String slideTitle(BuildContext context, {required DeliveryState state}) {
    final appLocalizations = AppLocalizations.of(context)!;
    switch (state) {
      case DeliveryState.pending:
        return appLocalizations.slideToAccept;
      case DeliveryState.accepted:
        return appLocalizations.slideToGet;
      case DeliveryState.on_delivery:
        return appLocalizations.slideToReceive;
      default:
        return '';
    }
  }

  Future<void> updateCameraLocation(
      LatLng source,
      LatLng destination,
      GoogleMapController? mapController,
      ) async {
    if (mapController == null) return;

    LatLngBounds bounds;

    if (source.latitude > destination.latitude &&
        source.longitude > destination.longitude) {
      bounds = LatLngBounds(southwest: destination, northeast: source);
    } else if (source.longitude > destination.longitude) {
      bounds = LatLngBounds(
          southwest: LatLng(source.latitude, destination.longitude),
          northeast: LatLng(destination.latitude, source.longitude));
    } else if (source.latitude > destination.latitude) {
      bounds = LatLngBounds(
          southwest: LatLng(destination.latitude, source.longitude),
          northeast: LatLng(source.latitude, destination.longitude));
    } else {
      bounds = LatLngBounds(southwest: source, northeast: destination);
    }

    CameraUpdate cameraUpdate = CameraUpdate.newLatLngBounds(bounds, 50);

    return checkCameraLocation(cameraUpdate, mapController);
  }

  Future<void> checkCameraLocation(
      CameraUpdate cameraUpdate, GoogleMapController mapController) async {
    mapController.animateCamera(cameraUpdate);
    LatLngBounds l1 = await mapController.getVisibleRegion();
    LatLngBounds l2 = await mapController.getVisibleRegion();

    if (l1.southwest.latitude == -90 || l2.southwest.latitude == -90) {
      return checkCameraLocation(cameraUpdate, mapController);
    }
  }
}
