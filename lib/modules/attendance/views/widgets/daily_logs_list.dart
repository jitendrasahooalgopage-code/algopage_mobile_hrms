import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../model/attendance_history_model.dart';

class DailyLogsList extends StatelessWidget {
  final List<DailyLogItem> logs;
  const DailyLogsList({super.key, required this.logs});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: logs.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) => _buildLogCard(logs[index]),
    );
  }

  Widget _buildLogCard(DailyLogItem item) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.divider.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(item.dateString, style: const TextStyle(color: AppColors.textPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
              const Icon(Icons.chevron_right_rounded, color: AppColors.textSecondary, size: 20),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              _buildStatusBadge(item.status),
              if (item.workHours != null) ...[
                const SizedBox(width: 12),
                Text(item.workHours!, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12, fontWeight: FontWeight.w500)),
              ]
            ],
          ),
          if (item.status == LogStatus.absent) ...[
            const SizedBox(height: 14),
            Row(
              children: const [
                Icon(Icons.info_outline_rounded, size: 14, color: AppColors.error),
                SizedBox(width: 6),
                Text("No log data found for this date.", style: TextStyle(color: AppColors.error, fontSize: 11, fontWeight: FontWeight.w500)),
              ],
            )
          ] else if (item.clockIn != null && item.clockOut != null) ...[
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: _buildTimeStampRow(Icons.login_rounded, "CLOCK IN", item.clockIn!, const Color(0xFFE0F2FE), const Color(0xFF0369A1))),
                const SizedBox(width: 16),
                Expanded(child: _buildTimeStampRow(Icons.logout_rounded, "CLOCK OUT", item.clockOut!, const Color(0xFFF1F5F9), const Color(0xFF475569))),
              ],
            )
          ]
        ],
      ),
    );
  }

  Widget _buildStatusBadge(LogStatus status) {
    final String label;
    final Color bgColor;
    final Color textColor;

    switch (status) {
      case LogStatus.onTime:
        label = "On Time";
        bgColor = const Color(0xFFCCFBF1);
        textColor = AppColors.secondary;
        break;
      case LogStatus.late:
        label = "Late";
        bgColor = const Color(0xFFFEF3C7);
        textColor = const Color(0xFFD97706);
        break;
      case LogStatus.weekend:
        label = "Weekend";
        bgColor = const Color(0xFFF1F5F9);
        textColor = AppColors.textSecondary;
        break;
      case LogStatus.absent:
        label = "Absent";
        bgColor = const Color(0xFFFFDAD9);
        textColor = const Color(0xFFBA1A1A);
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(20)),
      child: Text(label, style: TextStyle(color: textColor, fontSize: 11, fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildTimeStampRow(IconData icon, String title, String time, Color iconBg, Color iconColor) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: iconBg, shape: BoxShape.circle),
          child: Icon(icon, color: iconColor, size: 16),
        ),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(color: AppColors.textSecondary, fontSize: 9, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
            const SizedBox(height: 2),
            Text(time, style: const TextStyle(color: AppColors.textPrimary, fontSize: 13, fontWeight: FontWeight.bold)),
          ],
        )
      ],
    );
  }
}