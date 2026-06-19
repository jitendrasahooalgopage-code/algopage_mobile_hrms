import 'package:algopage_hrms/modules/home/views/widgets/home_greeting_header.dart';
import 'package:algopage_hrms/modules/home/views/widgets/recent_activity_list.dart';
import 'package:algopage_hrms/modules/home/views/widgets/today_attendance_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../core/widgets/custom_app_bar.dart';
import '../../../routes/app_routes.dart';
import '../controller/home_controller.dart';
import '../models/home_model.dart';


class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock Data Instances (Map directly to controller runtime values in production)
    const todayStatus = TodayAttendanceStatus(
      clockInTime: "08:42 AM",
      clockOutTime: "Pending",
      workingProgress: 0.68,
      totalHoursWorked: "5h 45m Today",
      isClockedIn: true,
    );

    final activities = [
      const RecentActivityLog(
        title: "Punch In Success",
        subtitle: "Office Geo-fenced Area Access",
        timeString: "08:42 AM",
        icon: Icons.login_rounded,
        badgeColor: AppColors.secondary,
      ),
      const RecentActivityLog(
        title: "Leave Approved",
        subtitle: "Casual Leave Request • 1 Day",
        timeString: "Yesterday",
        icon: Icons.assignment_turned_in_outlined,
        badgeColor: AppColors.primary,
      ),
      const RecentActivityLog(
        title: "Salary Slip Released",
        subtitle: "Statement processed for May 2026",
        timeString: "2 days ago",
        icon: Icons.receipt_long_rounded,
        badgeColor: Colors.amber,
      ),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: "WorkForce Dashboard",
        showBackButton: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none_rounded, color: AppColors.textPrimary),
            onPressed: () {
              Get.toNamed(AppRoutes.NOTIFICATION);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        // 110dp bottom padding respects the underlying presence of the floating bottom navigation bar
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 110),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const HomeGreetingHeader(userName: "Alexander"),
            const SizedBox(height: 20),

            _buildSectionLabel("TODAY'S TIMELINE"),
            const SizedBox(height: 10),
            TodayAttendanceCard(status: todayStatus),
            const SizedBox(height: 28),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildSectionLabel("RECENT ACTIVITIES"),
                GestureDetector(
                  onTap: () {},
                  child: const Text(
                    "View All",
                    style: TextStyle(
                      color: AppColors.primary,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            RecentActivityList(logs: activities),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: AppColors.textSecondary,
        fontSize: 11,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.8,
      ),
    );
  }
}