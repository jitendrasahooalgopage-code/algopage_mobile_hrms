import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../core/widgets/custom_app_bar.dart';
import '../controller/leave_controller.dart';
import 'widgets/leave_form_bottom_sheet.dart';
import 'widgets/leave_history_card.dart';
import 'widgets/leave_history_shimmer.dart'; // Import path for the shimmer file

class LeaveView extends GetView<LeaveController> {
  const LeaveView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(
        title: "Leave Management",
        showBackButton: true,
      ),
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

            _buildSectionTitle("LEAVE APPLICATION HISTORY"),
            const SizedBox(height: 12),

            // --- REACTIVE STATE EVALUATION TREE ---
            Obx(() {
              if (controller.isHistoryLoading.value) {
                return const LeaveHistoryShimmer();
              }
              return LeaveHistoryList(records: controller.leaveList);
            }),
          ],
        ),
      ),
    );
  }

  void _openApplyLeaveBottomSheet(BuildContext context) {
    Get.bottomSheet(
      LeaveFormBottomSheet(controller: controller),
      isScrollControlled: true,
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(color: AppColors.textSecondary, fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 0.8),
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
        style: TextStyle(color: isSelected ? Colors.white : AppColors.textSecondary, fontSize: 12, fontWeight: FontWeight.bold),
      ),
    );
  }
}