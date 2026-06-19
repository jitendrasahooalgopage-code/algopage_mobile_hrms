import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../core/widgets/custom_app_bar.dart';
import '../controller/leave_controller.dart';
import 'widgets/leave_form_bottom_sheet.dart';
import 'widgets/leave_history_card.dart'; // Ensure correct mapping file import path matches project structure

class LeaveView extends GetView<LeaveController> {
  const LeaveView({super.key});

  @override
  Widget build(BuildContext context) {
    // Upcoming GET API mock data placeholder template array strings
    final mockLeaveHistory = [
      {
        "title": "Medical Leave",
        "date_range": "Jun 20, 2026",
        "reason": "Fever and doctor advised rest",
        "status": "Pending",
      },
      {
        "title": "Casual Leave",
        "date_range": "May 12, 2026 - May 14, 2026",
        "reason": "Family function attendance",
        "status": "Approved",
      },
      {
        "title": "Medical Leave",
        "date_range": "Mar 04, 2026",
        "reason": "Routine checkup appointment",
        "status": "Rejected",
      },
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(
        title: "Leave Management",
        showBackButton: true,
      ),
      // Fixed bottom persistent premium corporate button action frame
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton.icon(
              onPressed: () => _openApplyLeaveBottomSheet(context),
              icon: const Icon(Icons.add_rounded, color: Colors.white, size: 20),
              label: const Text(
                "Apply For Leave",
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, letterSpacing: 0.2),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                elevation: 2,
                shadowColor: AppColors.primary.withOpacity(0.25),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- SECTION 1: FILTER CLASSIFICATION CHIPS ---
            _buildSectionTitle("FILTER RECORDS"),
            const SizedBox(height: 10),
            Row(
              children: [
                _buildFilterChip("All", isSelected: true),
                const SizedBox(width: 8),
                _buildFilterChip("Approved", isSelected: false),
                const SizedBox(width: 8),
                _buildFilterChip("Pending", isSelected: false),
              ],
            ),
            const SizedBox(height: 24),

            // --- SECTION 2: CLEAN LOGS LIST VIEW ---
            _buildSectionTitle("LEAVE APPLICATION HISTORY"),
            const SizedBox(height: 12),
            LeaveHistoryList(records: mockLeaveHistory),
          ],
        ),
      ),
    );
  }

  void _openApplyLeaveBottomSheet(BuildContext context) {
    Get.bottomSheet(
      LeaveFormBottomSheet(controller: controller,),
      isScrollControlled: true, // Crucial parameter allows text input viewport expansion without overflow bugs
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: AppColors.textSecondary,
        fontSize: 11,
        fontWeight: FontWeight.w800,
        letterSpacing: 0.8,
      ),
    );
  }

  Widget _buildFilterChip(String label, {required bool isSelected}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primary : AppColors.cardBackground,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isSelected ? Colors.transparent : AppColors.divider.withOpacity(0.5)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.white : AppColors.textSecondary,
          fontSize: 12,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
        ),
      ),
    );
  }
}