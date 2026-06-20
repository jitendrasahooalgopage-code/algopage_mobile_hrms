import 'dart:ui';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

enum LoadingStep {
  initializing,
  fetchingLocation,
  verifyingGeofence,
  syncingData,
}

class AttendanceLoadingOverlay extends StatelessWidget {
  final LoadingStep currentStep;

  const AttendanceLoadingOverlay({
    super.key,
    required this.currentStep,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
        child: Container(
          color: Colors.black.withOpacity(0.35),
          child: Center(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 32),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 30,
                    offset: const Offset(0, 15),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildStepRow(
                    "System initialization",
                    "Validating security protocols",
                    LoadingStep.initializing,
                  ),
                  const SizedBox(height: 16),
                  _buildStepRow(
                    "GPS triangulation",
                    "Acquiring high-precision coordinates",
                    LoadingStep.fetchingLocation,
                  ),
                  const SizedBox(height: 16),
                  _buildStepRow(
                    "Geofence verification",
                    "Checking boundary compliance",
                    LoadingStep.verifyingGeofence,
                  ),
                  const SizedBox(height: 16),
                  _buildStepRow(
                    "Blockchain ledger sync",
                    "Finalizing immutable record",
                    LoadingStep.syncingData,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStepRow(
      String title,
      String subtitle,
      LoadingStep step,
      ) {
    final bool isCompleted = currentStep.index > step.index;
    final bool isActive = currentStep == step;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOutCubic,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isActive
            ? AppColors.primary.withOpacity(0.04)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        border: isActive
            ? Border.all(
          color: AppColors.primary.withOpacity(0.15),
          width: 1,
        )
            : null,
      ),
      child: Row(
        children: [
          // Animated indicator
          AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isCompleted
                  ? AppColors.secondary.withOpacity(0.1)
                  : isActive
                  ? AppColors.primary.withOpacity(0.1)
                  : Colors.grey.withOpacity(0.08),
              border: Border.all(
                color: isCompleted
                    ? AppColors.secondary
                    : isActive
                    ? AppColors.primary
                    : Colors.grey.withOpacity(0.3),
                width: isActive ? 2 : 1.5,
              ),
              boxShadow: isActive
                  ? [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.2),
                  blurRadius: 8,
                  spreadRadius: -2,
                ),
              ]
                  : null,
            ),
            child: Center(
              child: isCompleted
                  ? const Icon(
                Icons.check_rounded,
                color: AppColors.secondary,
                size: 22,
              )
                  : isActive
                  ? SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    AppColors.primary,
                  ),
                  backgroundColor: AppColors.primary.withOpacity(0.1),
                ),
              )
                  : Icon(
                Icons.circle,
                color: Colors.grey.withOpacity(0.3),
                size: 8,
              ),
            ),
          ),
          const SizedBox(width: 14),
          // Text content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 400),
                  style: TextStyle(
                    color: isActive
                        ? AppColors.textPrimary
                        : isCompleted
                        ? AppColors.textPrimary.withOpacity(0.8)
                        : AppColors.textSecondary.withOpacity(0.5),
                    fontSize: 14,
                    fontWeight: isActive ? FontWeight.w700 : FontWeight.w600,
                    letterSpacing: -0.2,
                  ),
                  child: Text(title),
                ),
                const SizedBox(height: 4),
                AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 400),
                  style: TextStyle(
                    color: isActive
                        ? AppColors.textSecondary.withOpacity(0.8)
                        : AppColors.textSecondary.withOpacity(0.4),
                    fontSize: 11,
                    fontWeight: FontWeight.w400,
                    letterSpacing: 0.1,
                  ),
                  child: Text(subtitle),
                ),
              ],
            ),
          ),
          // Completion badge
          if (isCompleted)
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 5,
              ),
              decoration: BoxDecoration(
                color: AppColors.secondary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: AppColors.secondary.withOpacity(0.3),
                  width: 0.5,
                ),
              ),
              child: const Text(
                "Done",
                style: TextStyle(
                  color: AppColors.secondary,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.5,
                ),
              ),
            ),
        ],
      ),
    );
  }
}