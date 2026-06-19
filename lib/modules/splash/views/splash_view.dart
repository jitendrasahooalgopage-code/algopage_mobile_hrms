import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/constants/app_strings.dart';

import '../../../core/theme/app_text_style.dart';
import '../controller/splash_controller.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const Spacer(),

              Container(
                height: 140,
                width: 140,
                decoration: BoxDecoration(
                  color: AppColors.cardBackground,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [BoxShadow(blurRadius: 20, color: Colors.black12)],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(28),
                  child: Image.asset("assets/images/app_logo.png"),
                ),
              ),

              const SizedBox(height: 24),

              Text(AppStrings.companyName, style: AppTextStyles.companyTitle),

              const SizedBox(height: 8),

              Text(
                AppStrings.companyType,
                style: AppTextStyles.companySubTitle,
              ),

              const SizedBox(height: 30),

              Row(
                children: [
                  Expanded(child: Divider(color: AppColors.divider)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Text(
                      AppStrings.tagline,
                      style: AppTextStyles.tagline,
                    ),
                  ),
                  Expanded(child: Divider(color: AppColors.divider)),
                ],
              ),

              const Spacer(),

              Obx(
                () => LinearProgressIndicator(
                  value: controller.progress.value,
                  minHeight: 4,
                  backgroundColor: AppColors.progressBackground,
                  color: AppColors.primary,
                ),
              ),

              const SizedBox(height: 12),

              Text(AppStrings.loadingText, style: AppTextStyles.loading),

              const SizedBox(height: 24),

              Text(AppStrings.poweredBy, style: AppTextStyles.poweredBy),

              const SizedBox(height: 6),

              Text(AppStrings.appName, style: AppTextStyles.appName),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
