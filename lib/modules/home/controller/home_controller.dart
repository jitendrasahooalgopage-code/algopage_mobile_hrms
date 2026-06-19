import 'package:get/get.dart';

class HomeController extends GetxController {

  @override
  void onInit() {
    super.onInit();

    print("Home Controller Created");

    loadDashboard();
  }

  Future<void> loadDashboard() async {
    // API Call
  }
}