import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'core/controller/app_controller.dart';
import 'core/services/push_notification_service.dart';
import 'modules/location_permission/views/location_guard.dart';
import 'routes/app_pages.dart';
import 'routes/app_routes.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  FirebaseMessaging.onBackgroundMessage(
    firebaseMessagingBackgroundHandler,
  );

  final token = await NotificationService().getDeviceToken();

  print("FCM TOKEN : $token");

  await NotificationService().init();
  await GetStorage.init();

  Get.put(
    AppController(),
    permanent: true,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,

      initialRoute: AppRoutes.SPLASH,

      getPages: AppPages.routes,
      builder: (context, child) {
        return LocationGuard(
          child: child!,
        );
      },

    );
  }
}
