import 'dart:convert';

import 'package:dio/dio.dart' as dio;
import 'package:finq/http/service/loader.dart';

import 'http_urls.dart';

class HttpService {
  final dio.Dio _dio = dio.Dio();

  Future<dio.Response> postRequest(
      String endUrl, Map<String, dynamic> body) async {
    showLoader();
    final String url = HttpUrls.baseUrl + endUrl;
    try {
      final response = await _dio.post(
        url,
        data: dio.FormData.fromMap(body),
        options: dio.Options(
          headers: {
            'Content-Type': 'multipart/form-data',
            'Authorization':
                'Bearer YOUR_ACCESS_TOKEN', // Replace with your actual token if needed
          },
        ),
      );

      return response;
    } catch (e) {
      if (e is dio.DioException) {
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
