import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/controller/app_controller.dart';
import 'location_required_view.dart';

class LocationGuard extends StatelessWidget {

  final Widget child;

  const LocationGuard({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {

    final appController =
    Get.find<AppController>();

    return Obx(() {

      if (!appController.isLocationEnabled.value) {
        return const LocationRequiredView();
      }

      return child;
    });
  }
}