import 'package:algopage_hrms/modules/notification/views/widgets/filter_chips_bar.dart';
import 'package:algopage_hrms/modules/notification/views/widgets/notification_card_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../core/widgets/custom_app_bar.dart';
import '../controller/notification_controller.dart';


class NotificationsView extends GetView<NotificationsController> {
  const NotificationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: "Algopage",
        showBackButton: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined, color: AppColors.textPrimary),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --- HEADER EXPLANATORY ROW ---
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Notifications",
                        style: TextStyle(color: AppColors.textPrimary, fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Stay updated with company and personal alerts",
                        style: TextStyle(color: AppColors.textSecondary.withOpacity(0.9), fontSize: 13, height: 1.3),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                OutlinedButton(
                  onPressed: () => controller.markAllAsRead(),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.divider),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  ),
                  child: const Text(
                    "Mark all as\nread",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.textPrimary, fontSize: 11, fontWeight: FontWeight.bold, height: 1.2),
                  ),
                )
              ],
            ),
          ),

          // --- HORIZONTAL CHIPS SCROLLER ---
          const FilterChipsBar(),
          const SizedBox(height: 12),

          // --- VERTICAL CARD CONTAINER SLATE ---
          Expanded(
            child: Obx(() {
              final items = controller.filteredNotifications;
              if (items.isEmpty) {
                return const Center(child: Text("No notifications found", style: TextStyle(color: AppColors.textSecondary)));
              }
              return ListView.separated(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
                physics: const BouncingScrollPhysics(),
                itemCount: items.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, index) => NotificationCardItem(item: items[index]),
              );
            }),
          ),
        ],
      ),
    );
  }
}