import 'package:algopage_hrms/modules/auth/bindings/login_binding.dart';
import 'package:algopage_hrms/modules/auth/views/login_view.dart';
import 'package:algopage_hrms/modules/notification/binding/notification_binding.dart';
import 'package:algopage_hrms/modules/notification/views/notification_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../modules/account/bindings/leave_binding.dart';
import '../modules/account/views/leave_view.dart';
import '../modules/bottom_nav/binding/bottom_nav_binding.dart';
import '../modules/bottom_nav/views/bottom_nav_view.dart';
import '../modules/location_permission/binding/permission_binding.dart';
import '../modules/location_permission/views/permission_view.dart';
import '../modules/splash/binding/splash_binding.dart';
import '../modules/splash/views/splash_view.dart';

import 'app_routes.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: AppRoutes.SPLASH,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),

    GetPage(
      name: AppRoutes.LOCATION_PERMISSION,
      page: () => const PermissionView(),
      binding: PermissionBinding(),
    ),

    GetPage(
      name: AppRoutes.LOGIN,
      page: () => LoginView(),
      binding: LoginBinding(),
    ),

    GetPage(
      name: AppRoutes.bottomNav,
      page: () => const BottomNavView(),
      binding: BottomNavBinding(),
    ),

    GetPage(
      name: AppRoutes.NOTIFICATION,
      page: () => const NotificationsView(),
      binding: NotificationsBinding(),
    ),

    GetPage(
      name: AppRoutes.LEAVE,
      page: () => const LeaveView(),
      binding: LeaveBinding(),
    ),
  ];
}
