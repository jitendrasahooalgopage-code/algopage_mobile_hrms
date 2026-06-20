import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_colors.dart';
import '../../models/leaves_model.dart';

class LeaveHistoryList extends StatelessWidget {
  final List<LeavesData> records;

  const LeaveHistoryList({super.key, required this.records});

  @override
  Widget build(BuildContext context) {
    // --- ENTERPRISE EMPTY TIMELINE PLACEHOLDER ---
    if (records.isEmpty) {
      return Container(
        width: double.infinity,
        margin: const EdgeInsets.only(top: 12),
        padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 16),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.divider.withOpacity(0.3)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.background,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.calendar_month,
                size: 38,
                color: AppColors.textSecondary.withOpacity(0.6),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              "No Leave Records Found",
              style: TextStyle(color: AppColors.textPrimary, fontSize: 15, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 4),
            Text(
              "Your historical submitted leave applications log will show up right here.",
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textSecondary.withOpacity(0.8), fontSize: 12, height: 1.4),
            ),
          ],
        ),
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: records.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final item = records[index];
        final statusLabel = _parseStatusText(item.status);
        final statusConfig = _getStatusBadgeConfig(statusLabel);
        final formattedDateRange = _formatTimelineDisplay(item.startDate, item.endDate);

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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      item.title ?? 'Leave Request',
                      style: const TextStyle(color: AppColors.textPrimary, fontSize: 15, fontWeight: FontWeight.bold, letterSpacing: -0.2),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(color: statusConfig['bgColor'], borderRadius: BorderRadius.circular(20)),
                    child: Text(statusLabel, style: TextStyle(color: statusConfig['textColor'], fontSize: 11, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(Icons.calendar_today_outlined, size: 13, color: AppColors.textSecondary),
                  const SizedBox(width: 6),
                  Text(formattedDateRange, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12, fontWeight: FontWeight.w600)),
                ],
              ),
              if (item.leaveReason != null && item.leaveReason!.isNotEmpty) ...[
                const SizedBox(height: 12),
                Text(item.leaveReason!, style: TextStyle(color: AppColors.textSecondary.withOpacity(0.9), fontSize: 12, height: 1.4, fontWeight: FontWeight.w400)),
              ],
            ],
          ),
        );
      },
    );
  }

  String _parseStatusText(int? statusCode) {
    switch (statusCode) {
      case 1: return 'Approved';
      case 2: return 'Pending';
      default: return 'Rejected';
    }
  }

  Map<String, Color> _getStatusBadgeConfig(String status) {
    switch (status) {
      case 'Approved': return {'bgColor': const Color(0xFFE6F4EA), 'textColor': AppColors.secondary};
      case 'Rejected': return {'bgColor': const Color(0xFFFFDAD9), 'textColor': const Color(0xFFBA1A1A)};
      default: return {'bgColor': const Color(0xFFFEF3C7), 'textColor': const Color(0xFFD97706)};
    }
  }

  String _formatTimelineDisplay(String? start, String? end) {
    if (start == null || end == null) return '--/--/----';
    try {
      final inputFormat = DateFormat('yyyy-MM-dd');
      final outputFormat = DateFormat('MMM dd, yyyy');
      final DateTime parsedStart = inputFormat.parse(start);
      final DateTime parsedEnd = inputFormat.parse(end);

      if (parsedStart.isAtSameMomentAs(parsedEnd)) return outputFormat.format(parsedStart);
      return "${outputFormat.format(parsedStart)}  -  ${outputFormat.format(parsedEnd)}";
    } catch (_) {
      return "$start - $end";
    }
  }
}