import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/config/app_routes.dart';
import 'package:transplusconnect/core/config/tracking_order_service.dart';
import 'package:transplusconnect/core/models/order_model.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/widgets/app_button.dart';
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
  OrderModel? pageOrder;
  Timer? _timer;
  Set<Marker> _marker ={};
  Set<Polyline> _polylines = {};
  String duration = "";
  GoogleMapController? _mapController;
  AddressModel? currentLocation;

  Timer? _trackingTimer;

  Future<void> _getCurrentLocation() async {

    Position? p = await MapService.getCurrentPosition();
    if(p!=null){
      List<Placemark> placeMark = await placemarkFromCoordinates(p.latitude, p.longitude);
      String placeInfo = "${placeMark[0].name} ${placeMark[0].locality} ${placeMark[0].subLocality} ${placeMark[0].street}";
      currentLocation = AddressModel(address: placeInfo, lat: p.latitude, lng: p.longitude,placeId: null);
    }

    Loading.dismiss();
  }

  Future<int> getTravelDurationEstimate() async{
    final packageLocation = AddressModel(address: pageOrder!.locations[0].departure, lat: double.parse(pageOrder!.locations[0].departureLatitude), lng: double.parse(pageOrder!.locations[0].departureLongitude) );
    final road = await MapService.drawRoad(currentLocation!, packageLocation);
    if(road!=null){
      return road["durationInSecond"];
    }else{
      return 0;
    }
  }

  void setOnRoad () async {
    final order = ref.read(orderControllerProvider);
    FetchData f = await order.setOnRoad(pageOrder!.id, await getTravelDurationEstimate());
    logd(f);
    if (f.data != null) {
      if (!mounted) return;
       ref.read(pendingOrderStateNotifierProvider.notifier).getPendingOrders();
      await ref.read(currentTransporterOrdersNotifier.notifier).transporterAssignedOrders();

      // update status in tracking order
      await TrackingOrderService().updateStatus(
        orderId: widget.order.id,
        newStatus: "on_road",
      );

      // order is accepted, start tracking
      startTracking(widget.order.id);
      if (!mounted) return;
      context.go("/");
      Loading.toast(text: AppLocalizations.of(context)!.statusUpdated, isSuccess: true);
    } else {
      if (!mounted) return;
      Loading.toast(text: AppLocalizations.of(context)!.errorOccurred,
          isAlert: true,
          isSuccess: false);
    }
  }

  void setOnDelivery () async {
    final order = ref.read(orderControllerProvider);
    FetchData f = await order.setOnDelivery(pageOrder!.id);

    if (f.data != null) {
      if (!mounted) return;
       ref.read(pendingOrderStateNotifierProvider.notifier).getPendingOrders();
      await ref.read(currentTransporterOrdersNotifier.notifier).transporterAssignedOrders();

      await TrackingOrderService().updateStatus(
        orderId: widget.order.id,
        newStatus: "on_road",
      );

      // start tracking
      startTracking(widget.order.id);
      if(!mounted) return;
      context.go("/");
      Loading.toast(text: AppLocalizations.of(context)!.statusUpdated, isSuccess: true);
    } else {
      if (!mounted) return;
      Loading.toast(text: AppLocalizations.of(context)!.errorOccurred,
          isAlert: true,
          isSuccess: false);
    }
  }

  Future<void> deliver () async {
    final order = ref.read(orderControllerProvider);
    FetchData f = await order.deliver(pageOrder!.id);

    if (f.data != null) {
       ref.read(pendingOrderStateNotifierProvider.notifier).getPendingOrders();
      await ref.read(currentTransporterOrdersNotifier.notifier).transporterAssignedOrders();

      TrackingOrderService().updateStatus(orderId: widget.order.id, newStatus: "delivered");
      if (!mounted) return;

      context.go("/");
      Loading.toast(text: AppLocalizations.of(context)!.statusUpdated, isSuccess: true);
    } else {
      if (!mounted) return;
      Loading.toast(text: AppLocalizations.of(context)!.errorOccurred,
          isAlert: true,
          isSuccess: false);
    }
  }

  void updateOrderData() async {
    late OrderModel newOrder ;
    final order = ref.read(orderControllerProvider);
    FetchData f = await order.getOrderById(pageOrder!.id);
    if (f.data != null) {
     newOrder = OrderModel.fromJson(f.data['data']);
     if (!mounted) return;
     setState(() {
       pageOrder = newOrder;
       logd("Updated data request : ${pageOrder!.id},${pageOrder!.status}");
     });
    } else {
      if (!mounted) return;
      Loading.toast(text: AppLocalizations.of(context)!.errorOccurred, isAlert: true, isSuccess: false);
    }
  }

  void mapInit () async {
    setState(() {
      loading= true;
    });
    final orderStart = AddressModel(address: pageOrder!.locations[0].departure, lat: double.parse(pageOrder!.locations[0].departureLatitude), lng: double.parse(pageOrder!.locations[0].departureLongitude) );
    final orderDestination = AddressModel(address: pageOrder!.locations[0].destination, lat: double.parse(pageOrder!.locations[0].destinationLatitude), lng: double.parse(pageOrder!.locations[0].destinationLongitude));
    final road = await MapService.drawRoad(orderStart, orderDestination);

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
        final arrivalTime = pageOrder!.createdAt.add(Duration(seconds: road["durationInSecond"]));
        duration = '${arrivalTime.hour}:${arrivalTime.minute.toString().padLeft(2,'0')}';
      });

    }else{
      if(!mounted)return;
      Loading.toast(text: AppLocalizations.of(context)!.errorOccurred, isAlert: true , isSuccess: false);
    }

  }

