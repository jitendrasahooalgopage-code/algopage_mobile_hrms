import 'package:flutter/material.dart';

class TodayAttendanceStatus {
  final String? clockInTime;
  final String? clockOutTime;
  final double workingProgress; // Value between 0.0 and 1.0 for daily timeline ring
  final String totalHoursWorked;
  final bool isClockedIn;

  const TodayAttendanceStatus({
    this.clockInTime,
    this.clockOutTime,
    required this.workingProgress,
    required this.totalHoursWorked,
    required this.isClockedIn,
  });
}

class RecentActivityLog {
  final String title;
  final String subtitle;
  final String timeString;
  final IconData icon;
  final Color badgeColor;

  const RecentActivityLog({
    required this.title,
    required this.subtitle,
    required this.timeString,
    required this.icon,
    required this.badgeColor,
  });
}