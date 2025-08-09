
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/config/app_routes.dart';
import 'package:transplusconnect/core/models/address_model.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/utils/app_func.dart';
import 'package:transplusconnect/core/utils/loading.dart';
import 'package:transplusconnect/core/utils/map_service.dart';
import 'package:transplusconnect/core/widgets/app_text.dart';
import 'package:transplusconnect/gen/assets.gen.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';
import 'package:transplusconnect/screens/role-choosing/choose_role.dart';
import 'package:transplusconnect/core/models/order_model.dart';
import 'package:url_launcher/url_launcher.dart';



class DeliveryWidget extends ConsumerStatefulWidget {
  const DeliveryWidget({super.key,required this.order});
  final OrderModel order;

  @override
  ConsumerState<DeliveryWidget> createState() => _DeliveryWidgetState();
}

class _DeliveryWidgetState extends ConsumerState<DeliveryWidget> {
  bool loading = false;

  Set<Marker> _marker ={};
  Set<Polyline> _polylines = {};
  String duration = "";

  late DeliveryState status;



  void mapInit () async {
    setState(() {
      loading= true;
    });
      final orderStart = AddressModel(address: widget.order.locations[0].departure, lat: double.parse(widget.order.locations[0].departureLatitude), lng: double.parse(widget.order.locations[0].departureLongitude) );
      final orderDestination = AddressModel(address: widget.order.locations[0].destination, lat: double.parse(widget.order.locations[0].destinationLatitude), lng: double.parse(widget.order.locations[0].destinationLongitude));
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
          final arrivalTime = widget.order.createdAt.add(Duration(seconds: road["durationInSecond"]));
          duration = '${arrivalTime.hour}:${arrivalTime.minute.toString().padLeft(2,'0')}';
        });
      }else{
        if(!mounted)return;

       Loading.toast(text: AppLocalizations.of(context)!.errorOccurred, isAlert: true , isSuccess: false);
      }

  }



  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    mapInit();
    if(widget.order.isReserved ==1 && widget.order.status == "pending"){
      status = DeliveryState.reservation;
    }else{
      status = DeliveryState.values.firstWhere((e)=>e.name == widget.order.status);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.go(AppRoute.orderDetails, extra: widget.order);
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 15),
        margin: EdgeInsets.only(bottom: 20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: AppColors.white50,
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                DeliveryIDWidget(id: widget.order.code,),

                // Delivery State container
                DeliveryContainerShowState(deliveryState: widget.order.isReserved ==1 && widget.order.status == "pending"? DeliveryState.reservation: status),
              ],
            ),

            SizedBox(height: 10,),
            // Map
            if (!isDriver &&
                (status != DeliveryState.accepted &&
                    status != DeliveryState.pending))
              loading
                  ? Center(child: CircularProgressIndicator())
                  :SizedBox(
                height: 30.h,
                width: 100.w,
                child: GoogleMap(
                  initialCameraPosition: CameraPosition(
                    target: LatLng( double.parse(widget.order.locations[0].departureLatitude),double.parse(widget.order.locations[0].departureLongitude)),
                    zoom: 12,
                  ),
                  onMapCreated: (controller) {
                    updateCameraLocation(
                      LatLng(double.parse(widget.order.locations[0].departureLatitude), double.parse(widget.order.locations[0].departureLongitude)),
                      LatLng(double.parse(widget.order.locations[0].destinationLatitude), double.parse(widget.order.locations[0].destinationLongitude)),
                      controller,
                    );
                    },
                  markers: _marker,
                  polylines: _polylines,

                ),
              ),

            if (status != DeliveryState.delivered)
              loading?Center(child: CircularProgressIndicator(),):DeliveryOnComingTimeEstimation(deliveryState: status, time: widget.order.expectedDeliveryTime?? duration, deliveryRouteDurationEstimated: widget.order.estimatedTime),

            loading
                ?Center(child: CircularProgressIndicator(),)
                :DeliveryWithdrawalDepositPoints(withdrawalPoint: widget.order.locations[0].departure, depositPoint: widget.order.locations[0].destination,),

            // Transporter
            if (!isDriver && status != DeliveryState.pending && status != DeliveryState.reservation)
              DeliveryTransporterWidget(
                driverName: "${widget.order.transporterUser?.firstName ?? ""} ${widget.order.transporterUser?.lastName ?? ""}",
                phone: widget.order.transporterUser?.phoneNumber ?? "",
              ),
          ],
        ),
      ),
    );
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

enum DeliveryState {
  pending, // En attente
  accepted, // Accepté
  on_road ,// Réservation
  on_delivery, // En chemin
  delivered, // Livré
  reservation,

}

// delivery state to color
Color deliveryStateToColor(DeliveryState deliveryState) {
  switch (deliveryState) {
    case DeliveryState.pending:
      return AppColors.red500;
    case DeliveryState.on_road:
      return AppColors.brown;
    case DeliveryState.reservation:
      return AppColors.orange600;
    case DeliveryState.delivered:
      return AppColors.green500;
    case DeliveryState.accepted:
      return AppColors.indigo;
    case DeliveryState.on_delivery:
      return AppColors.orange600;
  }
}

