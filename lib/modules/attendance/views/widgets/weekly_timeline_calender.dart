import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../model/attendance_history_demo_model.dart';

class WeeklyTimelineCalendar extends StatelessWidget {
  final List<WeeklyLogDay> days;
  const WeeklyTimelineCalendar({super.key, required this.days});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text("WEEK OF OCT 23", style: TextStyle(color: AppColors.textPrimary, fontSize: 12, fontWeight: FontWeight.w700, letterSpacing: 0.5)),
            Row(
              children: const [
                Text("Month View", style: TextStyle(color: AppColors.textPrimary, fontSize: 12, fontWeight: FontWeight.w600)),
                Icon(Icons.keyboard_arrow_down_rounded, color: AppColors.textPrimary, size: 18),
              ],
            )
          ],
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: days.map((day) => _buildDayItem(day)).toList(),
        )
      ],
    );
  }

  Widget _buildDayItem(WeeklyLogDay day) {
    final textColor = day.isSelected ? Colors.white : AppColors.textSecondary;

    return Container(
      width: 52,
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: day.isSelected ? AppColors.primary : AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: day.isSelected ? Colors.transparent : AppColors.divider.withOpacity(0.4)),
      ),
      child: Column(
        children: [
          Text(day.dayName, style: TextStyle(color: textColor, fontSize: 11, fontWeight: FontWeight.w500)),
          const SizedBox(height: 4),
          Text(day.dayNumber, style: TextStyle(color: day.isSelected ? Colors.white : AppColors.textPrimary, fontSize: 14, fontWeight: FontWeight.bold)),
          if (day.hasLog) ...[
            const SizedBox(height: 4),
            Container(width: 4, height: 4, decoration: BoxDecoration(color: day.isSelected ? Colors.white : AppColors.primary, shape: BoxShape.circle)),
          ]
        ],
      ),
    );
  }
}