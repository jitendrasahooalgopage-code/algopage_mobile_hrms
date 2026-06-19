import 'package:get/get.dart';

import '../controller/location_permission_controller.dart';

class PermissionBinding extends Bindings {

  @override
  void dependencies() {

    Get.lazyPut(
          () => PermissionController(),
    );
  }
}