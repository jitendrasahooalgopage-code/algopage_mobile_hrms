import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../models/home_model.dart';

class RecentActivityList extends StatelessWidget {
  final List<RecentActivityLog> logs;
  const RecentActivityList({super.key, required this.logs});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: logs.length,
      separatorBuilder: (_, __) => const Padding(
        padding: EdgeInsets.only(left: 64),
        child: Divider(height: 1, thickness: 0.6, color: AppColors.divider),
      ),
      itemBuilder: (context, index) => _buildActivityRow(logs[index]),
    );
  }

  Widget _buildActivityRow(RecentActivityLog log) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          // Specialized Left Action Rounded Shape Accent
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: log.badgeColor.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(log.icon, color: log.badgeColor, size: 18),
          ),
          const SizedBox(width: 14),

          // Activity Context Messaging
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  log.title,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  log.subtitle,
                  style: TextStyle(
                    color: AppColors.textSecondary.withOpacity(0.8),
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),

          // Timestamp Label String
          Text(
            log.timeString,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
