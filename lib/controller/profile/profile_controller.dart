import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:finq/model/profile/profile_modal.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../http/service/http_request.dart';
import '../../http/service/http_urls.dart';

class ProfileController extends GetxController {
  final HttpService httpService = HttpService();

  ProfileModal? profileData;
 final TextEditingController addressIndiaController = TextEditingController();
  final TextEditingController indianContactController = TextEditingController();
  final TextEditingController dobController = TextEditingController();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController qatarIdController = TextEditingController();
  final TextEditingController organizationController = TextEditingController();
  final TextEditingController workingFecilityController = TextEditingController();
  final TextEditingController mobileNumberController = TextEditingController();
  final TextEditingController qchpNumberController = TextEditingController();
  final TextEditingController qchpExpiryDateController = TextEditingController();
  final TextEditingController joiningDateController = TextEditingController();
  final TextEditingController nursingExperienceController = TextEditingController();
  final TextEditingController designationController = TextEditingController();


  bool isEdit = true;

  profileApi(context) async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();

    final userApiToken = preferences.getString('finq_api_token') ?? '';

    final userId = preferences.getString('finq_user_id') ?? '0';
    try {
      final queryParameters = {
        'api_token': userApiToken,
        'user_id': userId,
      };
      print(queryParameters);

      final response =
          await httpService.postRequest(HttpUrls.profile, queryParameters);

      if (response.statusCode == 200) {
        print('team data ${response.data}');

        profileData = ProfileModal.fromJson(response.data);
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
