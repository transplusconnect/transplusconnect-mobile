import 'dart:convert';

import 'package:geolocator/geolocator.dart';
import 'package:google_places_flutter/model/prediction.dart';
import 'package:http/http.dart' as http;
import 'package:transplusconnect/core/utils/loading.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../models/address_model.dart';
import 'app_func.dart';

class MapService{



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
      Loading.show("Les autorisations de localisation sont définitivement refusées, nous ne pouvons pas demander d'autorisations.");
    }

    // When we reach here, permissions are granted and we can
    // continue accessing the position of the device.
    Loading.show("Localisation en cours...");
    LocationSettings locationSettings = LocationSettings(distanceFilter: 0, accuracy: LocationAccuracy.high);
    Position? p =  await Geolocator.getCurrentPosition(locationSettings: locationSettings);
    Loading.dismiss();
    return p;
  }

  static Future<List<Prediction>> autocompletePlaces(String query)async{
    List<Prediction> predictions = [];
    try {
      String apiKey = dotenv.get('GOOGLEMAPSAPIKEY');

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

  Future<AddressModel?> fetchPlaceDetails(String placeId, String description) async  {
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
        addressDetail = AddressModel(name: description, lat: latitude, lng: longitude);

      }
    }
    return addressDetail;
  }
}