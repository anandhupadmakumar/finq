import 'dart:convert';

import 'package:dio/dio.dart' as dio;
import 'package:finq/controller/home/home_controller.dart';
import 'package:finq/core/constants/home_data.dart';
import 'package:finq/http/service/loader.dart';
import 'package:finq/view/login/login_screen.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'http_urls.dart';

class HttpService {
  final dio.Dio _dio = dio.Dio();

  Future<dio.Response> postRequest(
      String endUrl, Map<String, dynamic> body) async {
    showLoader();
    SharedPreferences preferences = await SharedPreferences.getInstance();
    final userApiToken = preferences.getString('finq_api_token') ?? '';
    final String url = HttpUrls.baseUrl + endUrl;
    print('URL: $url');
    print('Request Body: $body');
    try {
      final response = await _dio.post(
        url,
        queryParameters: body,
        data: jsonEncode(body),
        options: dio.Options(
          headers: {
            'Content-Type': 'application/json',
            'Authorization':
                'Bearer $userApiToken', // Replace with your actual token if needed
          },
        ),
      );

      return response;
    } catch (e) {
      if (e is dio.DioException) {
        if (e.response?.statusCode == 500) {
          preferences.clear();
          Get.offAll(LoginScreen());
        }
        print('DioException: ${e.response?.data}');
        print('DioException: ${e.message}');
        print('DioException: ${e.requestOptions}');
        print('DioException: ${e.response?.statusCode}');
      } else {
        print('Error: $e');
      }
      rethrow;
    } finally {
      cancelLoader();
    }
  }
}
