import 'dart:convert';
import 'dart:developer';
import 'package:dio/dio.dart';

class DioApiHelper {
  final Dio _dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 20),
      headers: {
        'Content-Type': 'application/json',
      },
    ),
  );

  static const String BASEURL =
      'https://aws.radiusstables.com/androidiosFphpV1/';

  callApi(
    Map<String, dynamic>? body,
    String apiUrl,
    String apiType, {
    bool showMsg = false,
    Map<String, dynamic>? queryParams,
  }) async {
    final String url = "$BASEURL$apiUrl";

    final response;

    try {
      var headers = await _getHeaders();

      log("🌐 URL: $url");
      log("📦 Body: ${jsonEncode(body)}");
      log("🔎 Query: $queryParams");

      Options options = Options(headers: headers);

      // 1️⃣ First attempt
      if (apiType == "post") {
        response = await _dio.post(url, data: body, options: options);
      } else if (apiType == "put") {
        response = await _dio.put(url, data: body, options: options);
      } else if (apiType == "delete") {
        response = await _dio.delete(url, data: body, options: options);
      } else {
        response =
            await _dio.get(url, queryParameters: queryParams, options: options);
      }

      return response;
    } on DioException catch (e) {
      log("❌ Dio Error: ${e.message}");
      return {
        "success": false,
        "message": e.response?.data?['message'] ?? "Network error",
      };
    } catch (e) {
      log("❌ Unexpected Error: $e");
      return {
        "success": false,
        "message": "Unexpected error",
      };
    }
  }

  Future<Map<String, String>> _getHeaders() async {
    return {
      'Content-Type': 'application/json',
    };
  }
}
