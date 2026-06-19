import 'package:get/get.dart';

class AttendanceController extends GetxController {
  @override
  void onInit() {
    super.onInit();

    print("Attendance Controller Created");

    getAttendance();
  }

  Future<void> getAttendance() async {
    // API Call
  }
}