@override
  void initState() {
    setState(() {
      pageOrder = widget.order;
    });
    mapInit();
    _getCurrentLocation();
    _timer = Timer.periodic(Duration(seconds: 10), (timer) {
      updateOrderData();
    });
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _timer?.cancel();
    _trackingTimer?.cancel();
    _positionListener?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context,) {
    final appLocalizations = AppLocalizations.of(context)!;

    final DeliveryState status;
    if(pageOrder!.isReserved ==1 && pageOrder!.status == "pending"){
      status = DeliveryState.reservation;
    }else{
      status = DeliveryState.values.firstWhere((e)=>e.name == pageOrder!.status);
    }
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(4.0),
          child: CircularAppBarBotton(
            onTap: () {
              if(isDriver){
                ref.read(currentTransporterOrdersNotifier.notifier).transporterAssignedOrders();
              }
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
                    ? OrderDetailsBody( order: pageOrder!,)
                    : Stack(
                      children: [
                        SizedBox(
                          height: 100.h,
                          width: 100.w,
                          child: GoogleMap(
                              initialCameraPosition: CameraPosition(target: LatLng(double.parse(pageOrder!.locations[0].departureLatitude), double.parse(pageOrder!.locations[0].departureLongitude))),
                              markers: _marker,
                              polylines: _polylines,
                            onMapCreated: (controller){
                                setState(() {
                                  _mapController = controller;
                                });

                                if(isDriver && status == DeliveryState.on_road){
                                  traceRoadToDepartPoint(controller);
                                }else{
                                  updateCameraLocation(
                                    LatLng(double.parse(pageOrder!.locations[0].departureLatitude), double.parse(pageOrder!.locations[0].departureLongitude)),
                                    LatLng(double.parse(pageOrder!.locations[0].destinationLatitude), double.parse(pageOrder!.locations[0].destinationLongitude)),
                                    controller,
                                  );
                                }

                                if (status == DeliveryState.on_road || status == DeliveryState.on_delivery) {
                                  if (isDriver) {
                                    startTracking(pageOrder!.id); //
                                  } else {
                                    listenToPositionFromFirestore(pageOrder!.id); //
                                  }
                                }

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
                                minChildSize: 0.2,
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
                                              order: pageOrder!,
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
                  status == DeliveryState.on_delivery||
                  status == DeliveryState.on_road
                  ))
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 1.h),
              child: Column(
                children: [
                  Consumer(
                      builder: (context, ref, child) {

                        final userTransporter = ref.watch(userTransPorterStaterNotifier);

                        return userTransporter!.isAccountValidated ==1?SlideButton(
                          onSlideEnd: () async {
                            if(status == DeliveryState.pending) {
                              Loading.show();
                              await acceptOrder(ref, pageOrder!.id,userTransporter.id, context.mounted, context, appLocalizations);
                              Loading.dismiss();
                            } else if (status == DeliveryState.accepted) {
                              Loading.show();
                              setOnRoad();
                              Loading.dismiss();
                            } else if (status == DeliveryState.on_road) {
                              Loading.show();
                              setOnDelivery();
                              Loading.dismiss();
                            } else if (status == DeliveryState.on_delivery) {
                              Loading.show();
                              deliver();
                              Loading.dismiss();
                            }
                          },
                          title: slideTitle(context, state: status),
                        ):SizedBox();
                      }
                  ),
                ],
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
          departure: GeoPoint(double.parse(pageOrder!.locations[0].departureLatitude), double.parse(pageOrder!.locations[0].departureLongitude)),
          destination: GeoPoint(double.parse(pageOrder!.locations[0].destinationLatitude), double.parse(pageOrder!.locations[0].destinationLongitude))
      );
      
      if (!context.mounted) return;
      context.go("/");
      Loading.toast(text: appLocalization.orderAccepted, isSuccess: true);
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
        case DeliveryState.on_road:
        return appLocalizations.slideToReceive;
      case DeliveryState.on_delivery:
        return appLocalizations.slideToDelivered;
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

  traceRoadToDepartPoint(GoogleMapController mapController)async{

    // first get the departure point
    Position? p = await MapService.getCurrentPosition();
    if(p!=null){
      List<Placemark> placeMark = await placemarkFromCoordinates(p.latitude, p.longitude);
      String placeInfo = "${placeMark[0].name} ${placeMark[0].locality} ${placeMark[0].subLocality} ${placeMark[0].street}";
      AddressModel source = AddressModel(
        address: placeInfo,
        lat: p.latitude,
        lng: p.longitude,
      );
      AddressModel destination = AddressModel(
        address: pageOrder!.locations[0].departure,
        lat: double.parse(pageOrder!.locations[0].departureLatitude),
        lng: double.parse(pageOrder!.locations[0].departureLongitude),
      );
      drawRoadMap(source,destination, mapController);
      updateCameraLocation(LatLng(source.lat, source.lng), LatLng(destination.lat, destination.lng), mapController);
    }

  }

  drawRoadMap(
      AddressModel source,
      AddressModel destination,
      GoogleMapController? mapController,
      ) async {

    logd(AppLocalizations.of(context)!.logStepArrived);
    final response = await MapService.drawRoad(source, destination);

    if(response != null) {

      logd("${response["distance"]}");

      setState(() {

        _marker.add(Marker(markerId: MarkerId("point_actuel"), position: LatLng(source.lat, source.lng)));
        _polylines.add(Polyline(
          polylineId: PolylineId('oon_roard_route'),
          points: response["points"],
          color: Colors.purple,
          width: 3,
        ),);
      });

      updateCameraLocation(LatLng(source.lat, source.lng), LatLng(destination.lat, destination.lng), _mapController);

    }

  }



  void startTracking(String orderId) {
    _trackingTimer = Timer.periodic(Duration(seconds: 10), (timer) async {
      final pos = await MapService.getCurrentPosition();

      if(pos!=null){
        final newPoint = GeoPoint(pos.latitude, pos.longitude);

        // 🔸 Envoie vers Firestore
        await TrackingOrderService().updatePosition(
          orderId: orderId,
          newPosition: newPoint,
        );

        // 🔸 Met à jour localement la carte
        setState(() {
          _marker.removeWhere((m) => m.markerId.value == 'transporter');
          _marker.add(
            Marker(
              markerId: MarkerId('transporter'),
              position: LatLng(newPoint.latitude, newPoint.longitude),
              icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
            ),
          );


        });
        _mapController?.animateCamera(
          CameraUpdate.newLatLng(
            LatLng(newPoint.latitude, newPoint.longitude),
          ),
        );
      }
    });
  }


  StreamSubscription<DocumentSnapshot>? _positionListener;

  void listenToPositionFromFirestore(String orderId) {
    _positionListener = FirebaseFirestore.instance
        .collection('tracking_orders')
        .doc(orderId)
        .snapshots()
        .listen((doc) {
      if (!doc.exists) return;
      final data = doc.data()!;
      final GeoPoint? position = data['current_position'];

      if (position != null) {
        final latLng = LatLng(position.latitude, position.longitude);

        setState(() {
          _marker.removeWhere((m) => m.markerId.value == 'transporter');
          _marker.add(
            Marker(
              markerId: MarkerId('transporter'),
              position: latLng,
              icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure),
            ),
          );
          _mapController?.animateCamera(CameraUpdate.newLatLng(latLng));
        });
      }
    });

  }




}
