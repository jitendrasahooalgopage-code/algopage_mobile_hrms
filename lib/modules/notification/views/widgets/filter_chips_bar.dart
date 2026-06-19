import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../../controller/notification_controller.dart';

class FilterChipsBar extends GetView<NotificationsController> {
  const FilterChipsBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 38,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        physics: const BouncingScrollPhysics(),
        itemCount: controller.filters.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final filterName = controller.filters[index];
          return Obx(() {
            final isSelected = controller.selectedFilter.value == filterName;
            return GestureDetector(
              onTap: () => controller.changeFilter(filterName),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.textPrimary : AppColors.cardBackground,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: isSelected ? Colors.transparent : AppColors.divider.withOpacity(0.5)),
                ),
                child: Center(
                  child: Text(
                    filterName,
                    style: TextStyle(
                      color: isSelected ? AppColors.cardBackground : AppColors.textSecondary,
                      fontSize: 12,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                    ),
                  ),
                ),
              ),
            );
          });
        },
      ),
    );
  }
}