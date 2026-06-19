import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../routes/app_routes.dart';
import '../../models/profile_model.dart';

class SettingsPreferencesCard extends StatelessWidget {
  final User user;

  const SettingsPreferencesCard({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.divider.withOpacity(0.4)),
      ),
      child: Material(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
        child: Column(
          children: [
            _buildNavigationRow(
              Icons.lock_outline_rounded,
              "Password & Security",
            ),
            _buildNavigationRow(
              Icons.leave_bags_at_home,
              "Leave Section",
              onTap: () => Get.toNamed(AppRoutes.LEAVE),
            ),
            _buildNavigationRow(Icons.help_outline_rounded, "Help Center"),
            _buildNavigationRow(
              Icons.verified_user_outlined,
              "HR Policies",
              isLast: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavigationRow(
    IconData icon,
    String title, {
    bool isLast = false,
    VoidCallback? onTap,
  }) {
    return Column(
      children: [
        ListTile(
          leading: Icon(icon, color: AppColors.textSecondary, size: 22),
          title: Text(
            title,
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          trailing: const Icon(
            Icons.chevron_right,
            color: AppColors.divider,
            size: 20,
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 2,
          ),
          onTap: onTap,
        ),
        if (!isLast)
          const Padding(
            padding: EdgeInsets.only(left: 16),
            child: Divider(height: 1, thickness: 0.8, color: AppColors.divider),
          ),
      ],
    );
  }
}
