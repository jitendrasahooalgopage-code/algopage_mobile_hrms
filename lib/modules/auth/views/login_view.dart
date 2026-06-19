import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_text_style.dart';
import '../../../core/widgets/app_buttons.dart';
import '../controller/login_controller.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    // Media Query helps determine exact device vertical constraints
    final double screenHeight = MediaQuery.of(context).size.height;
    final bool isSmallDevice = screenHeight < 700;

    return Scaffold(
      backgroundColor: AppColors
          .cardBackground, // Uses your exact app global background color
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            // Prevent layout squishing by adding explicit constraint bounds
            physics: const ClampingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: isSmallDevice ? 10 : 24),

                // --- APP BRANDING BLOCK ---
                Container(
                  height: 64,
                  width: 64,
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.primary),
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withOpacity(0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Image.asset('assets/images/fab_icon.png'),
                ),

                const SizedBox(height: 14),

                Text(
                  AppStrings.appName,
                  style: AppTextStyles.appName.copyWith(
                    color: AppColors.textPrimary,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  "Human Resource Management System",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.2,
                  ),
                ),

                SizedBox(height: isSmallDevice ? 15 : 20),

                // --- SECURE CARD FORM BLOCK ---
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.cardBackground,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: AppColors.divider.withOpacity(0.3),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.textSecondary.withOpacity(0.06),
                        blurRadius: 16,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Form(
                    key: controller.formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Secure Login",
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.5,
                          ),
                        ),
                    
                        const SizedBox(height: 4),
                    
                        Text(
                          "EMPLOYEE PORTAL ACCESS",
                          style: TextStyle(
                            color: AppColors.textSecondary.withOpacity(0.8),
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.2,
                            fontSize: 10,
                          ),
                        ),
                    
                        const SizedBox(height: 24),
                    
                        Text(
                          "Email ID",
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                    
                        const SizedBox(height: 6),
                    
                        AppTextField(
                          controller: controller.employeeIdController,
                          hint: "Enter your Email ID",
                          prefixIcon: Icons.mail,
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return "Email is required";
                            }

                            if (!GetUtils.isEmail(value.trim())) {
                              return "Enter a valid email";
                            }

                            return null;
                          },
                        ),
                    
                        const SizedBox(height: 16),
                    
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Password",
                              style: TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                    
                        const SizedBox(height: 6),

                        Obx(
                          () => AppTextField(
                            controller: controller.passwordController,
                            hint: "••••••••",
                            prefixIcon: Icons.lock_outline,
                            obscureText: controller.isPasswordHidden.value,
                            suffix: IconButton(
                              icon: Icon(
                                controller.isPasswordHidden.value
                                    ? Icons.visibility_outlined
                                    : Icons.visibility_off_outlined,
                                size: 20,
                                color: AppColors.textSecondary,
                              ),
                              onPressed: controller.togglePassword,
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Password is required";
                              }


                              return null;
                            },
                          ),
                        ),
                    
                        const SizedBox(height: 16),
                    
                        // Refactored Notice Info box to use your theme palette tokens
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.secondary.withOpacity(
                              0.08,
                            ), // Semantic link using layout tokens
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: AppColors.secondary.withOpacity(0.15),
                            ),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(
                                Icons.info_outline_rounded,
                                size: 16,
                                color: AppColors.secondary,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  "By logging in, your daily attendance will be automatically marked for today.",
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    color: AppColors.textSecondary,
                                    height: 1.4,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                    
                        const SizedBox(height: 20),
                    
                        Obx(
                          () => AppButton(
                            text: "Login & Mark Attendance",
                            icon: Icons.login_rounded,
                            isLoading: controller.isLoading.value,
                            onPressed: controller.login,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: isSmallDevice ? 15 : 20),

                // --- FOOTER PRIVACY & SUPPORT BLOCK ---
                Text(
                  "Standard Security Protocol 2.4 Active",
                  style: TextStyle(
                    fontSize: 11,
                    color: AppColors.textSecondary.withOpacity(0.8),
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(height: 8),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _footerLink("Help Center"),
                    _footerDivider(),
                    _footerLink("Privacy Policy"),
                    _footerDivider(),
                    _footerLink("IT Support"),
                  ],
                ),

                SizedBox(height: isSmallDevice ? 10 : 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _footerLink(String title) {
    return GestureDetector(
      onTap: () {},
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 12,
          color: AppColors.primary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _footerDivider() {
    return Container(
      height: 12,
      width: 1,
      margin: const EdgeInsets.symmetric(horizontal: 12),
      color: AppColors.divider,
    );
  }
}
