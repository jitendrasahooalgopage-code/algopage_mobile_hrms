import 'dart:convert';
import 'package:algopage_hrms/modules/account/models/leaves_model.dart';
import 'package:http/http.dart' as http;
import '../../../core/constants/api_constants.dart';
import '../../../core/response/api_logger.dart';
import '../../../core/storage/storage_service.dart';

class LeaveService {
  static Future<void> applyLeave({
    required String title,
    required int employeeId,
    required String startDate,
    required String endDate,
    required int leaveType,
    required String leaveReason,
  }) async {
    final token = StorageService.getToken();

    final url = Uri.parse("${BaseUrl.api}/leaves");

    final body = {
      "title": title,
      "employee_id": employeeId,
      "start_date": startDate,
      "end_date": endDate,
      "leave_type": leaveType,
      "leave_reason": leaveReason,
    };

    ApiLogger.request(method: "POST", url: url, body: body);

    final response = await http.post(
      url,
      headers: {
        "Accept": "application/json",
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
      body: jsonEncode(body),
    );

    final data = jsonDecode(response.body);

    ApiLogger.response(statusCode: response.statusCode, data: data);

    if (response.statusCode != 201 && response.statusCode != 200) {
      throw Exception(data["message"] ?? "Failed to apply leave");
    }
  }

  static Future<LeaveListModel> getLeaveList() async {
    final token = StorageService.getToken();

    final url = Uri.parse("${BaseUrl.api}/leaves");

    final response = await http.get(
      url,
      headers: {
        "Accept": "application/json",
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
    );

    if (response.statusCode == 200) {
      ApiLogger.response(statusCode: response.statusCode, data: jsonDecode(response.body));
      return LeaveListModel.fromJson(jsonDecode(response.body));
    } else {
      ApiLogger.response(statusCode: response.statusCode, data: jsonDecode(response.body));
      throw Exception("Failed to fetch leave list");
    }
  }
}
