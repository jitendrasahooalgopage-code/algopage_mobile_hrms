import 'dart:convert';
import 'package:http/http.dart' as http;

import '../../../core/constants/api_constants.dart';
import '../../../core/response/api_logger.dart';

class AuthService {
  static Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final url = Uri.parse("${BaseUrl.api}/login");

    final body = {"email": email, "password": password};

    ApiLogger.request(method: "POST", url: url, body: body);

    final response = await http.post(
      url,
      headers: {
        "Accept": "application/json",
        "Content-Type": "application/json",
      },
      body: jsonEncode(body),
    );

    final data = jsonDecode(response.body);

    // RESPONSE LOG
    ApiLogger.response(statusCode: response.statusCode, data: data);

    return {"statusCode": response.statusCode, "data": data};
  }
}
