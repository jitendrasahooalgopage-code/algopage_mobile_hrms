import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_colors.dart';
import '../../controller/attendance_controller.dart';

class AttendanceButton extends StatelessWidget {
  final AttendanceController controller;

  const AttendanceButton({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.3),
            blurRadius: 21,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //--- Header Section ---
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  StreamBuilder<DateTime>(
                    stream: Stream.periodic(
                      const Duration(minutes: 1),
                      (_) => DateTime.now(),
                    ),
                    initialData: DateTime.now(),
                    builder: (context, snapshot) {
                      final now = snapshot.data ?? DateTime.now();

                      final liveTimestamp = DateFormat(
                        'MMMM dd, yyyy • hh:mm a',
                      ).format(now);

                      return Text(
                        liveTimestamp,
                        style: TextStyle(
                          color: AppColors.cardBackground.withOpacity(0.65),
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.3,
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Attendance",
                    style: TextStyle(
                      color: AppColors.cardBackground,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Obx(
                () => Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.cardBackground.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(
                      color: AppColors.cardBackground.withOpacity(0.2),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.fiber_manual_record,
                        color: controller.isUserCheckedIn
                            ? Colors.greenAccent
                            : Colors.orangeAccent,
                        size: 10,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        controller.activeStatusLabel,
                        style: const TextStyle(
                          color: AppColors.cardBackground,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          //--- Adaptive Action Buttons Section ---
          Obx(() {
            if (controller.isLoading.value &&
                controller.attendanceStatus.value == null) {
              return const Center(
                child: SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  ),
                ),
              );
            }

            return Row(
              children: [
                // --- RENDER CHECK IN STATE ---
                if (!controller.isUserCheckedIn)
                  Expanded(
                    child: InkWell(
                      // FIXED: Passing null blocks double-taps immediately on the UI engine frame layer
                      onTap: controller.isActionLoading.value
                          ? null
                          : () => controller.executeCheckIn(),
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          color: AppColors.cardBackground,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.06),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Icon(
                              Icons.login_rounded,
                              color: AppColors.primary,
                              size: 18,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              "Check In",
                              style: TextStyle(
                                color: AppColors.primary,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                // --- RENDER CHECK OUT STATE ---
                if (controller.isUserCheckedIn)
                  Expanded(
                    child: InkWell(
                      onTap: controller.isActionLoading.value
                          ? null
                          : () => controller.executeCheckOut(),
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          color: AppColors.cardBackground.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: AppColors.cardBackground.withOpacity(0.25),
                            width: 1,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Icon(
                              Icons.logout_rounded,
                              color: AppColors.cardBackground,
                              size: 18,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              "Check Out",
                              style: TextStyle(
                                color: AppColors.cardBackground,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            );
          }),
        ],
      ),
    );
  }
}
