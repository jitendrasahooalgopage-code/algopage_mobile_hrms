import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/date_time_extensions.dart';
import '../../model/attendance_history_model.dart';
import 'attendance_details_sheet.dart'; // Import path for the details sheet file

class DailyLogsList extends StatelessWidget {
  final List<Records> logs;

  const DailyLogsList({super.key, required this.logs});

  @override
  Widget build(BuildContext context) {
    if (logs.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(32),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.divider.withOpacity(0.3)),
        ),
        child: const Text(
          "No logs found within the selected date range.",
          style: TextStyle(color: AppColors.textSecondary, fontSize: 13, fontWeight: FontWeight.w500),
        ),
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: logs.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) => _buildLogCard(logs[index], context),
    );
  }

  Widget _buildLogCard(Records item, BuildContext context) {
    final String statusLabel = item.status ?? 'Absent';
    final bool isAbsent = statusLabel.toLowerCase() == 'absent';

    final String checkInTime = item.checkinAt.toFormattedLogTime();
    final String checkOutTime = item.checkoutAt.toFormattedLogTime();

    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.divider.withOpacity(0.3)),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        // Open the high-end details panel on tap (if they aren't absent)
        onTap: isAbsent ? null : () => _showLogDetailsBottomSheet(context, item),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    item.checkinAt.toFormattedLogDate(),
                    style: const TextStyle(color: AppColors.textPrimary, fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  // Added a clean trailing locator icon to hint that it's clickable
                  if (!isAbsent)
                    Icon(Icons.arrow_forward_ios_rounded, color: AppColors.textSecondary.withOpacity(0.5), size: 14),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  _buildStatusBadge(statusLabel),
                  if (item.sessionDuration != null && item.sessionDuration!.isNotEmpty) ...[
                    const SizedBox(width: 12),
                    Text(
                      item.sessionDuration!,
                      style: const TextStyle(color: AppColors.textSecondary, fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                  ]
                ],
              ),
              if (isAbsent) ...[
                const SizedBox(height: 14),
                Row(
                  children: const [
                    Icon(Icons.info_outline_rounded, size: 14, color: AppColors.error),
                    SizedBox(width: 6),
                    Text("No log data found for this date.", style: TextStyle(color: AppColors.error, fontSize: 11, fontWeight: FontWeight.w500)),
                  ],
                )
              ] else ...[
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(child: _buildTimeStampRow(Icons.login_rounded, "CHECK IN", checkInTime, const Color(0xFFE0F2FE), const Color(0xFF0369A1))),
                    const SizedBox(width: 16),
                    Expanded(child: _buildTimeStampRow(Icons.logout_rounded, "CHECK OUT", checkOutTime, const Color(0xFFF1F5F9), const Color(0xFF475569))),
                  ],
                )
              ]
            ],
          ),
        ),
      ),
    );
  }

  void _showLogDetailsBottomSheet(BuildContext context, Records record) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => AttendanceDetailsSheet(record: record),
    );
  }

  Widget _buildStatusBadge(String status) {
    String label = status.toUpperCase();
    Color bgColor = const Color(0xFFF1F5F9);
    Color textColor = AppColors.textSecondary;

    switch (status.toLowerCase()) {
      case 'completed':
      case 'on time':
        label = "Completed";
        bgColor = const Color(0xFFCCFBF1);
        textColor = AppColors.secondary;
        break;
      case 'late':
        label = "Late";
        bgColor = const Color(0xFFFEF3C7);
        textColor = const Color(0xFFD97706);
        break;
      case 'weekend':
        label = "Weekend";
        break;
      case 'absent':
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