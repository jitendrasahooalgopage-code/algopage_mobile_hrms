import 'dart:convert';

class ApiLogger {
  static void request({
    required String method,
    required Uri url,
    dynamic body,
  }) {
    print("\n========== API REQUEST ==========");
    print("METHOD: $method");
    print("URL: $url");

    if (body != null) {
      print("BODY:");
      print(const JsonEncoder.withIndent('  ').convert(body));
    }
  }

  static void response({
    required int statusCode,
    required dynamic data,
  }) {
    print("\n========== API RESPONSE ==========");
    print("STATUS CODE: $statusCode");
    print(const JsonEncoder.withIndent('  ').convert(data));
    print("=================================\n");
  }
}