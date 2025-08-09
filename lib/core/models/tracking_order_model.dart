import 'package:cloud_firestore/cloud_firestore.dart';

class TrackingOrderModel {
  final String orderId;
  final String transporterId;
  final String status;
  final GeoPoint departure;
  final GeoPoint destination;
  final GeoPoint currentPosition;
  final Timestamp updatedAt;

  TrackingOrderModel({
    required this.orderId,
    required this.transporterId,
    required this.status,
    required this.departure,
    required this.destination,
    required this.currentPosition,
    required this.updatedAt,
  });

  factory TrackingOrderModel.fromMap(Map<String, dynamic> json) {
    return TrackingOrderModel(
      orderId: json['order_id'],
      transporterId: json['transporter_id'],
      status: json['status'],
      departure: json['departure'],
      destination: json['destination'],
      currentPosition: json['current_position'],
      updatedAt: json['updated_at'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'order_id': orderId,
      'transporter_id': transporterId,
      'status': status,
      'departure': departure,
      'destination': destination,
      'current_position': currentPosition,
      'updated_at': updatedAt,
    };
  }
}



class TrackingPositionModel {
  final GeoPoint position;
  final Timestamp timestamp;
  final String status;

  TrackingPositionModel({
    required this.position,
    required this.timestamp,
    required this.status
  });

  factory TrackingPositionModel.fromMap(Map<String, dynamic> map) {
    return TrackingPositionModel(
      position: map['position'],
      timestamp: map['timestamp'],
      status: map['status'], // Default status if not provided
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'position': position,
      'timestamp': timestamp,
      'status': status, // Default status if not provided
    };
  }
}

