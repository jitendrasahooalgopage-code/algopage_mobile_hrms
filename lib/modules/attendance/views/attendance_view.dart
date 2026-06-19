import 'package:algopage_hrms/modules/attendance/views/widgets/attendance_button.dart';
import 'package:algopage_hrms/modules/attendance/views/widgets/daily_logs_list.dart';
import 'package:algopage_hrms/modules/attendance/views/widgets/summary_metrics_card.dart';
import 'package:algopage_hrms/modules/attendance/views/widgets/weekly_timeline_calender.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../core/widgets/custom_app_bar.dart';
import '../controller/attendance_controller.dart';
import '../model/attendance_history_model.dart';

class AttendanceView extends GetView<AttendanceController> {
  const AttendanceView({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy Data Mocking to feed parameters (Replace with controller.observables)
    const summaryData = AttendanceSummary(
      avgWorkHours: "8h 15m",
      avgWorkProgress: 0.75,
      onTimePercentage: 94,
      onTimeProgress: 0.94,
      totalDaysWorked: 22,
      targetDays: 22,
    );

    final weeklyDays = [
      const WeeklyLogDay(dayName: "Sun", dayNumber: "22"),
      const WeeklyLogDay(
        dayName: "Mon",
        dayNumber: "23",
        isSelected: true,
        hasLog: true,
      ),
      const WeeklyLogDay(dayName: "Tue", dayNumber: "24"),
      const WeeklyLogDay(dayName: "Wed", dayNumber: "25"),
      const WeeklyLogDay(dayName: "Thu", dayNumber: "26"),
      const WeeklyLogDay(dayName: "Fri", dayNumber: "27"),
    ];

    final dailyLogs = [
      const DailyLogItem(
        dateString: "Oct 23, Mon",
        status: LogStatus.onTime,
        workHours: "8h 48m",
        clockIn: "08:42 AM",
        clockOut: "05:30 PM",
      ),
      const DailyLogItem(dateString: "Oct 22, Sun", status: LogStatus.weekend),
      const DailyLogItem(dateString: "Oct 21, Sat", status: LogStatus.absent),
      const DailyLogItem(
        dateString: "Oct 20, Fri",
        status: LogStatus.late,
        workHours: "9h 15m",
        clockIn: "09:12 AM",
        clockOut: "06:27 PM",
      ),
    ];

    return Scaffold(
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
        ), // Safe bottom nav spacer
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AttendanceButton(),
            const SizedBox(height: 16),
            SummaryMetricsGrid(summary: summaryData),
            const SizedBox(height: 24),
            WeeklyTimelineCalendar(days: weeklyDays),
            const SizedBox(height: 24),
            _buildSectionTitle("DAILY LOGS"),
            const SizedBox(height: 12),
            DailyLogsList(logs: dailyLogs),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: AppColors.textSecondary,
        fontSize: 11,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.8,
      ),
    );
  }
}
