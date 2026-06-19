import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBackButton;
  final List<Widget>? actions;
  final VoidCallback? onBackPressed;
  final bool centerTitle;
  final Color? backgroundColor;
  final Color? contentColor;

  const CustomAppBar({
    super.key,
    required this.title,
    this.showBackButton = true,
    this.actions,
    this.onBackPressed,
    this.centerTitle = false,
    this.backgroundColor,
    this.contentColor,
  });

  @override
  Widget build(BuildContext context) {
    // Falls back to theme colors if specific overrides aren't supplied via constructor
    final finalBgColor = backgroundColor ?? AppColors.background;
    final finalContentColor = contentColor ?? AppColors.textPrimary;

    return AppBar(
      backgroundColor: finalBgColor,
      elevation: 0,
      scrolledUnderElevation: 0, // Prevents background color changes during body scroll
      centerTitle: centerTitle,
      automaticallyImplyLeading: false, // Disables default fallback back icons

      // Dynamic Back Button Logic
      leading: showBackButton
          ? IconButton(
        icon: Icon(
          Icons.arrow_back_ios_new_rounded, // Premium, clean modern icon asset
          color: finalContentColor,
          size: 20,
        ),
        onPressed: onBackPressed ?? () => Navigator.maybePop(context),
      )
          : null,

      title: Text(
        title,
        style: TextStyle(
          color: finalContentColor,
          fontSize: 18,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
        ),
      ),

      actions: actions != null
          ? [...actions!, const SizedBox(width: 8)]
          : null,
    );
  }

  // Production-grade implementation enforces the material layout bar bounds
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}