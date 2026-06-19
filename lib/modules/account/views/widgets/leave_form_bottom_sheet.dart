import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../../controller/leave_controller.dart';

class LeaveFormBottomSheet extends StatelessWidget {
  final LeaveController controller;

  const LeaveFormBottomSheet({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        20,
        12,
        20,
        MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      decoration: const BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Form(
        key: controller.formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Centered Drag Handle indicator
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

              const Text(
                "Request New Leave",
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(height: 20),

              // --- NEW: LEAVE TYPE DROPDOWN COMPONENT FIELD ---
              _buildFormLabel("Leave Type"),
              const SizedBox(height: 6),
              Obx(() => Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<int>(
                    value: controller.selectedLeaveType.value,
                    isExpanded: true,
                    icon: const Icon(Icons.expand_more_rounded, color: AppColors.textSecondary),
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                    items: controller.leaveTypes.map((type) {
                      return DropdownMenuItem<int>(
                        value: type["id"] as int,
                        child: Text(type["name"] as String),
                      );
                    }).toList(),
                    onChanged: controller.changeLeaveType,
                  ),
                ),
              )),
              const SizedBox(height: 18),

              _buildFormLabel("Leave Title"),
              const SizedBox(height: 6),
              TextFormField(
                controller: controller.titleController,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
                decoration: _inputDecoration(
                  "e.g., Annual Medical Leave",
                  Icons.badge_outlined,
                ),
                validator: (value) => value == null || value.trim().isEmpty
                    ? "Title reference is required"
                    : null,
              ),
              const SizedBox(height: 18),

              _buildFormLabel("Duration Bounds"),
              const SizedBox(height: 6),
              Obx(() {
                final hasDates =
                    controller.startDate.value != null &&
                        controller.endDate.value != null;
                final displayTimeline = hasDates
                    ? "${controller.startDateString}   ➡   ${controller.endDateString}"
                    : "Select Start and End Dates";

                return InkWell(
                  onTap: () => controller.pickDateRange(context),
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.calendar_today_rounded,
                          color: AppColors.textSecondary,
                          size: 20,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            displayTimeline,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: hasDates
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                              color: hasDates
                                  ? AppColors.textPrimary
                                  : AppColors.textSecondary,
                            ),
                          ),
                        ),
                        const Icon(
                          Icons.expand_more_rounded,
                          color: AppColors.textSecondary,
                          size: 20,
                        ),
                      ],
                    ),
                  ),
                );
              }),
              const SizedBox(height: 18),

              _buildFormLabel("Reason / Remarks"),
              const SizedBox(height: 6),
              TextFormField(
                controller: controller.reasonController,
                maxLines: 3,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                ),
                decoration: _inputDecoration(
                  "Provide explicit explanation for leave context...",
                  Icons.edit_note_rounded,
                ),
                validator: (value) => value == null || value.trim().isEmpty
                    ? "Please state your reason"
                    : null,
              ),
              const SizedBox(height: 24),

              Obx(
                    () => SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: controller.isLoading.value
                        ? null
                        : () async {
                      await controller.applyLeave();
                      if (!controller.isLoading.value &&
                          controller.startDate.value != null &&
                          controller.endDate.value != null &&
                          controller.titleController.text.isNotEmpty &&
                          controller.reasonController.text.isNotEmpty) {
                        Get.back();
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: controller.isLoading.value
                        ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                        : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.send_rounded, size: 16),
                        SizedBox(width: 8),
                        Text(
                          "Submit Application Form",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFormLabel(String label) {
    return Text(
      label,
      style: const TextStyle(
        color: AppColors.textPrimary,
        fontSize: 13,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  InputDecoration _inputDecoration(String hint, IconData prefixIcon) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        color: AppColors.textSecondary,
        fontSize: 13,
        fontWeight: FontWeight.w400,
      ),
      prefixIcon: Icon(prefixIcon, color: AppColors.textSecondary, size: 20),
      filled: true,
      fillColor: AppColors.background,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.primary, width: 1),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.redAccent, width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
      ),
    );
  }
}