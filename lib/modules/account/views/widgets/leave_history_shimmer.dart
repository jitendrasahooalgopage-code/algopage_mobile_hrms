import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class LeaveHistoryShimmer extends StatefulWidget {
  const LeaveHistoryShimmer({super.key});

  @override
  State<LeaveHistoryShimmer> createState() => _LeaveHistoryShimmerState();
}

class _LeaveHistoryShimmerState extends State<LeaveHistoryShimmer>
    with SingleTickerProviderStateMixin {
  late AnimationController _shimmerController;

  @override
  void initState() {
    super.initState();
    _shimmerController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _shimmerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _shimmerController,
      builder: (context, child) {
        return ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 3, // Display 3 skeleton items during data fetch state
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) => _buildShimmerCard(),
        );
      },
    );
  }

  Widget _buildShimmerCard() {
    final gradientTransform = _SlidingGradientTransform(slidePercent: _shimmerController.value);

    // Smooth transition from card background to subtle grey bounds
    final shimmerGradient = LinearGradient(
      colors: [
        AppColors.background,
        AppColors.divider.withOpacity(0.4),
        AppColors.background,
      ],
      stops: const [0.1, 0.3, 0.4],
      begin: const Alignment(-1.0, -0.3),
      end: const Alignment(1.0, 0.3),
      transform: gradientTransform,
    );

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.divider.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ShaderMask(
                shaderCallback: (bounds) => shimmerGradient.createShader(bounds),
                child: Container(width: 120, height: 16, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(4))),
              ),
              ShaderMask(
                shaderCallback: (bounds) => shimmerGradient.createShader(bounds),
                child: Container(width: 70, height: 22, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20))),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Icon(Icons.calendar_today_outlined, size: 13, color: AppColors.textSecondary.withOpacity(0.3)),
              const SizedBox(width: 6),
              ShaderMask(
                shaderCallback: (bounds) => shimmerGradient.createShader(bounds),
                child: Container(width: 90, height: 12, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(3))),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ShaderMask(
            shaderCallback: (bounds) => shimmerGradient.createShader(bounds),
            child: Container(width: double.infinity, height: 12, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(3))),
          ),
        ],
      ),
    );
  }
}

class _SlidingGradientTransform extends GradientTransform {
  final double slidePercent;
  const _SlidingGradientTransform({required this.slidePercent});

  @override
  Matrix4? transform(Rect bounds, {TextDirection? textDirection}) {
    return Matrix4.translationValues(bounds.width * (slidePercent - 0.5) * 2, 0.0, 0.0);
  }
}