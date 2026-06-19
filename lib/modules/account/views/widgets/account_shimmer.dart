import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/theme/app_colors.dart';

class AccountShimmer extends StatelessWidget {
  const AccountShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _profileHeaderShimmer(),
          const SizedBox(height: 24),

          _sectionTitle(),
          _cardShimmer(height: 180),

          const SizedBox(height: 20),

          _sectionTitle(),
          _cardShimmer(height: 150),

          const SizedBox(height: 20),

          _sectionTitle(),
          _cardShimmer(height: 140),
        ],
      ),
    );
  }

  Widget _sectionTitle() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: _shimmerBox(
        width: 130,
        height: 12,
        radius: 4,
      ),
    );
  }

  Widget _profileHeaderShimmer() {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const CircleAvatar(
            radius: 40,
            backgroundColor: Colors.white,
          ),

          const SizedBox(height: 12),

          _shimmerBox(
            width: 160,
            height: 18,
            radius: 6,
          ),

          const SizedBox(height: 8),

          _shimmerBox(
            width: 100,
            height: 12,
            radius: 6,
          ),
        ],
      ),
    );
  }

  Widget _cardShimmer({
    required double height,
  }) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        height: height,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    );
  }

  Widget _shimmerBox({
    required double width,
    required double height,
    double radius = 8,
  }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}