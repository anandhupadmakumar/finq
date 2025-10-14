import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:finq/model/events/events_modal.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../http/service/http_request.dart';
import '../../http/service/http_urls.dart';
import '../../model/events/event_comment_list_model.dart';
import '../../model/events/event_comment_model.dart';
import '../profile/profile_controller.dart';

final ProfileController profileController = Get.put(ProfileController());

class EventController extends GetxController {
  final HttpService httpService = HttpService();
  final formKey = GlobalKey<FormState>();
  final fullNameController = TextEditingController();
  final eventNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final qchpNumController = TextEditingController();
  final qidNumController = TextEditingController();
  final commentController = TextEditingController();

  EventCommentListModel? eventCommentList;

  EventModal? eventsData;

  eventApi(context) async {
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
          await httpService.getRequest(HttpUrls.events, queryParameters);

      if (response.statusCode == 200) {
        print('team data ${jsonEncode(response.data)}');

        eventsData = EventModal.fromJson(response.data);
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

  addEventComment({
    required BuildContext context,
    required String message,
    required String eventId,
  }) async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();

    final userApiToken = preferences.getString('finq_api_token') ?? '';
    await profileController.profileApi(context);

    final userName =
        "${profileController.profileData?.firstname ?? ''} ${profileController.profileData?.lastname ?? ''}";
    final email = profileController.profileData?.email ?? '';

    final userId = preferences.getString('finq_user_id') ?? '0';
    try {
      final queryParameters = {
        "event_id": eventId,
        "name": userName,
        "email": email,
        "message": message
      };
      print(queryParameters);

      final response = await httpService.postRequest(
          HttpUrls.eventAddComments, queryParameters);

      if (response.statusCode == 200 || response.statusCode == 201) {
        print('team data ${jsonEncode(response.data)}');

        commentController.clear();

        eventComments(context, eventId);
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

  eventRegister({
    required BuildContext context,
    required String eventId,
    required String fullName,
    required String email,
    required String phone,
    required String qchpNum,
    required String qidNum,
  }) async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();

    final userApiToken = preferences.getString('finq_api_token') ?? '';

    final userId = preferences.getString('finq_user_id') ?? '0';
    try {
      final queryParameters = {
        'event_id': eventId,
        'full_name': fullName,
        'email': email,
        'phone_number': phone,
        'qchp_number': qchpNum,
        'qid_number': qidNum,
      };
      print(queryParameters);

      final response = await httpService.postRequest(
          HttpUrls.eventRegister, queryParameters);

      if (response.statusCode == 200 || response.statusCode == 201) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Event Registered Successfully'),
          ),
        );

        Get.back();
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

  clearEventData() {
    fullNameController.clear();
    emailController.clear();
    phoneController.clear();
    qchpNumController.clear();
    qidNumController.clear();
  }

  eventComments(context, eventId) async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();

    try {
      final Map<String, dynamic> queryParameters = {};
      print(queryParameters);

      final response = await httpService.getRequest(
          '/api/events/$eventId/comments/', queryParameters);

      if (response.statusCode == 200) {
        print('team data ${jsonEncode(response.data)}');

        final commentList = response.data ?? [];

        eventCommentList = EventCommentListModel.fromJson(commentList);

        print('event comments ${eventCommentList?.results.length}');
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

  @override
  void onClose() {
    fullNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    qchpNumController.dispose();
    qidNumController.dispose();
    super.onClose();
  }

  String? validateFullName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Full name is required';
    }
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email is required';
    }
    final emailRegex = RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$");
    if (!emailRegex.hasMatch(value)) {
      return 'Enter a valid email address';
    }
    return null;
  }

  String? validatePhone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Phone number is required';
    }
    if (!RegExp(r'^\d{6,15}$').hasMatch(value)) {
      return 'Enter a valid phone number';
    }
    return null;
  }
}
