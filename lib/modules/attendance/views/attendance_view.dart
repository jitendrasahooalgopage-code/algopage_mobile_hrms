import 'package:algopage_hrms/modules/account/views/widgets/leave_history_shimmer.dart';
import 'package:algopage_hrms/modules/attendance/views/widgets/attendance_button.dart';
import 'package:algopage_hrms/modules/attendance/views/widgets/attendance_loading_overlay.dart';
import 'package:algopage_hrms/modules/attendance/views/widgets/daily_logs_list.dart';
import 'package:algopage_hrms/modules/attendance/views/widgets/summary_metrics_card.dart';
import 'package:algopage_hrms/modules/attendance/views/widgets/summary_metrics_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../core/widgets/custom_app_bar.dart';
import '../controller/attendance_controller.dart';

class AttendanceView extends GetView<AttendanceController> {
  const AttendanceView({super.key});

  @override
  Widget build(BuildContext context) {
    // Premium Mock Wrapper Summary data structure (Bind to controller properties if available later)


    return Stack(
      children: [
        Scaffold(
          backgroundColor: AppColors.background,
          appBar: CustomAppBar(
            title: "Attendance Logs",
            showBackButton: false,
            actions: [
              IconButton(
                icon: const Icon(
                  Icons.filter_list_rounded,
                  color: AppColors.textPrimary,
                ),
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(
                  Icons.settings_outlined,
                  color: AppColors.textPrimary,
                ),
                onPressed: () {},
              ),
            ],
          ),
          body: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(
              16,
              12,
              16,
              110,
            ), // Safe bottom navigation spacer padding
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AttendanceButton(controller: controller),
                const SizedBox(height: 16),

                Obx(() {
                  if (controller.isHistoryLoading.value) {
                    return const SummaryMetricsShimmer();
                  }
                  // Pulling nested property summary maps straight out of reactive API data targets
                  return SummaryMetricsGrid(
                    summary: controller
                        .attendanceHistoryResponse
                        .value
                        ?.data
                        ?.summary,
                  );
                }),
                const SizedBox(height: 12),

                // --- PREMIUM SECTION TITLE & DATE RANGE ROW PICKER ---
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildSectionTitle("DAILY LOGS"),

                    // Reactive Selector Button Shell
                    Obx(() {
                      final hasDates =
                          controller.historyStartDate.value != null &&
                          controller.historyEndDate.value != null;

                      final String dateRangeDisplay = hasDates
                          ? "${DateFormat('MMM dd').format(controller.historyStartDate.value!)} - ${DateFormat('MMM dd').format(controller.historyEndDate.value!)}"
                          : "Select Range";

                      return InkWell(
                        onTap: () => controller.updateHistoryDateRange(context),
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.cardBackground,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: AppColors.divider.withOpacity(0.4),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.calendar_today_rounded,
                                color: AppColors.primary,
                                size: 12,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                dateRangeDisplay,
                                style: const TextStyle(
                                  color: AppColors.textPrimary,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(width: 2),
                              const Icon(
                                Icons.arrow_drop_down_rounded,
                                color: AppColors.textSecondary,
                                size: 16,
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                  ],
                ),
                const SizedBox(height: 12),

                // --- REACTIVE DATA LIST GENERATION LAYER ---
                Obx(() {
                  if (controller.isHistoryLoading.value) {
                    return const Padding(
                      padding: EdgeInsets.symmetric(vertical: 40),
                      child: LeaveHistoryShimmer(),
                    );
                  }
                  return DailyLogsList(logs: controller.historyRecords);
                }),
              ],
            ),
          ),
        ),

        // Screen-wide translucent blur loader overlay layer frame tracking controller streams
        Obx(() {
          if (controller.isActionLoading.value) {
            return AttendanceLoadingOverlay(
              currentStep: controller.currentLoadingStep.value,
            );
          }
          return const SizedBox.shrink();
        }),
      ],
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
}
