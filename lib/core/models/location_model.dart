// To parse this JSON data, do
//
//     final locationModel = locationModelFromJson(jsonString);

import 'dart:convert';


List<LocationModel> locationModelFromJson(String str)=> List<LocationModel>.from(jsonDecode(str).map((x)=> LocationModel.fromJson(x)));

String locationModelToJson(LocationModel data) => json.encode(data.toJson());

class LocationModel {
  String id;
  String departure;
  String departureLongitude;
  String departureLatitude;
  String destination;
  String destinationLongitude;
  String destinationLatitude;

  LocationModel({
    required this.id,
    required this.departure,
    required this.departureLongitude,
    required this.departureLatitude,
    required this.destination,
    required this.destinationLongitude,
    required this.destinationLatitude,
  });

  LocationModel copyWith({
    String? id,
    String? departure,
    String? departureLongitude,
    String? departureLatitude,
    String? destination,
    String? destinationLongitude,
    String? destinationLatitude,
  }) =>
      LocationModel(
        id: id ?? this.id,
        departure: departure ?? this.departure,
        departureLongitude: departureLongitude ?? this.departureLongitude,
        departureLatitude: departureLatitude ?? this.departureLatitude,
        destination: destination ?? this.destination,
        destinationLongitude: destinationLongitude ?? this.destinationLongitude,
        destinationLatitude: destinationLatitude ?? this.destinationLatitude,
      );

  factory LocationModel.fromJson(Map<String, dynamic> json) => LocationModel(
    id: json["id"],
    departure: json["departure"],
    departureLongitude: json["departure_longitude"],
    departureLatitude: json["departure_latitude"],
    destination: json["destination"],
    destinationLongitude: json["destination_longitude"],
    destinationLatitude: json["destination_latitude"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "departure": departure,
    "departure_longitude": departureLongitude,
    "departure_latitude": departureLatitude,
    "destination": destination,
    "destination_longitude": destinationLongitude,
    "destination_latitude": destinationLatitude,
  };
}
