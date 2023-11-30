import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:ozstaff/datasource/local/local_storage.dart';
import 'package:ozstaff/datasource/remote/models/response/notification_response.dart';

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  await GetStorage.init();

  if (message.notification != null) {
    FirebaseMessagingService().insertNotification(message);
  }
}

class FirebaseMessagingService extends GetxController {
  FirebaseMessagingService();

  @override
  void onInit() {
    registerNotifications();
    checkForInitialMessage();
    super.onInit();
  }

  registerNotifications() async {
    await Firebase.initializeApp();
    var firebaseMessaging = FirebaseMessaging.instance;

    firebaseMessaging.getToken().then((token) => {
          print('firebaseMessaging Token: $token'),
          LocalStorage.setFCM(token ?? '')
        });

    NotificationSettings settings = await firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      provisional: false,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      FirebaseMessaging.onMessage.listen(
        (message) async {
          if (message.notification != null) {
            insertNotification(message);
          }
        },
      );
    } else {}

    // //This method will call when the app is in foreground state
    // FirebaseMessaging.onMessage.listen((RemoteMessage? message) async {
    //   if (message != null && message.data.isNotEmpty) {
    //     insertNotification(message);
    //   }
    // });
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage? message) {
      if (message != null) {
        if (message.data.isNotEmpty) {
          insertNotification(message);
        }
      }
    });
  }

  /// For handling notification when the app is in terminated state
  checkForInitialMessage() async {
    await Firebase.initializeApp();
    RemoteMessage? initialMessage =
        await FirebaseMessaging.instance.getInitialMessage();

    if (initialMessage != null) {
      // handle initial message
      if (initialMessage.data.isNotEmpty) {
        insertNotification(initialMessage);
      }
    }
  }

  /// insert notification in database
  insertNotification(RemoteMessage? message) async {
    showNotification(message);
    print('Firebase push notification----------- Recieved------');

    print(message);
    NotificationData notifications = NotificationData(
      id: message?.data["id"],
      title: message?.data["title"],
    );
  }

  void showNotification(RemoteMessage? message) {
    AndroidNotificationChannel channel = const AndroidNotificationChannel(
      'high_importance_channel', // id
      'High Importance Notifications', //title
      description:
          'This channel is used for important notifications.', // description
      importance: Importance.high,
    );
    FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
        FlutterLocalNotificationsPlugin();

    var initializationSettingsAndroid =
        const AndroidInitializationSettings("@drawable/ic_launcher");
    var initializationSettings =
        InitializationSettings(android: initializationSettingsAndroid);
    flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (value) async {},
    );

    flutterLocalNotificationsPlugin.show(
      message.hashCode,
      message?.data["title"],
      message?.data["message"],
      NotificationDetails(
        android: AndroidNotificationDetails(
          channel.id,
          channel.name,
          icon: "@drawable/ic_launcher",
          playSound: true,
          enableVibration: true,
          priority: Priority.high,
          channelShowBadge: true,
          importance: Importance.high,
        ),
        iOS: const DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
      ),
      payload: message?.data.toString(),
    );
  }
}
