import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/services/push_notification_service.dart';
import '../../../core/storage/storage_service.dart';
import '../../../core/widgets/app_snackbar.dart';
import '../../../routes/app_routes.dart';
import '../services/auth_services.dart';

class LoginController extends GetxController {
  final employeeIdController = TextEditingController();
  final passwordController = TextEditingController();

  final isPasswordHidden = true.obs;
  final isLoading = false.obs;

  final formKey = GlobalKey<FormState>();

  void togglePassword() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  Future<void> login() async {
    try {
      isLoading.value = true;

      if (!formKey.currentState!.validate()) return;

      final result = await AuthService.login(
        email: employeeIdController.text.trim(),
        password: passwordController.text.trim(),
      );

      if (result["statusCode"] == 200) {
        final data = result["data"];

        await StorageService.saveToken(data["token"]);
        await StorageService.saveUser(data["user"]);

        final fcmToken = await NotificationService().getDeviceToken();

        if (fcmToken != null) {
          await NotificationService().sendTokenToServer(token: fcmToken);
        }

        Get.offAllNamed(AppRoutes.bottomNav);

        AppSnackbar.show(
          title: "Success",
          message: "Login Successful",
          type: SnackbarType.success,
        );
      } else {
        AppSnackbar.show(
          title: "Error",
          message: result["data"]["message"],
          type: SnackbarType.error,
        );
      }
    } catch (e) {
      isLoading.value = false;

      AppSnackbar.show(
        title: "Error",
        message: e.toString(),
        type: SnackbarType.error,
      );
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    employeeIdController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
