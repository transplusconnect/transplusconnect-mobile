class AddressModel {
  final String address;           // Adresse lisible (ex: "24 Rue Pierre des Fleurs, Poitiers")
  final double lat;
  final double lng;
  final String? placeId;
  // null si c’est une position GPS

  AddressModel({
    required this.address,
    required this.lat,
    required this.lng,
    this.placeId,
  });

  AddressModel copyWith({
    String? address,
    double? lat,
    double? lng,
    String? placeId,
  }) {
    return AddressModel(
      address: address ?? this.address,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      placeId: placeId ?? this.placeId,
    );
  }
  factory AddressModel.fromJson(Map<String, dynamic> json) {
    return AddressModel(
      address: json['address'] ?? '',
      lat: json['lat']?.toDouble() ?? 0.0,
      lng: json['lng']?.toDouble() ?? 0.0,
      placeId: json['placeId'],
    );
  }
}
