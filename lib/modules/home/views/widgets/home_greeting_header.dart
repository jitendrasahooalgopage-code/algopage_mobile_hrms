import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class HomeGreetingHeader extends StatelessWidget {
  final String userName;
  const HomeGreetingHeader({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Text(
                  "Good Morning",
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(width: 6),
                Image.network(
                  "https://fonts.gstatic.com/s/e/notoemoji/latest/1f44b/512.webp",
                  width: 18,
                  height: 18,
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              "$userName ",
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 24,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.5,
              ),
            ),
          ],
        ),
        // Mini Premium Avatar display mirroring your profile image setup
        Container(
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.primary.withOpacity(0.15), width: 2),
          ),
          child: const CircleAvatar(
            radius: 20,
            backgroundImage: NetworkImage('https://i.imgur.com/Bx9f46m.png'),
          ),
        )
      ],
    );
  }
}