import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class LeaveHistoryList extends StatelessWidget {
  final List<Map<String, dynamic>> records;
  const LeaveHistoryList({super.key, required this.records});

  @override
  Widget build(BuildContext context) {
    if (records.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        alignment: Alignment.center,
        child: const Text("No prior leave applications logged.", style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: records.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final item = records[index];
        final status = item['status'] ?? 'Pending';
        final statusConfig = _getStatusBadgeConfig(status);

        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.divider.withOpacity(0.3)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    item['title'] ?? 'Leave Request',
                    style: const TextStyle(color: AppColors.textPrimary, fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: statusConfig['bgColor'],
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      status,
                      style: TextStyle(color: statusConfig['textColor'], fontSize: 11, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  const Icon(Icons.calendar_today_outlined, size: 13, color: AppColors.textSecondary),
                  const SizedBox(width: 6),
                  Text(
                    item['date_range'] ?? '--/--/----',
                    style: const TextStyle(color: AppColors.textSecondary, fontSize: 12, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                item['reason'] ?? '',
                style: TextStyle(color: AppColors.textSecondary.withOpacity(0.9), fontSize: 12, height: 1.3),
              ),
            ],
          ),
        );
      },
    );
  }

  Map<String, Color> _getStatusBadgeConfig(String status) {
    switch (status.toLowerCase()) {
      case 'approved':
        return {
          'bgColor': const Color(0xFFE6F4EA),
          'textColor': AppColors.secondary,
        };
      case 'rejected':
        return {
          'bgColor': const Color(0xFFFFDAD9),
          'textColor': const Color(0xFFBA1A1A),
        };
      default: // Pending state defaults
        return {
          'bgColor': const Color(0xFFFEF3C7),
          'textColor': const Color(0xFFD97706),
        };
    }
  }
}