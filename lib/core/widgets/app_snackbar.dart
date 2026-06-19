import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../theme/app_colors.dart';

enum SnackbarType { success, warning, error, info }

class AppSnackbar {
  AppSnackbar._();

  static void show({
    required String message,
    required SnackbarType type,
    String? title,
    SnackPosition position = SnackPosition.TOP, // Added parameter defaulting to TOP
    Duration duration = const Duration(seconds: 3),
  }) {
    // 1. Clear any active snackbars to prevent overlapping queues using GetX native API
    if (Get.isSnackbarOpen) {
      Get.closeCurrentSnackbar();
    }

    // 2. Map structural properties based on the semantic state type
    final IconData icon;
    final Color statusColor;

    switch (type) {
      case SnackbarType.success:
        icon = Icons.check_circle_rounded;
        statusColor = AppColors.success;
        break;
      case SnackbarType.warning:
        icon = Icons.warning_rounded;
        statusColor = AppColors.warning;
        break;
      case SnackbarType.error:
        icon = Icons.error_rounded;
        statusColor = AppColors.error;
        break;
      case SnackbarType.info:
        icon = Icons.info_rounded;
        statusColor = AppColors.info;
        break;
    }

    // 3. Render using Get.rawSnackbar to eliminate BuildContext requirement
    Get.rawSnackbar(
      duration: duration,
      backgroundColor: Colors.transparent, // Allows custom floating container styling
      snackPosition: position, // Dynamic positioning based on parameter

      // FIXED: Dynamic margin based on position to avoid status bar or bottom nav clipping
      margin: position == SnackPosition.TOP
          ? const EdgeInsets.fromLTRB(16, 16, 16, 0)
          : const EdgeInsets.fromLTRB(16, 0, 16, 24),
      padding: EdgeInsets.zero,

      // Overriding messageText allows us to completely inject your precise layout tree
      messageText: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: statusColor.withOpacity(0.2),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 16,
              offset: position == SnackPosition.TOP
                  ? const Offset(0, 4)
                  : const Offset(0, -4), // Inverts shadow direction depending on where it appears
            ),
          ],
        ),
        child: Row(
          children: [
            // Left-side dynamic semantic indicator icon
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: statusColor, size: 22),
            ),
            const SizedBox(width: 14),

            // Text Content Frame
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (title != null) ...[
                    Text(
                      title,
                      style: const TextStyle(
                        color: AppColors.primary,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.2,
                      ),
                    ),
                    const SizedBox(height: 2),
                  ],
                  Text(
                    message,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      height: 1.3,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}