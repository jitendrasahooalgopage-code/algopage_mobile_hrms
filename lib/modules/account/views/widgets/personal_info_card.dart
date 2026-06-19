import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../models/profile_model.dart';

class PersonalInfoCard extends StatelessWidget {
  final User user;

  const PersonalInfoCard({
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
        children: [
          _buildInfoRow(Icons.email_outlined, "Email", "${user.email}"),
          const Divider(height: 24, thickness: 0.8, color: AppColors.divider),
          _buildInfoRow(Icons.phone_outlined, "Phone", "${user.phone}"),
          const Divider(height: 24, thickness: 0.8, color: AppColors.divider),
          _buildInfoRow(Icons.business_center_outlined, "Department", "Product Design"),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: AppColors.primary, size: 20),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(color: AppColors.textSecondary, fontSize: 11),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  color: Colors.black87,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        )
      ],
    );
  }
}