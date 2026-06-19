import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../model/notification_model.dart';

class NotificationCardItem extends StatelessWidget {
  final NotificationItem item;
  const NotificationCardItem({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> config = _getCategoryConfig();

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.divider.withOpacity(0.3)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon Block
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: config['bgColor'], borderRadius: BorderRadius.circular(10)),
            child: Icon(config['icon'], color: config['iconColor'], size: 20),
          ),
          const SizedBox(width: 14),

          // Content Blocks
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        item.title,
                        style: const TextStyle(color: AppColors.textPrimary, fontSize: 14, fontWeight: FontWeight.w700, letterSpacing: -0.1),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      item.timeAgo,
                      style: TextStyle(color: AppColors.textSecondary.withOpacity(0.7), fontSize: 10, fontWeight: FontWeight.w500),
                    ),
                    if (item.isUnread) ...[
                      const SizedBox(width: 4),
                      Container(width: 6, height: 6, decoration: const BoxDecoration(color: AppColors.error, shape: BoxShape.circle)),
                    ]
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  item.description,
                  style: TextStyle(color: AppColors.textSecondary, fontSize: 12, height: 1.35, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(color: AppColors.background, borderRadius: BorderRadius.circular(4)),
                  child: Text(
                    config['label'],
                    style: TextStyle(color: AppColors.textSecondary.withOpacity(0.8), fontSize: 9, fontWeight: FontWeight.bold, letterSpacing: 0.5),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Map<String, dynamic> _getCategoryConfig() {
    switch (item.category) {
      case NotificationCategory.policy:
        return {'label': 'POLICY', 'icon': Icons.shield_outlined, 'bgColor': const Color(0xFFE0E7FF), 'iconColor': const Color(0xFF3730A3)};
      case NotificationCategory.personal:
        return {'label': 'PERSONAL', 'icon': Icons.account_balance_wallet_outlined, 'bgColor': const Color(0xFFE6F4EA), 'iconColor': AppColors.secondary};
      case NotificationCategory.holiday:
        return {'label': 'HOLIDAY', 'icon': Icons.celebration_outlined, 'bgColor': const Color(0xFFEFF6FF), 'iconColor': const Color(0xFF1D4ED8)};
      case NotificationCategory.system:
        return {'label': 'SYSTEM', 'icon': Icons.shield_moon_outlined, 'bgColor': const Color(0xFFF3F4F6), 'iconColor': const Color(0xFF4B5563)};
      case NotificationCategory.leaves:
        return {'label': 'PERSONAL', 'icon': Icons.calendar_today_outlined, 'bgColor': const Color(0xFFFEE2E2), 'iconColor': AppColors.error};
    }
  }
}