// state to text
String deliveryStateToString(
  BuildContext context,
  DeliveryState deliveryState,
) {
  switch (deliveryState) {
    case DeliveryState.accepted:
      return AppLocalizations.of(context)!.accepted;

    case DeliveryState.delivered:
      return AppLocalizations.of(context)!.delivered;

    case DeliveryState.on_delivery:
      return AppLocalizations.of(context)!.inProgess;

    case DeliveryState.on_road:
      return AppLocalizations.of(context)!.inRoad;

    case DeliveryState.pending:
      return AppLocalizations.of(context)!.inAttent;

    case DeliveryState.reservation:
      return AppLocalizations.of(context)!.reservation;
  }
}

class DeliveryContainerShowState extends StatelessWidget {
  const DeliveryContainerShowState({super.key, required this.deliveryState});
  final DeliveryState deliveryState;
  @override
  Widget build(BuildContext context) {
    return // Delivery State container
    Container(
      height: 21,
      padding: EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: deliveryStateToColor(deliveryState),
      ),
      child: Center(
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 5),
              child: Icon(Icons.circle, color: AppColors.white50, size: 8),
            ),
            AppText(
              deliveryStateToString(context, deliveryState),
              weight: FontWeight.w700,
              size: 11,
              color: AppColors.white50,
            ),
          ],
        ),
      ),
    );
  }
}

class DeliveryIDWidget extends StatelessWidget {
  const DeliveryIDWidget({super.key, this.id='ID-000223'});
  final String id; //'ID-000223'
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Padding(
          padding: const EdgeInsets.only(right: 8),
          child: CircleAvatar(
            backgroundColor: AppColors.orange700,
            radius: 18,
            child: Assets.svgs.packWhite.svg(),
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppText(
              AppLocalizations.of(context)!.id,
              weight: FontWeight.w400,
              size: 11,
            ),
            AppText(id, weight: FontWeight.w600, size: 16),
          ],
        ),
      ],
    );
  }
}

class DeliveryOnComingTimeEstimation extends StatelessWidget {
  const DeliveryOnComingTimeEstimation({
    super.key,
    required this.deliveryState, required this.time, required this.deliveryRouteDurationEstimated,
  });
  final String time;
  final DeliveryState deliveryState;
  final int deliveryRouteDurationEstimated;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: deliveryState == DeliveryState.accepted || deliveryState == DeliveryState.pending || deliveryState == DeliveryState.reservation?Column(
        children: [


          AppText(
            AppLocalizations.of(context)!.deliveryRouteEstimated,
            weight: FontWeight.w600,
            size: 16,
          ),
          AppText(
            convertTime(deliveryRouteDurationEstimated),
            weight: FontWeight.w700,
            size: 30,
          ),
        ],
      ):Column(
        children: [
          AppText(
            AppLocalizations.of(context)!.estimatedOncomingHour,
            weight: FontWeight.w600,
            size: 16,
          ),
          AppText(
            time,
            weight: FontWeight.w700,
            size: 41,
          ),
        ],
      ),
    );
  }
}

class DeliveryWithdrawalDepositPoints extends StatelessWidget {
  const DeliveryWithdrawalDepositPoints({
    super.key,
    this.withdrawalPoint = "Angers,France" ,
    this.depositPoint = "Poitiers,France"
  });
  final String withdrawalPoint;
  final String depositPoint;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  AppLocalizations.of(context)!.withdrawalPoint,
                  weight: FontWeight.w400,
                  size: 11,
                ),
                AppText(withdrawalPoint, weight: FontWeight.w600, size: 14),
              ],
            ),
          ),

          Container(
            height: 36,
            width: 36,
            padding: EdgeInsets.all(9),
            margin: EdgeInsets.symmetric(horizontal: 2.w),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.black100),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Assets.svgs.arrowRight.svg(),
          ),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  AppLocalizations.of(context)!.depositPoint,
                  weight: FontWeight.w400,
                  size: 11,
                ),
                AppText(depositPoint, weight: FontWeight.w600, size: 14),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class DeliveryTransporterWidget extends StatelessWidget {
  const DeliveryTransporterWidget({
    super.key,
    this.driverName = 'Denis Chateau',
    this.phone = ""

  });
  final String driverName;
  final String phone;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                height: 36,
                width: 36,
                margin: EdgeInsets.only(right: 5),
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: Assets.images.avatar.provider(),
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    AppLocalizations.of(context)!.transporter,
                    weight: FontWeight.w400,
                    size: 11,
                  ),
                  AppText(driverName, weight: FontWeight.w600, size: 14),
                ],
              ),
            ],
          ),
          GestureDetector(
            onTap: () {
              if(phone.isNotEmpty){
                launchUrl(
                  Uri.parse('tel:$phone'),
                  mode: LaunchMode.externalApplication,
                );
              }
            },
            child: Container(
              margin: EdgeInsets.only(bottom: 10),
              height: 45,
              width: 45,
              decoration: BoxDecoration(
                color: AppColors.orange50,
                borderRadius: BorderRadius.circular(22.5),
                border: Border.all(color: AppColors.orange700),
              ),
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Assets.svgs.call.svg(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
