import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';

import '../../../routes/app_routes.dart';
import '../service/location_services.dart';

class PermissionController extends GetxController {

  final isLoading = false.obs;

  final LocationService _locationService = LocationService();

  @override
  void onInit() {
    super.onInit();

    checkPermission();
  }

  Future<void> checkPermission() async {

    final permission =
    await Geolocator.checkPermission();

    if (permission ==
        LocationPermission.always ||
        permission ==
            LocationPermission.whileInUse) {

      Get.offAllNamed(
        AppRoutes.LOGIN,
      );
    }
  }

  Future<void> enableLocation() async {

    try {

      isLoading.value = true;

      bool serviceEnabled =
      await Geolocator.isLocationServiceEnabled();

      if (!serviceEnabled) {

        await Geolocator.openLocationSettings();

        isLoading.value = false;

        return;
      }

      LocationPermission permission =
      await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {

        permission =
        await Geolocator.requestPermission();
      }

      if (permission ==
          LocationPermission.deniedForever) {

        await Geolocator.openAppSettings();

        isLoading.value = false;

        return;
      }

      if (permission == LocationPermission.whileInUse ||
          permission == LocationPermission.always) {

        Position position = await Geolocator.getCurrentPosition(
          locationSettings: const LocationSettings(
            accuracy: LocationAccuracy.high,
          ),
        );

        print("Latitude : ${position.latitude}");
        print("Longitude: ${position.longitude}");

        String address =
        await _locationService.getAddress(position);

        print("Address : $address");

        Get.offAllNamed(AppRoutes.LOGIN);
      }

    } catch (e) {

      Get.snackbar(
        "Error",
        e.toString(),
      );

    } finally {

      isLoading.value = false;
    }
  }
}