import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:google_places_flutter/model/prediction.dart';
import 'package:http/http.dart' as http;
import 'package:transplusconnect/core/utils/loading.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../models/address_model.dart';
import 'app_func.dart';

class MapService{

  static String apiKey = dotenv.get('GOOGLEMAPSAPIKEY');


  static Future<Position?> getCurrentPosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Test if location services are enabled.
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      // Location services are not enabled don't continue
      // accessing the position and request users of the
      // App to enable the location services.
      Loading.toast(text:'Les services de localisation sont désactivés.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        // Permissions are denied, next time you could try
        // requesting permissions again (this is also where
        // Android's shouldShowRequestPermissionRationale
        // returned true. According to Android guidelines
        // your App should show an explanatory UI now.
        Loading.toast(text:"Les autorisations de localisation sont refusées");
      }
    }

    if (permission == LocationPermission.deniedForever) {
      // Permissions are denied forever, handle appropriately.
      Loading.toast(text:"Les autorisations de localisation sont définitivement refusées, nous ne pouvons pas demander d'autorisations.");
    }

    // When we reach here, permissions are granted and we can
    // continue accessing the position of the device.
   // Loading.show("Localisation en cours...");
    LocationSettings locationSettings = LocationSettings(distanceFilter: 0, accuracy: LocationAccuracy.high);
    Position? p =  await Geolocator.getCurrentPosition(locationSettings: locationSettings);
    //Loading.dismiss();
    return p;
  }

  static Future<List<Prediction>> autocompletePlaces(String query)async{
    List<Prediction> predictions = [];
    try {

      logd("la clé$apiKey");

      Uri uri = Uri.https(
          "maps.googleapis.com",
          "maps/api/place/autocomplete/json",
          {
            "input": query,
            "key":apiKey,
            "components": "country:FR"
          }
      );
      String? response = await fetchUrl(uri,null);
      logd(response);
      if(response != null){
        PlacesAutocompleteResponse places = PlacesAutocompleteResponse.fromJson(jsonDecode(response));

        if(places.predictions!=null){
            predictions = places.predictions!;
        }

      }
    } on Exception catch (e) {
      logd(e);
    }
    return predictions;
  }

  static Future<String?> fetchUrl(Uri uri, Map<String,String>? headers,) async {

    try {
      final http.Response response = await http.get(uri,headers: headers );
      if( response.statusCode == 200){
        return response.body;
      }

    } on Exception catch (e) {
      logd(e.toString());
    }
    return null;
  }

  static  Future<AddressModel?> fetchPlaceDetails(String placeId, String description) async  {
    Loading.show();
    AddressModel? addressDetail;
    String apiKey = dotenv.get('GOOGLEMAPSAPIKEY');

    Uri uri = Uri.https(
      "maps.googleapis.com",
      "maps/api/place/details/json",
      {
        "place_id": placeId,
        "key": apiKey,
      },
    );
    String? response = await fetchUrl(uri, null);

    Loading.dismiss();
    if (response != null) {
      final details = jsonDecode(response);
      if (details['result'] != null) {
        final location = details['result']['geometry']['location'];
        final latitude = location['lat'];
        final longitude = location['lng'];
        logd("Latitude: $latitude, Longitude: $longitude");
        addressDetail = AddressModel(address: description, lat: latitude, lng: longitude, placeId: null);
      }
    }
    return addressDetail;
  }

  static Future<Map<String, dynamic>?> drawRoad(AddressModel start, AddressModel end)async{

    Map<String, dynamic> result = {};

    final response = await fetchDistanceAndTime(start, end);

    if(response!=null && response["status"] == true) {
      final Map<String,dynamic>? data = await decodeAndDisplayPolyline(response["encodedPolyline"]);

      if(data != null) {
        result = {
          "points": data["points"],
          "markers": data["markers"],
          "distance": response["distance"],
          "duration": response["duration"],
          "durationInSecond": response["durationInSecond"],
        };
      } else {
        Loading.toast(text: "Impossible de tracer la route");
      }

    }else{
      Loading.toast(text: "Impossible de tracer la route");
    }

    return result;
  }

  static Future<Map<String, dynamic>?> fetchDistanceAndTime(AddressModel start, AddressModel end) async {

    Map<String, dynamic>? result;

    final originLat = start.lat; // Exemple : Paris
    final originLng = start.lng;
    final destinationLat = end.lat; // Exemple : Londres
    final destinationLng = end.lng;

    final response = await getDistanceAndTimeFromDirections(
      originLat: originLat,
      originLng:originLng,
      destinationLat: destinationLat,
      destinationLng: destinationLng,
      apiKey: apiKey,
    );

    result = response;


    return result;
  }



  static Future<Map<String, dynamic>?> decodeAndDisplayPolyline(String encodedPolyline,) async{
    // Initialize the polyline decoder
    PolylinePoints polylinePoints = PolylinePoints();
    Set<Marker> markers = {};

    // Decode the encoded polyline
    List<PointLatLng> points = polylinePoints.decodePolyline(encodedPolyline);

    // Convert PointLatLng to LatLng for Google Maps
    List<LatLng> latLngPoints = points.map((point) => LatLng(point.latitude, point.longitude)).toList();
    // Now you can use latLngPoints to create a Polyline on Google Maps
    logd(latLngPoints);

    final asset = await rootBundle.load("assets/icons/pin_point.png");
    final icon = BitmapDescriptor.bytes(asset.buffer.asUint8List(),height: 36, width: 36);

    markers.add(Marker(markerId: const MarkerId("Depart"),position: latLngPoints[0],icon: icon),);
    markers.add(Marker(markerId: const MarkerId("Destination"),position: latLngPoints[latLngPoints.length-1],icon: icon),);

    return {
      "points": latLngPoints,
      "markers":markers,
    };

  }


  static Future<Map<String, dynamic>> getDistanceAndTimeFromDirections({
    required double originLat,
    required double originLng,
    required double destinationLat,
    required double destinationLng,
    required String apiKey,
  }) async {
    final url = "https://maps.googleapis.com/maps/api/directions/json?origin=$originLat,$originLng&destination=$destinationLat,$destinationLng&key=$apiKey";

    logd("L'url: $url");

    try {
      final response = await http.get(Uri.parse(url));
      logd(response.body);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        // Vérifier le statut
        if (data['status'] == 'OK' && data['routes'].isNotEmpty) {
          final route = data['routes'][0]; // Le premier itinéraire
          final leg = route['legs'][0]; // La première étape

          final distance = leg['distance']['text']; // Exemple : "543 km"
          final distanceValue = leg['distance']['value']; // En mètres
          final distanceInKm = (distanceValue / 1000).ceil();
          final duration = leg['duration']['text']; // Exemple : "5 heures 32 minutes"
          final durationInSecond = leg['duration']['value'];
          final encodedPolyline = route['overview_polyline']['points']; // Points encodés

          logd("Distance : $distance, valueIn Kilometre:$distanceInKm,  Durée : $duration");

          return {
            'status': true,
            'distance': distanceInKm,
            'duration': duration,
            'encodedPolyline': encodedPolyline, // Ajouter les points encodés
            'durationInSecond': durationInSecond,
          };
        } else {
          return {
            'status': false,
            'message': 'Aucun itinéraire trouvé, veuillez choisir un autre lieu accessible'
          };
        }
      } else {
        logd('code: ${response.statusCode}');
        return {
          'status': false,
          'message': 'Une erreur s\'est produite, veuillez réessayer',
        };
      }
    } catch (e) {
      logd(  e.toString());
      return {'status': false, 'message': 'Erreur inattendue',};
    }
  }
}