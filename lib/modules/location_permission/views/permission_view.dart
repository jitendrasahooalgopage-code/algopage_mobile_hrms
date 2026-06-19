import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';

import '../../../core/widgets/app_buttons.dart';
import '../controller/location_permission_controller.dart';
import 'location_loading_view.dart';

class PermissionView extends GetView<PermissionController> {
  const PermissionView({super.key});

  @override
  Widget build(BuildContext context) {
return Obx(() {
// If the controller is loading, seamlessly show the premium loading screen
if (controller.isLoading.value) {
return const LocationLoadingView();
}

    return Scaffold(
      backgroundColor: AppColors.background,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),

          child: Column(
            children: [
              const Spacer(),

              Container(
                height: 120,
                width: 120,

                decoration: BoxDecoration(
                  color: AppColors.primary,

                  borderRadius: BorderRadius.circular(30),
                ),

                child: const Icon(
                  Icons.location_on_rounded,
                  size: 60,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 32),

              const Text(
                "Enable Location Access",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 12),

              Text(
                "Your attendance is marked based on your live location. Please allow location access to continue.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey.shade600, fontSize: 15),
              ),

              const SizedBox(height: 40),

              Container(
                padding: const EdgeInsets.all(16),

                decoration: BoxDecoration(
                  color: Colors.blue.shade50,

                  borderRadius: BorderRadius.circular(12),
                ),

                child: const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Icon(Icons.info_outline, color: Colors.blue),

                    SizedBox(width: 10),

                    Expanded(
                      child: Text(
                        "Location is required during login and attendance check-in/check-out.",
                      ),
                    ),
                  ],
                ),
              ),

              const Spacer(),

              Obx(
                () => AppButton(
                  text: "Enable Location",
                  isLoading: controller.isLoading.value,
                  icon: Icons.arrow_forward_rounded,
                  onPressed: controller.enableLocation,
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  });}}
