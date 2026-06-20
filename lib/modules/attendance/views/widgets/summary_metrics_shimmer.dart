import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class SummaryMetricsShimmer extends StatefulWidget {
  const SummaryMetricsShimmer({super.key});

  @override
  State<SummaryMetricsShimmer> createState() => _SummaryMetricsShimmerState();
}

class _SummaryMetricsShimmerState extends State<SummaryMetricsShimmer>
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
        final gradientTransform = _SlidingGradientTransform(slidePercent: _shimmerController.value);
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

        return Column(
          children: [
            // Top Long Card skeleton
            _buildBaseSkeletonCard(
              shimmerGradient,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(width: 100, height: 11, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(3))),
                      const SizedBox(height: 8),
                      Container(width: 160, height: 18, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(4))),
                    ],
                  ),
                  Container(width: 40, height: 40, decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle)),
                ],
              ),
            ),
            const SizedBox(height: 12),
            // Bottom Side-by-Side Metric Grid Skeletons
            Row(
              children: [
                Expanded(child: _buildProgressCardSkeleton(shimmerGradient)),
                const SizedBox(width: 12),
                Expanded(child: _buildProgressCardSkeleton(shimmerGradient)),
              ],
            )
          ],
        );
      },
    );
  }

  Widget _buildBaseSkeletonCard(LinearGradient gradient, {required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.divider.withOpacity(0.2)),
      ),
      child: ShaderMask(
        shaderCallback: (bounds) => gradient.createShader(bounds),
        child: child,
      ),
    );
  }

  Widget _buildProgressCardSkeleton(LinearGradient gradient) {
    return _buildBaseSkeletonCard(
      gradient,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(width: 80, height: 11, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(3))),
          const SizedBox(height: 8),
          Container(width: 60, height: 20, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(4))),
          const SizedBox(height: 14),
          Container(width: double.infinity, height: 4, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(2))),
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