import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:finq/http/service/http_request.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../http/service/http_urls.dart';
import '../../model/about_us/about_modal.dart';

class AboutUsController extends GetxController {
  final HttpService httpService = HttpService();
  AboutUsModel? aboutUsData;
  aboutApi(context) async {
    try {
      final response = await httpService.getRequest(HttpUrls.about, {});

      if (response.statusCode == 200) {
        print('about data ${jsonEncode(response.data)}');

        aboutUsData = AboutUsModel.fromJson(response.data);
      }
    } catch (e) {
      if (e is DioException) {
        String errorMessage = 'An error occurred';
        if (e.response != null && e.response?.data != null) {
          try {
            final Map<String, dynamic> responseData =
                jsonDecode(e.response?.data.toString() ?? '');
            errorMessage = responseData['Message'] ?? 'An error occurred';
          } catch (jsonError) {
            // errorMessage = e.response?.data['Message'] ?? '';
          }
        } else {
          errorMessage = jsonDecode(e.message ?? '')['Message'];
        }
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $errorMessage'),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
          ),
        );
      }
    }

    update();
  }
}
