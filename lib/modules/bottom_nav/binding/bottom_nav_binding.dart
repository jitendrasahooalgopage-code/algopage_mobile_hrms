import 'package:get/get.dart';
import '../../account/controller/account_controller.dart';
import '../../attendance/controller/attendance_controller.dart';
import '../../chat/controller/demo_leave_controller.dart';
import '../../home/controller/home_controller.dart';
import '../controller/bottom_nav_controller.dart';

class BottomNavBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() => HomeController(), fenix: true);

    Get.lazyPut<AttendanceController>(
      () => AttendanceController(),
      fenix: true,
    );

    Get.lazyPut<ChatController>(() => ChatController(), fenix: true);

    Get.lazyPut<AccountController>(() => AccountController(), fenix: true);

    Get.put(BottomNavController());
  }
}
