import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../model/attendance_history_model.dart';

class SummaryMetricsGrid extends StatelessWidget {
  final Summary? summary;

  const SummaryMetricsGrid({super.key, required this.summary});

  @override
  Widget build(BuildContext context) {
    // Graceful fallbacks if the API summary object payload arrives null
    final int totalRecords = summary?.totalRecords ?? 0;

    // Dynamic percentage calculation mapping
    // Hardcoded target limit is set to 22 working shifts for example progress ratios
    const int targetShiftsLimit = 22;
    final double logProgressRatio = (totalRecords / targetShiftsLimit).clamp(
      0.0,
      1.0,
    );

    return Column(
      children: [
        // Card 1: Master Banner Section Card
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.divider.withOpacity(0.3)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Total Check in - out",
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  RichText(
                    text: TextSpan(
                      text: "$totalRecords/$targetShiftsLimit ",
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      children: [
                        TextSpan(
                          text: logProgressRatio >= 1.0
                              ? "Target reached"
                              : "Active shift cycles",
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.secondary.withOpacity(0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  logProgressRatio >= 1.0
                      ? Icons.verified_outlined
                      : Icons.insights_rounded,
                  color: AppColors.secondary,
                  size: 24,
                ),
              ),
            ],
          ),
        ),
        // Grid Layer Row: Sub-Metric Progress Cards
      ],
    );
  }
}
