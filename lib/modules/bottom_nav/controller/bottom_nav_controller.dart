import 'package:get/get.dart';

import '../../account/controller/account_controller.dart';
import '../../attendance/controller/attendance_controller.dart';
import '../../chat/controller/demo_leave_controller.dart';
import '../../home/controller/home_controller.dart';

class BottomNavController extends GetxController {

  final selectedIndex = 0.obs;

  final loadedTabs = <int>{0}.obs;

  @override
  void onInit() {
    super.onInit();

    Get.lazyPut<HomeController>(
          () => HomeController(),
      fenix: true,
    );

    Get.find<HomeController>();
  }

  void changeTab(int index) {

    selectedIndex.value = index;

    if (!loadedTabs.contains(index)) {

      switch (index) {

        case 1:
          Get.lazyPut<AttendanceController>(
                () => AttendanceController(),
            fenix: true,
          );
          Get.find<AttendanceController>();
          break;

        case 2:
          Get.lazyPut<ChatController>(
                () => ChatController(),
            fenix: true,
          );
          Get.find<ChatController>();
          break;

        case 3:
          Get.lazyPut<AccountController>(
                () => AccountController(),
            fenix: true,
          );
          Get.find<AccountController>();
          break;
      }

      loadedTabs.add(index);
    }
  }
}