import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:transplusconnect/core/config/providers.dart';

import '../apiService/parser_result.dart';

class OrderController {
  // This class will handle
  // the logic related to orders in the application.
  // It will interact with the OrderRepository
  // to perform CRUD operations on orders.
  final Ref ref;
  OrderController(this.ref);

  Future<FetchData> addOrder(Map<String, dynamic> data) async {

  // This method will add a new order
    FetchData fetchData = FetchData(data: null, error: null);
    fetchData = await ref.read(orderRepositoryProvider).addOrder(data);
    return fetchData;
  }

  Future<FetchData> getOrders() async {
    // This method will retrieve all orders
    FetchData fetchData = FetchData(data: null, error: null);
    fetchData = await ref.read(orderRepositoryProvider).getOrders();
    return fetchData;
  }

  Future<FetchData> getOrderById(String id) async {
    // This method will retrieve an order by its ID
    FetchData fetchData = FetchData(data: null, error: null);
    fetchData = await ref.read(orderRepositoryProvider).getOrderById(id);
    return fetchData;
  }
  Future<FetchData> updateOrder(String id, Map<String, dynamic> data) async {
    // This method will update an existing order
    FetchData fetchData = FetchData(data: null, error: null);
    fetchData = await ref.read(orderRepositoryProvider).updateOrder(id, data);
    return fetchData;
  }

  Future<FetchData> getOrderLocations(String id) async{
    //This method will retrieve locations associated  to an order

    FetchData f = FetchData(data: null, error: null);
    f = await ref.read(orderRepositoryProvider).getOrderLocation(id);
    return f;
  }

  Future<FetchData> getPendingOrders() async{
    //This method will retrieve all the pending orders on the platform

    FetchData f = FetchData(data: null, error: null);
    f = await ref.read(orderRepositoryProvider).getPendingOrders();
    return f;
  }

  Future<FetchData> getCurrentTransporterAssignedOrders() async{
    //This method will retrieve all the pending orders on the platform

    FetchData f = FetchData(data: null, error: null);
    f = await ref.read(orderRepositoryProvider).getCurrentTransporterOrders();
    return f;
  }

  Future<FetchData> acceptOrder(String id) async{
    //This method will accept an order for the connected driver

    FetchData f = FetchData(data: null, error: null);
    f = await ref.read(orderRepositoryProvider).acceptOrder(id);
    return f;
  }

  Future<FetchData> setOnRoad(String id, int travelDuration) async{
    //This method will set the status of the order to on_road

    FetchData f = FetchData(data: null, error: null);
    f = await ref.read(orderRepositoryProvider).setOnRoad(id,travelDuration);
    return f;
  }

  Future<FetchData> setOnDelivery(String id) async{
    //This method will set the status of the order to on_delivery

    FetchData f = FetchData(data: null, error: null);
    f = await ref.read(orderRepositoryProvider).setOnDelivery(id);
    return f;
  }

  Future<FetchData> deliver(String id) async{
    //This method will set the status of the order to on_delivery

    FetchData f = FetchData(data: null, error: null);
    f = await ref.read(orderRepositoryProvider).deliver(id);
    return f;
  }

  Future<FetchData> addReview(String content, int rating, String order_id) async{
    //This method will add a review on an order

    FetchData f = FetchData(data: null, error: null);
    Map<String,dynamic> data = {
      "content":content,
      "rating":rating,
      "order_id":order_id
    };

    f = await ref.read(orderRepositoryProvider).addReview(data);
    return f;
  }



}