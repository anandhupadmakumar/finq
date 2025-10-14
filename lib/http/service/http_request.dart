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

    final headers = {
      'Content-Type': 'application/json',
    };
    if (userApiToken.isNotEmpty) {
      headers['Authorization'] = 'Bearer $userApiToken';
    }
    try {
      final response = await _dio.post(
        url,
        // queryParameters: body,
        data: jsonEncode(body),
        options: dio.Options(
          headers: headers,
        ),
      );

      if (userApiToken.isNotEmpty) {
        headers['Authorization'] = 'Bearer $userApiToken';
      }
      print('Response Status: ${response.statusCode}');
      print('Response Data: ${response.data}');

      return response;
    } catch (e) {
      if (e is dio.DioException) {
        if (e.response?.statusCode == 401 &&
            e.response?.data['detail'] == 'Invalid token.') {
          preferences.clear();
          Get.offAll(LoginScreen());
        }
        print('DioExceptiona: ${e.response?.data['detail']}');
        print('DioExceptionb: ${e.message}');
        print('DioExceptionc: ${e.requestOptions}');
        print('DioExceptiond: ${e.response?.statusCode}');
      } else {
        print('Error: $e');
      }
      rethrow;
    } finally {
      cancelLoader();
    }
  }

  Future<dio.Response> getRequest(
      String endUrl, Map<String, dynamic> body) async {
    showLoader();
    SharedPreferences preferences = await SharedPreferences.getInstance();
    final userApiToken = preferences.getString('finq_api_token') ?? '';
    final String url = HttpUrls.baseUrl + endUrl;
    print('URL: $url');
    print('Request Body: $body');

    final headers = {
      'Content-Type': 'application/json',
    };
    if (userApiToken.isNotEmpty) {
      headers['Authorization'] = 'Bearer $userApiToken';
    }
    try {
      final response = await _dio.get(
        url,
        // queryParameters: body,
        // data: jsonEncode(body),
        options: dio.Options(
          headers: headers,
        ),
      );

      if (userApiToken.isNotEmpty) {
        headers['Authorization'] = 'Bearer $userApiToken';
      }
      print('Response Status: ${response.statusCode}');
      print('Response Data: ${response.data}');

      return response;
    } catch (e) {
      if (e is dio.DioException) {
        if (e.response?.statusCode == 401 &&
            e.response?.data['detail'] == 'Invalid token.') {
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
