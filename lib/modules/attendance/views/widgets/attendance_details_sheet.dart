import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/date_time_extensions.dart';
import '../../model/attendance_history_model.dart';

class AttendanceDetailsSheet extends StatelessWidget {
  final Records record;

  const AttendanceDetailsSheet({super.key, required this.record});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        20,
        12,
        20,
        MediaQuery.of(context).padding.bottom + 24,
      ),
      decoration: const BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                color: AppColors.divider,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          Text(
            "${record.checkinAt.toFormattedLogDate()} - Log Details",
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.bold,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 20),

          // 1. Precise Check-In Metrics Card Block
          _buildDetailedMetricRow(
            icon: Icons.login_rounded,
            iconColor: const Color(0xFF0369A1),
            bgColor: const Color(0xFFE0F2FE),
            title: "CHECK IN SESSION",
            time: record.checkinAt.toFormattedLogTime(),
            statusTag: record.checkinStatus,
            address: record.checkinLocation?.address,
          ),
          const SizedBox(height: 16),

          // 2. Precise Check-Out Metrics Card Block
          _buildDetailedMetricRow(
            icon: Icons.logout_rounded,
            iconColor: const Color(0xFF475569),
            bgColor: const Color(0xFFF1F5F9),
            title: "CHECK OUT SESSION",
            time: record.checkoutAt.toFormattedLogTime(),
            statusTag: record.checkoutStatus,
            address: record.checkoutLocation?.address,
          ),
          const Divider(height: 32, thickness: 0.6),

          // 3. Technical Network System Details Footer Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildMetaPill("Device", record.device?.type ?? "Mobile"),
              _buildMetaPill("Platform", record.device?.platform ?? "Android"),
              _buildMetaPill("IP Address", record.ipAddress ?? "---"),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDetailedMetricRow({
    required IconData icon,
    required Color iconColor,
    required Color bgColor,
    required String title,
    required String time,
    required String? statusTag,
    required String? address,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
          child: Icon(icon, color: iconColor, size: 18),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                  if (statusTag != null && statusTag.isNotEmpty) ...[
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: iconColor.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        statusTag.toUpperCase(),
                        style: TextStyle(
                          color: iconColor,
                          fontSize: 8,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 2),
              Text(
                time,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (address != null && address.isNotEmpty) ...[
                const SizedBox(height: 6),
                Text(
                  address,
                  style: TextStyle(
                    color: AppColors.textSecondary.withOpacity(0.85),
                    fontSize: 11,
                    height: 1.35,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMetaPill(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: AppColors.textSecondary.withOpacity(0.5),
            fontSize: 9,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
