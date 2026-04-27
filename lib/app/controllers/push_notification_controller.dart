import 'dart:convert';

import 'package:dr_eshaq_atia/app/controllers/full_app_controller.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/Material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../../askDoctor/ask_doctor.dart';
import '../../askDoctor/cubit/chat_cubit/chat_cubit.dart';
import '../../main.dart';
import '../../notification/notification_screen.dart';

Future<void> handleBackGroundMessage(RemoteMessage message) async {
  debugPrint("Title: ${message.notification!.title}");
  debugPrint("Body: ${message.notification!.body}");
  debugPrint("payload: ${message.data}");
}

class PushNotificationControllerWithFirebase {
  final _firebaseMessaging = FirebaseMessaging.instance;
  final _androidChannel = const AndroidNotificationChannel(
    'high_importance_channel',
    'High Importance Notifications',
    description: "This channel is used for important notifications ",
    importance: Importance.max,
    enableLights: true,
    enableVibration: true,
    ledColor: Colors.red,
    playSound: true,
    showBadge: true,
  );
  final _localNotification = FlutterLocalNotificationsPlugin();
  static bool inChat = false;

  static enterChat() {
    inChat = true;
  }

  static leaveChat() {
    inChat = false;
  }

  Future<void> initNotifications() async {
    _firebaseMessaging.requestPermission();
    final fCMToken = await _firebaseMessaging.getToken();
    setDeviceId(fCMToken);
    await initPushNotifications();
    await initLocalNotification();
  }

  setDeviceId(String? deviceId) {
    debugPrint("from setDevice id :- $deviceId");
    FullAppController.setDeviceId(deviceId);
  }

  void handelTerminatedMessage(RemoteMessage? message) {
    if (message == null) return;
    Map<String, dynamic>? remoteMessageData = message.data;
    var screen = remoteMessageData['screen'];
    var patientId = int.parse(remoteMessageData['patient_id'].toString());
    if (screen == 'chat') {
      ChatCubit.get(navigatorKey.currentState!.context).setId(patientId);
      navigateToChat();
    } else {
      navigateToNotification();
    }
  }

  Future<void> initPushNotifications() async {
    await _firebaseMessaging.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );
    _firebaseMessaging.getInitialMessage().then(handelTerminatedMessage);
    FirebaseMessaging.onMessageOpenedApp.listen(handelMessage);
    FirebaseMessaging.onBackgroundMessage(handleBackGroundMessage);
    FirebaseMessaging.onMessage.listen(
          (message) {
        RemoteNotification? notification = message.notification;
        if (notification == null) return;
        showLocalNotification(message);
      },
    );
  }

  void handelMessage(RemoteMessage? message) {
    if (message == null) return;
    //  print(message.toMap());
    var screen = message.data['screen'];
    var patientId = int.parse(message.data['patient_id'].toString());
    // var patientId = message.data['patient_id'];
    if (screen == 'chat') {
      ChatCubit.get(navigatorKey.currentState!.context).setId(patientId);
      if (inChat) {
        ChatCubit.get(navigatorKey.currentState!.context)
            .reloadingChat(patientId);
      } else {
        navigateToChat();
      }
    } else {
      navigateToNotification();
    }
  }

  // void handelTerminatedMessage(RemoteMessage? message) {
  //   if (message == null) return;
  //   Map<String, dynamic>? remoteMessageData = message.data;
  //   BottomNavbarNotifier.get(navigatorKey.currentState!.context, listen: false)
  //       .setRemoteMessage(remoteMessageData);
  // }

  // Future<void> initPushNotifications() async {
  //   await _firebaseMessaging.setForegroundNotificationPresentationOptions(
  //     alert: true,
  //     badge: true,
  //     sound: true,
  //   );
  //   _firebaseMessaging.getInitialMessage().then(handelTerminatedMessage);
  //   FirebaseMessaging.onMessageOpenedApp.listen(handelMessage);
  //   FirebaseMessaging.onBackgroundMessage(handleBackGroundMessage);
  //   FirebaseMessaging.onMessage.listen(
  //     (message) {
  //       RemoteNotification? notification = message.notification;
  //       if (notification == null) return;
  //       showLocalNotification(message);
  //     },
  //   );
  // }

  Future<void> initLocalNotification() async {
    const iOS = DarwinInitializationSettings();
    const android = AndroidInitializationSettings('app_icon');
    const settings = InitializationSettings(android: android, iOS: iOS);

    await _localNotification.initialize(
      settings,
      onDidReceiveNotificationResponse: selectNotification,
    );
    final platform = _localNotification.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    await platform!.createNotificationChannel(_androidChannel);
  }

  showLocalNotification(RemoteMessage message) {
    if (message.data['screen'] == 'chat' && inChat) {
      ChatCubit.get(navigatorKey.currentState!.context)
          .setId(int.parse(message.data['patient_id']));
      ChatCubit.get(navigatorKey.currentState!.context)
          .reloadingChat(int.parse(message.data['patient_id']));
    } else {
      _localNotification.show(
          message.notification.hashCode,
          message.notification!.title,
          message.notification!.body,
          const NotificationDetails(
            android: AndroidNotificationDetails(
              "1",
              "channel",
              channelDescription: "description",
              icon: 'app_icon',
              playSound: true,
              importance: Importance.max,
              priority: Priority.max,
              chronometerCountDown: true,
              enableLights: true,
              enableVibration: true,
              showProgress: true,
              channelShowBadge: true,
              ledColor: Colors.red,
              ledOnMs: 1000,
              ledOffMs: 1000,
            ),
          ),
          payload: jsonEncode(message.toMap()));
    }
  }

  void selectNotification(NotificationResponse notificationResponse) async {
    final message =
    RemoteMessage.fromMap(jsonDecode(notificationResponse.payload!));
    handelMessage(message);
  }
}

navigateToChat() {
  ////

  Navigator.push(
    navigatorKey.currentState!.context,
    MaterialPageRoute(
      builder: (_) => const AskDoctor(),
    ),
  );
}

navigateToNotification() {
  Navigator.push(
    navigatorKey.currentState!.context,
    MaterialPageRoute(
      builder: (_) => const NotificationScreen(),
    ),
  );
}


