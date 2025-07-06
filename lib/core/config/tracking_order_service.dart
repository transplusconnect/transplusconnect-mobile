import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/tracking_order_model.dart';



class TrackingOrderService {
  final _firestore = FirebaseFirestore.instance;

  CollectionReference get _trackingCollection =>
      _firestore.collection('tracking_orders');

  // 🔹 Créer un suivi pour une commande
   Future<void> createTrackingOrder({
    required String orderId,
    required String transporterId,
    required GeoPoint departure,
    required GeoPoint destination,

  }) async {
    await _trackingCollection.doc(orderId).set({
      'order_id': orderId,
      'transporter_id': transporterId,
      'status': 'accepted',
      'departure': departure,
      'destination': destination,
      'current_position': departure,
      'updated_at': FieldValue.serverTimestamp(),
    });
  }

  // 🔹 Mettre à jour la position actuelle + ajouter un point
  Future<void> updatePosition({
    required String orderId,
    required GeoPoint newPosition,
  }) async {
    final docRef = _trackingCollection.doc(orderId);

    await docRef.update({
      'current_position': newPosition,
      'updated_at': FieldValue.serverTimestamp(),
    });

    await docRef.collection('positions').add({
      'position': newPosition,
      'timestamp': FieldValue.serverTimestamp(),
    });
  }

  // 🔹 Changer le statut
  Future<void> updateStatus({
    required String orderId,
    required String newStatus,
  }) async {
    await _trackingCollection.doc(orderId).update({
      'status': newStatus,
      'updated_at': FieldValue.serverTimestamp(),
    });
  }

  // 🔹 Stream de la position actuelle
  Stream<GeoPoint> streamCurrentPosition(String orderId) {
    return _trackingCollection
        .doc(orderId)
        .snapshots()
        .map((snap) => snap['current_position'] as GeoPoint);
  }

  // 🔹 Stream du trajet complet (positions)
  Stream<List<TrackingPositionModel>> streamRoute(String orderId) {
    return _trackingCollection
        .doc(orderId)
        .collection('positions')
        .orderBy('timestamp')
        .snapshots()
        .map((snap) => snap.docs
        .map((doc) =>
        TrackingPositionModel.fromMap(doc.data()))
        .toList());
  }
}
