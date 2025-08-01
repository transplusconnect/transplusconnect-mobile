import 'dart:convert';
import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../utils/app_func.dart';

Future<void> firebaseMessageBackgroundHandle(RemoteMessage message) async {
  logd("BackGround Message :: ${message.messageId}");
}

class NotificationService {
  FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
  FlutterLocalNotificationsPlugin();

  initInfo() async {
    await FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );
    var request = await FirebaseMessaging.instance.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    if (request.authorizationStatus == AuthorizationStatus.authorized ||
        request.authorizationStatus == AuthorizationStatus.provisional) {

      // android
      const AndroidInitializationSettings initializationSettingsAndroid =
      AndroidInitializationSettings('@mipmap/ic_launcher');
      // ios
      var iosInitializationSettings = const DarwinInitializationSettings();

      final InitializationSettings initializationSettings =
      InitializationSettings(
          android: initializationSettingsAndroid,
          iOS: iosInitializationSettings);
      await flutterLocalNotificationsPlugin.initialize(initializationSettings,
          onDidReceiveNotificationResponse: (payload) {

          });

      await setupInteractedMessage().then((value) => logd('Evey thing work fine')).onError((error, stackTrace) => logd('Errrrrrrrrrrrrrrrrrrrrreur : $error'));
    }
  }

  Future<void> setupInteractedMessage() async {
    RemoteMessage? initialMessage =
    await FirebaseMessaging.instance.getInitialMessage();
    if (initialMessage != null) {
      FirebaseMessaging.onBackgroundMessage(
              (message) => firebaseMessageBackgroundHandle(message));
    }

    FirebaseMessaging.onMessage.listen((RemoteMessage message) async{
      logd("::::::::::::onMessage:::::::::::::::::");
      if (message.notification != null) {
        logd(message.notification.toString());
        display(message);
      }
      // AndroidNotificationDetails androidNotificationDetails = const AndroidNotificationDetails("Armatuare", "Armaturae");
    });
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message)async {
      logd("::::::::::::onMessageOpenedApp:::::::::::::::::");
      if (message.notification != null) {
        logd(message.notification.toString());
        display(message);
      }
    });
    logd("::::::::::::Permission authorized:::::::::::::::::");
    await FirebaseMessaging.instance.subscribeToTopic("Armaturae");
  }

  static getToken() async {
    String? token;
    if(Platform.isAndroid){
      token = await FirebaseMessaging.instance.getToken();
    } else{
      token = await FirebaseMessaging.instance.getAPNSToken();
    }
    return token!;
  }

  void display(RemoteMessage message) async {

    logd('Message data: ${message.data}');
    try {
      // final id = DateTime.now().millisecondsSinceEpoch ~/ 1000;

      AndroidNotificationChannel channel = const AndroidNotificationChannel(
        '0',
        'Armaturae',
        description: 'Show Armaturae Notification',
        importance: Importance.max,
      );
      AndroidNotificationDetails notificationDetails =
      AndroidNotificationDetails(channel.id, channel.name,
          channelDescription: 'your channel Description',
          importance: Importance.high,
          priority: Priority.high,
          ticker: 'ticker');
      const DarwinNotificationDetails darwinNotificationDetails =
      DarwinNotificationDetails(
          presentAlert: true, presentBadge: true, presentSound: true);
      NotificationDetails notificationDetailsBoth = NotificationDetails(
          android: notificationDetails, iOS: darwinNotificationDetails);
      await FlutterLocalNotificationsPlugin().show(
        0,
        message.notification!.title,
        message.notification!.body,
        notificationDetailsBoth,
        payload: jsonEncode(message.data),
      );
    } on Exception catch (e) {
      logd(e.toString());
    }
  }
}
