import 'package:algopage_hrms/modules/account/views/widgets/account_shimmer.dart';
import 'package:algopage_hrms/modules/account/views/widgets/employement_details_card.dart';
import 'package:algopage_hrms/modules/account/views/widgets/setting_preference_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_confirmation_bottom_sheet.dart';
import '../../../core/widgets/custom_app_bar.dart';
import '../controller/account_controller.dart';
import 'widgets/personal_info_card.dart';
import 'widgets/profile_header.dart';

class AccountView extends GetView<AccountController> {
  const AccountView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: "Account Profile",
        showBackButton: false,
        actions: [
          IconButton(
            icon: const Icon(
              Icons.settings_outlined,
              color: AppColors.textSecondary,
            ),
            onPressed: () => Get.toNamed('/settings'),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const AccountShimmer();
        }

        final user = controller.profile.value?.user;

        if (user == null) {
          return const Center(child: Text("No data found"));
        }

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ProfileHeader(user: user),
              const SizedBox(height: 24),

              _buildSectionHeader("PERSONAL INFORMATION"),
              PersonalInfoCard(user: user),
              const SizedBox(height: 20),

              _buildSectionHeader("EMPLOYMENT DETAILS"),
              EmploymentDetailsCard(user: user),
              const SizedBox(height: 20),

              _buildSectionHeader("SETTINGS & PREFERENCES"),
              SettingsPreferencesCard(user: user),
              const SizedBox(height: 24),

              // 5. Log Out Action Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: () {
                    AppConfirmationBottomSheet.show(
                      context: context,
                      title: "Log Out?",
                      message:
                          "Are you sure you want to log out from your account? You can sign in again anytime.",
                      confirmText: "Log Out",
                      confirmColor: Colors.red,
                      icon: Icons.logout_rounded,
                      onConfirm: () {
                        controller.logout();
                      },
                    );
                  },
                  icon: const Icon(
                    Icons.logout_rounded,
                    color: Color(0xFFBA1A1A),
                    size: 20,
                  ),
                  label: const Text(
                    "Log Out",
                    style: TextStyle(
                      color: Color(0xFFBA1A1A),
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFFDAD9),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),

              // 6. Build Version Label
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Center(
                  child: Text(
                    "Version 2.4.0 (Build 891)",
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 11,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(
        title,
        style: const TextStyle(
          color: AppColors.textSecondary,
          fontSize: 11,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.8,
        ),
      ),
    );
  }
}
