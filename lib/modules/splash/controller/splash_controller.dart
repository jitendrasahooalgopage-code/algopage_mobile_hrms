import 'package:algopage_hrms/modules/splash/services/check_auth_status.dart';
import 'package:get/get.dart';

import '../../../routes/app_routes.dart';

class SplashController extends GetxController {
  final progress = 0.0.obs;

  @override
  void onInit() {
    super.onInit();

    startLoading();
  }

  Future<void> startLoading() async {
    for (int i = 1; i <= 100; i++) {
      await Future.delayed(const Duration(milliseconds: 5));

      progress.value = i / 100;
    }

    _navigate();
  }

  void _navigate() {
    Get.offAllNamed(
      CheckAuthStatus.isLoggedIn
          ? AppRoutes.bottomNav
          : AppRoutes.LOCATION_PERMISSION,
    );
  }
}
