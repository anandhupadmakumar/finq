import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:finq/http/service/http_request.dart';
import 'package:finq/http/service/http_urls.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
      return 'Qatar ID is required';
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

  login(context) async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    try {
      final queryParameters = {
        'qid': qatarIdController.text,
        'password': passwordController.text,
      };

      final response =
          await httpService.postRequest(HttpUrls.login, queryParameters);
      print(response.data);

      if (response.statusCode == 200) {
        print('${response.data}');
        loginData = LoginModal.fromJson(response.data);
        print(loginData?.user.apiToken);
        if (loginData != null) {
          preferences.setString('finq_user_id', loginData!.user.id);
          preferences.setString('finq_api_token', loginData!.user.apiToken);

          preferences.setString('finq_user_name',
              '${loginData?.user.firstname} ${loginData!.user.lastname}');
        }

        qatarIdController.clear();
        passwordController.clear();
        

        Get.offAll(() => BottomNavigationScreen());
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
  }
}
