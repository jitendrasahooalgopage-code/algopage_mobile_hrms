import 'dart:convert';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../../routes/app_routes.dart';
import '../constants/api_constants.dart';
import '../storage/storage_service.dart';

/// Background Handler
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();

  print("📩 Background message received");
  print("Message ID : ${message.messageId}");
}

class NotificationService {
  NotificationService._internal();

  static final NotificationService _instance = NotificationService._internal();

  factory NotificationService() => _instance;

  RemoteMessage? _initialMessage;

  RemoteMessage? get initialMessage => _initialMessage;

  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  /// Notification Channel
  static const String channelId = "algopage_hrms_channel";

  static const String channelName = "AlgoPage Notifications";

  static const String channelDescription = "Notifications for AlgoPage HRMS";

  /// Initialize
  Future<void> init() async {
    try {
      print("🔔 Initializing Notification Service");

      /// Android Initialization
      const androidSetting = AndroidInitializationSettings(
        '@mipmap/ic_launcher',
      );

      const initializationSettings = InitializationSettings(
        android: androidSetting,
      );

      /// Create Channel
      const AndroidNotificationChannel channel = AndroidNotificationChannel(
        channelId,
        channelName,
        description: channelDescription,
        importance: Importance.max,
      );

      await flutterLocalNotificationsPlugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >()
          ?.createNotificationChannel(channel);

      /// Initialize Local Notification
      await flutterLocalNotificationsPlugin.initialize(
        settings: initializationSettings,
        onDidReceiveNotificationResponse: (NotificationResponse response) {
          print("🟢 Local notification clicked");

          if (Get.currentRoute != AppRoutes.NOTIFICATION) {
            Get.toNamed(AppRoutes.NOTIFICATION);
          }
        },
      );

      /// Ask Permission
      NotificationSettings settings = await FirebaseMessaging.instance
          .requestPermission(alert: true, badge: true, sound: true);

      print("🔐 Notification Permission : ${settings.authorizationStatus}");

      /// Foreground Listener
      FirebaseMessaging.onMessage.listen((message) {
        try {
          _onMessage(message);
        } catch (e) {
          print("❌ Foreground Error : $e");
        }
      });

      /// Click Listener
      FirebaseMessaging.onMessageOpenedApp.listen((message) {
        try {
          _onMessageOpenedApp(message);
        } catch (e) {
          print("❌ Click Error : $e");
        }
      });

      /// Terminated State
      /// Terminated State
      _initialMessage = await FirebaseMessaging.instance.getInitialMessage();

      if (_initialMessage != null) {
        print("📩 App opened from terminated state");
      }

      /// Token Refresh
      FirebaseMessaging.instance.onTokenRefresh.listen((newToken) async {
        print("♻️ FCM Token Refreshed");
        print(newToken);

        try {
          await sendTokenToServer(token: newToken);
        } catch (e) {
          print("Token refresh save failed: $e");
        }
      });

      print("✅ Notification Service Initialized");
    } catch (e, stackTrace) {
      print("❌ Notification Init Error : $e");
      print(stackTrace);
    }
  }

  /// Device Token
  Future<String?> getDeviceToken() async {
    try {
      final token = await FirebaseMessaging.instance.getToken();

      print("📱 FCM TOKEN");
      print(token);

      return token;
    } catch (e, stackTrace) {
      print("❌ Token Error : $e");
      print(stackTrace);

      return null;
    }
  }

  void handleInitialNotification() {
    if (_initialMessage == null) return;

    print("🚀 Handling initial notification");

    final message = _initialMessage;
    _initialMessage = null;

    if (Get.currentRoute != AppRoutes.NOTIFICATION) {
      Get.toNamed(AppRoutes.NOTIFICATION);
    }
  }

  /// Foreground Notification
  void _onMessage(RemoteMessage message) {
    print("📩 Foreground Notification Received");

    print("Title : ${message.notification?.title}");
    print("Body : ${message.notification?.body}");
    print("Data : ${message.data}");

    showLocalNotification(
      title: message.notification?.title ?? "Notification",
      body: message.notification?.body ?? "",
      payload: jsonEncode(message.data),
    );
  }

  /// Notification Click
  void _onMessageOpenedApp(RemoteMessage message) {
    print("👉 Notification Clicked");

    if (Get.currentRoute != AppRoutes.NOTIFICATION) {
      Get.toNamed(AppRoutes.NOTIFICATION);
    }
  }

  /// Show Local Notification
  Future<void> showLocalNotification({
    required String title,
    required String body,
    String? payload,
  }) async {
    try {
      const androidDetails = AndroidNotificationDetails(
        channelId,
        channelName,
        channelDescription: channelDescription,
        importance: Importance.max,
        priority: Priority.high,
        icon: '@mipmap/ic_launcher',
      );

      const notificationDetails = NotificationDetails(android: androidDetails);

      await flutterLocalNotificationsPlugin.show(
        id: DateTime.now().millisecondsSinceEpoch ~/ 1000,
        title: title,
        body: body,
        notificationDetails: notificationDetails,
        payload: payload,
      );

      print("🔔 Local notification shown");
    } catch (e, stackTrace) {
      print("❌ Local Notification Error : $e");
      print(stackTrace);
    }
  }

  /// Send FCM Token To Server
  Future<void> sendTokenToServer({required String token}) async {
    try {
      final url = Uri.parse("${BaseUrl.api}/save-fcm-token");
      final authToken = StorageService.getToken();

      print("📡 Sending token to server");
      print(token);

      final response = await http.post(
        url,
        headers: {
          "Authorization": "Bearer $authToken",
          "Content-Type": "application/json",
        },
        body: jsonEncode({"fcm_token": token}),
      );

      print("Response Code : ${response.statusCode}");
      print("Response Body : ${response.body}");

      if (response.statusCode == 200) {
        print("✅ Token saved successfully");
      } else {
        print("⚠️ Failed to save token");
      }
    } catch (e, stackTrace) {
      print("❌ Send Token Error : $e");
      print(stackTrace);
    }
  }
}
