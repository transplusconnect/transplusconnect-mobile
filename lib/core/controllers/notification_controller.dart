import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:transplusconnect/core/config/providers.dart';

import '../apiService/parser_result.dart';

class NotificationController{
  final Ref ref;
  NotificationController(this.ref);

  Future<FetchData> getNotifications() async {
    FetchData fetchData = FetchData(data: null, error: null);
    fetchData = await ref.read(notificationRepositoryProvider).getNotifications();
    return fetchData;
  }

  Future<FetchData> markAsRead(String id) async {
    FetchData fetchData = FetchData(data: null, error: null);
    fetchData = await ref.read(notificationRepositoryProvider).markAsRead(id);
    return fetchData;
  }

  Future<FetchData> markAlAsRead() async {
    FetchData fetchData = FetchData(data: null, error: null);
    fetchData = await ref.read(notificationRepositoryProvider).markAllAsRead();
    return fetchData;
  }

  Future<FetchData> deleteAll() async {
    FetchData fetchData = FetchData(data: null, error: null);
    fetchData = await ref.read(notificationRepositoryProvider).deleteAll();
    return fetchData;
  }

  Future<FetchData> delete(String id) async {
    FetchData fetchData = FetchData(data: null, error: null);
    fetchData = await ref.read(notificationRepositoryProvider).delete(id);
    return fetchData;
  }

}