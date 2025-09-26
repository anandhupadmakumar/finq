import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:finq/http/service/http_request.dart';
import 'package:finq/http/service/http_urls.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../http/service/firebase/notification_service.dart';
import '../../model/login/login_modal.dart';
import '../../view/home/bottom_navigation_screen.dart';

class LoginController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final qatarIdController = TextEditingController();
  final passwordController = TextEditingController();

  LoginModal? loginData;

  var qatarIdError = ''.obs;
  var passwordError = ''.obs;
  RxBool obsecureText = true.obs;

  final HttpService httpService = HttpService();

  String? validateQatarId(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is Required';
    }

    // else if (value.length != 11 || !RegExp(r'^[0-9]+$').hasMatch(value)) {
    //   return 'Enter a valid Qatar ID (11 digits)';
    // }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }

    // else if (value.length < 8) {
    //   return 'Password must be at least 8 characters';
    // }

    // else if (!RegExp(r'[A-Z]').hasMatch(value)) {
    //   return 'Password must contain at least one uppercase letter';
    // } else if (!RegExp(r'[a-z]').hasMatch(value)) {
    //   return 'Password must contain at least one lowercase letter';
    // } else if (!RegExp(r'[0-9]').hasMatch(value)) {
    //   return 'Password must contain at least one digit';
    // } else if (!RegExp(r'[!@#\$&*~]').hasMatch(value)) {
    //   return 'Password must contain at least one special character';
    // }
    return null;
  }

  login(BuildContext context) async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    try {
      final queryParameters = {
        'email': qatarIdController.text,
        'password': passwordController.text,
      };

      final response = await Dio().post(
        HttpUrls.baseUrl + HttpUrls.login,
        data: jsonEncode(queryParameters),
        options: Options(
          headers: {
            'Content-Type': 'application/json',
          },
        ),
      );

      // await httpService.postRequest(HttpUrls.login, queryParameters);
      print('Response Data: ${response.data}');

      if (response.statusCode == 200) {
        // ✅ Successful login
        loginData = LoginModal.fromJson(response.data);
        print('API Token: ${loginData?.user.apiToken}');

        if (loginData != null) {
          preferences.setString('finq_user_id', loginData!.user.id);
          preferences.setString('finq_api_token', loginData!.user.apiToken);
          preferences.setString(
            'finq_user_name',
            '${loginData?.user.firstname} ${loginData!.user.lastname}',
          );
        }

        qatarIdController.clear();
        passwordController.clear();

        NotificationService.subscribeToTopic();

        Get.offAll(() => const BottomNavigationScreen());
      }
    } catch (e) {
      if (e is DioException) {
        // print('DioException RAW RESPONSE: ${e.}');
        print('DioException STATUS CODE: ${e.response?.statusCode}');
        String errorMessage = 'An error occurred';

        if (e.response != null && e.response?.data != null) {
          print('DioException Response: ${e.response?.data}');

          final responseData = e.response?.data;

          if (responseData is Map<String, dynamic>) {
            // ✅ Directly use map
            errorMessage = responseData['error'] ?? 'An error occurred';
          } else {
            // ✅ If it's raw String, decode it
            try {
              final decoded = jsonDecode(responseData.toString());
              errorMessage = decoded['error'] ?? 'An error occurred';
            } catch (jsonError) {
              print('JSON Decode Error: $jsonError');
              errorMessage = 'Email or password is incorrect';
            }
          }
        } else {
          // No server response, likely network issue
          print('DioException without response: ${e.message}');
          errorMessage = 'Network error. Please try again.';
        }

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(errorMessage), backgroundColor: Colors.red),
        );
      } else {
        // Other unexpected errors
        print('Unexpected Error: $e');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Unexpected error: $e')),
        );
      }
    }
  }
}
