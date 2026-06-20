import 'package:flutter/material.dart';

class AttendanceSummary {
  final String avgWorkHours;
  final double avgWorkProgress; // Value between 0.0 and 1.0 for the progress bar
  final int onTimePercentage;
  final double onTimeProgress;  // Value between 0.0 and 1.0 for the progress bar
  final int totalDaysWorked;
  final int targetDays;

  const AttendanceSummary({
    required this.avgWorkHours,
    required this.avgWorkProgress,
    required this.onTimePercentage,
    required this.onTimeProgress,
    required this.totalDaysWorked,
    required this.targetDays,
  });
}

class WeeklyLogDay {
  final String dayName;
  final String dayNumber;
  final bool isSelected;
  final bool hasLog;

  const WeeklyLogDay({
    required this.dayName,
    required this.dayNumber,
    this.isSelected = false,
    this.hasLog = false,
  });
}

enum LogStatus { onTime, late, weekend, absent }

class DailyLogItem {
  final String dateString;
  final LogStatus status;
  final String? workHours;
  final String? clockIn;
  final String? clockOut;

  const DailyLogItem({
    required this.dateString,
    required this.status,
    this.workHours,
    this.clockIn,
    this.clockOut,
  });
}