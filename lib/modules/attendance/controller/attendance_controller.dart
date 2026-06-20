import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../core/widgets/app_snackbar.dart';
import '../../location_permission/service/location_services.dart';
import '../model/attendance_history_model.dart';
import '../model/attendance_status_model.dart';
import '../services/attendance_services.dart';
import '../views/widgets/attendance_loading_overlay.dart';

class AttendanceController extends GetxController {
  final LocationService _locationService = LocationService();

  final attendanceStatus = Rxn<AttendanceStatus>();
  final isLoading = false.obs;
  final isActionLoading = false.obs;
  final currentLoadingStep = LoadingStep.initializing.obs;

  // Reactive variables for History
  final historyRecords = <Records>[].obs;
  final attendanceHistoryResponse = Rxn<AttendanceHistoryModel>();
  final isHistoryLoading = false.obs;

  final historyStartDate = Rxn<DateTime>();
  final historyEndDate = Rxn<DateTime>();

  String get historyStartStr => historyStartDate.value != null
      ? DateFormat('yyyy-MM-dd').format(historyStartDate.value!)
      : '';
  String get historyEndStr => historyEndDate.value != null
      ? DateFormat('yyyy-MM-dd').format(historyEndDate.value!)
      : '';

  bool get isUserCheckedIn =>
      attendanceStatus.value?.data?.isCheckedIn ?? false;
  String get activeStatusLabel =>
      isUserCheckedIn ? "Checked In" : "Checked Out";

  @override
  void onInit() {
    super.onInit();
    _initializeDefaultMonthBounds();
    getAttendanceStatus();
    fetchAttendanceHistory();
  }

  // --- CHECK IN WORKFLOW ---
  Future<void> executeCheckIn() async {
    if (isActionLoading.value) return; // Prevent concurrent executions

    try {
      final payload = await _runLocationPipeline();
      if (payload == null)
        return; // Breaks execution safely if local device checks fail

      currentLoadingStep.value = LoadingStep.syncingData;
      final success = await AttendanceService.checkIn(
        latitude: payload.position.latitude,
        longitude: payload.position.longitude,
        address: payload.address,
        accuracy: payload.accuracy,
      );

      if (success) {
        await _finalizeActionSuccess(
          "Check-In Success",
          "Attendance registered successfully.",
        );
      }
    } catch (e) {
      _handleActionError("Check-In Failed", e.toString());
    } finally {
      isActionLoading.value = false;
    }
  }

  // --- CHECK OUT WORKFLOW ---
  Future<void> executeCheckOut() async {
    if (isActionLoading.value) return;

    try {
      final payload = await _runLocationPipeline();
      if (payload == null) return;

      currentLoadingStep.value = LoadingStep.syncingData;
      final success = await AttendanceService.checkOut(
        latitude: payload.position.latitude,
        longitude: payload.position.longitude,
        address: payload.address,
        accuracy: payload.accuracy,
      );

      if (success) {
        await _finalizeActionSuccess(
          "Check-Out Success",
          "Shift closed out successfully.",
        );
      }
    } catch (e) {
      _handleActionError("Check-Out Failed", e.toString());
    } finally {
      isActionLoading.value = false;
    }
  }

  // --- INDUSTRY STANDARD REUSABLE PIPELINE ---
  // Runs sequential verification logic and drives step UI animations fluidly
  Future<LocPayload?> _runLocationPipeline() async {
    final hasPermissions = await _validateAndGetLocationSettings();
    if (!hasPermissions) return null;

    currentLoadingStep.value = LoadingStep.initializing;
    isActionLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 300));

    currentLoadingStep.value = LoadingStep.fetchingLocation;
    final position = await _determineHighAccuracyPosition();

    currentLoadingStep.value = LoadingStep.verifyingGeofence;
    String realAddress = await _locationService.getAddress(position);
    int finalAccuracy = position.accuracy.round();

    return LocPayload(
      position: position,
      address: realAddress,
      accuracy: finalAccuracy,
    );
  }

  Future<void> _finalizeActionSuccess(String title, String message) async {
    isActionLoading.value = false;
    await Future.delayed(
      const Duration(milliseconds: 150),
    ); // Wait for overlay fade/close animation frame

    AppSnackbar.show(
      title: title,
      message: message,
      type: SnackbarType.success,
    );
    await getAttendanceStatus();
    await fetchAttendanceHistory();
  }

  void _handleActionError(String title, String errorDescription) {
    isActionLoading.value = false;
    AppSnackbar.show(
      title: title,
      message: errorDescription,
      type: SnackbarType.error,
    );
  }

  Future<bool> _validateAndGetLocationSettings() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      AppSnackbar.show(
        title: "Location Disabled",
        message: "Please enable system device location services.",
        type: SnackbarType.warning,
      );
      return false;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      AppSnackbar.show(
        title: "Permission Denied",
        message: "Location tracking permissions are required.",
        type: SnackbarType.warning,
      );
      return false;
    }
    return true;
  }

  Future<Position> _determineHighAccuracyPosition() async {
    return await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(accuracy: LocationAccuracy.high),
    );
  }

  Future<void> getAttendanceStatus() async {
    try {
      isLoading.value = true;
      final result = await AttendanceService.getAttendanceStatus();
      attendanceStatus.value = result;
    } catch (e) {
      attendanceStatus.value = AttendanceStatus(
        success: false,
        data: AttendanceStatusData(isCheckedIn: false),
      );
    } finally {
      isLoading.value = false;
    }
  }

  void _initializeDefaultMonthBounds() {
    final now = DateTime.now();
    // Default range boundaries: First day of month to current day snapshot
    historyStartDate.value = DateTime(now.year, now.month, 1);
    historyEndDate.value = now;
  }

  Future<void> fetchAttendanceHistory() async {
    if (historyStartStr.isEmpty || historyEndStr.isEmpty) return;

    try {
      isHistoryLoading.value = true;
      final result = await AttendanceService.getAttendanceHistory(
        startDate: historyStartStr,
        endDate: historyEndStr,
      );
      attendanceHistoryResponse.value = result;

      if (result.success == true && result.data?.records != null) {
        historyRecords.assignAll(result.data!.records!);
      } else {
        historyRecords.clear();
      }
    } catch (e) {
      print("History Sync Error: $e");
      historyRecords.clear();
    } finally {
      isHistoryLoading.value = false;
    }
  }

  Future<void> updateHistoryDateRange(BuildContext context) async {
    final DateTimeRange? picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      initialDateRange: DateTimeRange(
        start: historyStartDate.value ?? DateTime.now(),
        end: historyEndDate.value ?? DateTime.now(),
      ),
    );

    if (picked != null) {
      historyStartDate.value = picked.start;
      historyEndDate.value = picked.end;
      // Fetch fresh filtered data records immediately upon selection update
      await fetchAttendanceHistory();
    }
  }
}

// Simple internal metadata DTO to pack tracking configurations cleanly
class LocPayload {
  final Position position;
  final String address;
  final int accuracy;
  const LocPayload({
    required this.position,
    required this.address,
    required this.accuracy,
  });
}
