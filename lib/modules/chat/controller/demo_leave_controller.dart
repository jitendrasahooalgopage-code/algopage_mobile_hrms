import 'package:get/get.dart';

class ChatController extends GetxController {

  @override
  void onInit() {
    super.onInit();

    print("Leave Controller Created");

    getLeaveBalance();
  }

  Future<void> getLeaveBalance() async {
    // API Call
  }
}