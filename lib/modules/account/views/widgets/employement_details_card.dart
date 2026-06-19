import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../models/profile_model.dart';

class EmploymentDetailsCard extends StatelessWidget {
  final User user;

  const EmploymentDetailsCard({
    super.key,
    required this.user,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.divider.withOpacity(0.4)),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: _buildDataColumn("Employee ID", "${user.uniqueId}")),
              Expanded(child: _buildDataColumn("Joining Date", "Mar 12, 2021")),
            ],
          ),
          const Divider(height: 24, thickness: 0.8, color: AppColors.divider),
          const Text(
            "Reporting Manager",
            style: TextStyle(color: AppColors.textSecondary, fontSize: 11),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const CircleAvatar(
                radius: 16,
                backgroundImage: NetworkImage('https://i.imgur.com/yV96C6t.png'), // Manager picture asset
              ),
              const SizedBox(width: 12),
              const Text(
                "Sarah Jenkins",
                style: TextStyle(
                  color: Colors.black87,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildDataColumn(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: AppColors.textSecondary, fontSize: 11)),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: Colors.black87,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}