import 'package:algopage_hrms/core/widgets/app_snackbar.dart';
import 'package:get/get.dart';

import '../../../core/storage/storage_service.dart';
import '../../../routes/app_routes.dart';
import '../models/profile_model.dart';
import '../services/account_service.dart';

class AccountController extends GetxController {
  final isLoading = false.obs;
  final isLogoutLoading = false.obs;


  final profile = Rxn<ProfileModel>();

  @override
  void onInit() {
    super.onInit();
    getProfile();
  }

  Future<void> getProfile() async {
    try {
      isLoading.value = true;

      profile.value = await AccountService.getProfile();
    } catch (e) {
      AppSnackbar.show(message: e.toString(), type: SnackbarType.error);
      print('the profile error is ${e.toString()}');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    try {
      isLogoutLoading.value = true;

      try {
        await AccountService.logout();
      } catch (_) {}

      await StorageService.clear();

      Get.offAllNamed(AppRoutes.LOGIN);

      AppSnackbar.show(
        title: "Success",
        message: "Logged out successfully",
        type: SnackbarType.success,
      );
    } finally {
      isLogoutLoading.value = false;
    }
  }}
