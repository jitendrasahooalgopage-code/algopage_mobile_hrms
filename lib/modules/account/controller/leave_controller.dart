import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../core/widgets/app_snackbar.dart';
import '../services/leave_services.dart';

class LeaveController extends GetxController {
  final titleController = TextEditingController();
  final reasonController = TextEditingController();

  final isLoading = false.obs;
  final formKey = GlobalKey<FormState>();

  // Reactive date variables
  final startDate = Rxn<DateTime>();
  final endDate = Rxn<DateTime>();

  // NEW: Reactive Leave Type configuration mapping integers to options
  final selectedLeaveType = 1.obs;

  final List<Map<String, dynamic>> leaveTypes = [
    {"id": 1, "name": "Sick Leave"},
    {"id": 2, "name": "Medical Leave"},
    {"id": 3, "name": "Other"},
  ];

  // Helper getters to safely format strings for UI display and API payloads
  String get startDateString => startDate.value != null ? DateFormat('yyyy-MM-dd').format(startDate.value!) : '';
  String get endDateString => endDate.value != null ? DateFormat('yyyy-MM-dd').format(endDate.value!) : '';

  @override
  void onInit() {
    super.onInit();
    // Default initial title matches the first select choice
    titleController.text = leaveTypes.first["name"];
  }

  void changeLeaveType(int? value) {
    if (value != null) {
      selectedLeaveType.value = value;

      // Premium feature: Auto-populate title with choice text unless it's "Other"
      final matchedType = leaveTypes.firstWhere((element) => element["id"] == value);
      if (value == 3) {
        titleController.clear();
      } else {
        titleController.text = matchedType["name"];
      }
    }
  }

  Future<void> pickDateRange(BuildContext context) async {
    final DateTimeRange? picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: Theme.of(context).primaryColor,
              onPrimary: Colors.white,
              onSurface: Colors.black87,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      startDate.value = picked.start;
      endDate.value = picked.end;
    }
  }

  Future<void> applyLeave() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    if (startDate.value == null || endDate.value == null) {
      AppSnackbar.show(
        title: "Validation Error",
        message: "Please select a valid leave timeline duration range.",
        type: SnackbarType.warning,
      );
      return;
    }

    try {
      isLoading.value = true;

      await LeaveService.applyLeave(
        title: titleController.text.trim(),
        employeeId: 6,
        startDate: startDateString,
        endDate: endDateString,
        leaveType: selectedLeaveType.value, // Now passing live dynamic ID integer parameter
        leaveReason: reasonController.text.trim(),
      );

      AppSnackbar.show(
        title: "Success",
        message: "Leave applied successfully",
        type: SnackbarType.success,
      );

      _resetForm();

    } catch (e) {
      AppSnackbar.show(
        title: "Error",
        message: e.toString(),
        type: SnackbarType.error,
      );
    } finally {
      isLoading.value = false;
    }
  }

  void _resetForm() {
    selectedLeaveType.value = 1;
    titleController.text = leaveTypes.first["name"];
    reasonController.clear();
    startDate.value = null;
    endDate.value = null;
  }

  @override
  void onClose() {
    titleController.dispose();
    reasonController.dispose();
    super.onClose();
  }
}