import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../core/constants/api_constants.dart';
import '../../../core/response/api_logger.dart';
import '../../../core/storage/storage_service.dart';
import '../model/attendance_history_model.dart';
import '../model/attendance_status_model.dart';

class AttendanceService {
  static Future<AttendanceStatus> getAttendanceStatus() async {
    final token =
        StorageService.getToken(); // Pulling global corporate bearer credentials token
    final url = Uri.parse(
      "${BaseUrl.api}/status",
    ); // Maps precisely to backend endpoint rules

    final response = await http.get(
      url,
      headers: {
        "Accept": "application/json",
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
    );

    if (response.statusCode == 200) {
      ApiLogger.response(
        statusCode: response.statusCode,
        data: jsonDecode(response.body),
      );

      return AttendanceStatus.fromJson(jsonDecode(response.body));
    } else {
      ApiLogger.response(
        statusCode: response.statusCode,
        data: jsonDecode(response.body),
      );

      throw Exception("Failed to fetch live attendance status profile matrix.");
    }
  }

  static Future<bool> checkIn({
    required double latitude,
    required double longitude,
    required String address,
    required int accuracy,
  }) async {
    final token = StorageService.getToken();
    final url = Uri.parse("${BaseUrl.api}/checkin");

    // 1. Build the precise 4-field payload required by your endpoint
    final Map<String, dynamic> requestBody = {
      "latitude": latitude,
      "longitude": longitude,
      "address": address,
      "accuracy": accuracy,
    };

    final response = await http.post(
      url,
      headers: {
        "Accept": "application/json",
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
      body: jsonEncode(requestBody),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      ApiLogger.response(
        statusCode: response.statusCode,
        data: jsonDecode(response.body),
      );
      final decoded = jsonDecode(response.body);
      return decoded['success'] ?? true;
    } else {
      ApiLogger.response(
        statusCode: response.statusCode,
        data: jsonDecode(response.body),
      );
      final decoded = jsonDecode(response.body);
      throw Exception(decoded['message'] ?? "Check-In request transaction failed.");
    }
  }

  static Future<bool> checkOut({
    required double latitude,
    required double longitude,
    required String address,
    required int accuracy,
  }) async {
    final token = StorageService.getToken();
    final url = Uri.parse("${BaseUrl.api}/checkout");

    // 1. Build the precise 4-field payload required by your endpoint
    final Map<String, dynamic> requestBody = {
      "latitude": latitude,
      "longitude": longitude,
      "address": address,
      "accuracy": accuracy,
    };

    final response = await http.post(
      url,
      headers: {
        "Accept": "application/json",
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
      body: jsonEncode(requestBody),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      ApiLogger.response(
        statusCode: response.statusCode,
        data: jsonDecode(response.body),
      );
      final decoded = jsonDecode(response.body);
      return decoded['success'] ?? true;
    } else {
      ApiLogger.response(
        statusCode: response.statusCode,
        data: jsonDecode(response.body),
      );
      final decoded = jsonDecode(response.body);
      throw Exception(decoded['message'] ?? "Check-In request transaction failed.");
    }
  }
  static Future<AttendanceHistoryModel> getAttendanceHistory({
    required String startDate,
    required String endDate,
  }) async {
    final token = StorageService.getToken();

    // Construct the standard query URI path cleanly
    final uri = Uri.parse("${BaseUrl.api}/history").replace(
      queryParameters: {
        "start_date": startDate,
        "end_date": endDate,
      },
    );

    final response = await http.get(
      uri,
      headers: {
        "Accept": "application/json",
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
    );

    if (response.statusCode == 200) {
      ApiLogger.response(
        statusCode: response.statusCode,
        data: jsonDecode(response.body),
      );
      return AttendanceHistoryModel.fromJson(jsonDecode(response.body));
    } else {
      ApiLogger.response(
        statusCode: response.statusCode,
        data: jsonDecode(response.body),
      );
      throw Exception("Failed to sync structural attendance history logs matrix.");
    }
  }

}
