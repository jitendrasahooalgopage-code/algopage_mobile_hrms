import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../core/constants/api_constants.dart';
import '../../../core/response/api_logger.dart';
import '../../../core/storage/storage_service.dart';
import '../models/profile_model.dart';

class AccountService {
  static Future<ProfileModel> getProfile() async {
    final url = Uri.parse("${BaseUrl.api}/profile");

    final token = StorageService.getToken();

    ApiLogger.request(
      method: "GET",
      url: url,
    );

    final response = await http.get(
      url,
      headers: {
        "Accept": "application/json",
        "Authorization": "Bearer $token",
      },
    );

    final data = jsonDecode(response.body);

    ApiLogger.response(
      statusCode: response.statusCode,
      data: data,
    );

    if (response.statusCode == 200) {
      return ProfileModel.fromJson(data);
    }

    throw Exception(data["message"] ?? "Failed to load profile");
  }

  static Future<void> logout() async {
    final token = StorageService.getToken();

    final url = Uri.parse("${BaseUrl.api}/logout");

    ApiLogger.request(
      method: "POST",
      url: url,
    );

    final response = await http.post(
      url,
      headers: {
        "Accept": "application/json",
        "Authorization": "Bearer $token",
      },
    );

    final data = jsonDecode(response.body);

    ApiLogger.response(
      statusCode: response.statusCode,
      data: data,
    );

    if (response.statusCode != 200) {
      throw Exception(data["message"] ?? "Logout failed");
    }
  }
}