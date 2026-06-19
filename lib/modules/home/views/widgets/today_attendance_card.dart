import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../models/home_model.dart';

class TodayAttendanceCard extends StatelessWidget {
  final TodayAttendanceStatus status;
  const TodayAttendanceCard({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.divider.withOpacity(0.3)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Circular Progress Timeline indicator block
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 64,
                height: 64,
                child: CircularProgressIndicator(
                  value: status.workingProgress,
                  strokeWidth: 5,
                  backgroundColor: AppColors.progressBackground,
                  color: AppColors.secondary,
                ),
              ),
              Icon(
                status.isClockedIn ? Icons.timer_outlined : Icons.timer_off_outlined,
                color: AppColors.primary,
                size: 24,
              ),
            ],
          ),
          const SizedBox(width: 18),

          // Core Metrics Data Columns
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  status.totalHoursWorked,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _buildTimeCol("CLOCK IN", status.clockInTime ?? "--:--"),
                    Container(width: 1, height: 24, color: AppColors.divider, margin: const EdgeInsets.symmetric(horizontal: 16)),
                    _buildTimeCol("CLOCK OUT", status.clockOutTime ?? "--:--"),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeCol(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 9,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: TextStyle(
            color: value == "Pending" ? AppColors.secondary : AppColors.textPrimary,
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}