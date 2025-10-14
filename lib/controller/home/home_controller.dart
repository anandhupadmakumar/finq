import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:finq/http/service/http_urls.dart';
import 'package:finq/http/service/loader.dart';
import 'package:finq/view/about_us/about_us_screen.dart';
import 'package:finq/view/login/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../http/service/firebase/notification_service.dart';
import '../../http/service/http_request.dart';
import '../../model/gallery/gallery_modal.dart';
import '../../model/home/dashboard_modal.dart';
import '../../view/contact_us/contact_us_screen.dart';
import '../../view/home/home_screen.dart';
import '../../view/profile/profile_screen.dart';

class HomeController extends GetxController {
  RxInt pageIndex = 0.obs;
  final HttpService httpService = HttpService();
  final ScrollController homeScrollController = ScrollController();
  RxBool isCollapsed = false.obs;
  DashboardModel? dashboardData;
  RxInt? maxLinValue = 4.obs;
  List maxLineValues = [];
  GalleryModal? galleryData;
  final GlobalKey<FormState> resetFormKey = GlobalKey<FormState>();
  final FocusNode oldPasswordFocusNode = FocusNode();
  final FocusNode newPasswordFocusNode = FocusNode();
  final TextEditingController oldPasswordController = TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  final FocusNode confirmPasswordFocusNode = FocusNode();
  var oldPasswordError = ''.obs;
  var newPasswordError = ''.obs;
  var confirmPasswordError = ''.obs;
  String userName = '';
  List<Widget> pages = [
    const HomeScreen(),
    const AboutUsScreen(),
    const ContactUsScreen(),
    const ProfileScreen(),
  ].obs;

  // final YoutubePlayerController controller = YoutubePlayerController(
  //   initialVideoId: 'qAMUZwCcny4',
  //   flags: YoutubePlayerFlags(
  //     autoPlay: false,
  //     mute: true,
  //   ),
  // );

  galleryImages(context) async {
    try {
      final queryParameters = {
        'api_token': '',
      };
      print(queryParameters);

      final response =
          await httpService.getRequest(HttpUrls.galleryImages, queryParameters);
      // print(response.data);

      if (response.statusCode == 200) {
        galleryData = GalleryModal.fromJson(response.data);

        // print('dashboard data ${ jsonEncode(response.data) }');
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

  dashBoardApi(context) async {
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
          await httpService.getRequest(HttpUrls.dashboard, queryParameters);
      // print(response.data);

      if (response.statusCode == 200) {
        // print('dashboard data ${ jsonEncode(response.data) }');

        dashboardData = DashboardModel.fromJson(response.data);
        if (dashboardData != null) {
          maxLineValues = List.generate(
              dashboardData!.dashboardData.recentNews.length, (index) => 4);
        }

        print(
            'dashboard modal data ${dashboardData!.dashboardData.recentNews[0].description}');
        userName = preferences.getString('finq_user_name') ?? '';
        // cancelLoader();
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

  resetPassword(context) async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();

    final userApiToken = preferences.getString('finq_api_token') ?? '';

    final userId = preferences.getString('finq_user_id') ?? '0';
    try {
      final queryParameters = {
        'old_password': oldPasswordController.text,
        'new_password': newPasswordController.text,
        'confirm_password': confirmPasswordController.text,
      };
      print(queryParameters);

      final response = await httpService.postRequest(
          HttpUrls.resetPassword, queryParameters);

      if (response.statusCode == 200 || response.statusCode == 201) {
        Get.back();

        Get.snackbar(
          'Success',
          'Password changed successfully',
          snackPosition: SnackPosition.BOTTOM,
        );
       preferences.clear();
          Get.offAll(LoginScreen());
        print('logout data ${response.data}');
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

  logout(context) async {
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
          await httpService.postRequest(HttpUrls.logout, queryParameters);

      if (response.statusCode == 200) {
        NotificationService.instance.unsubscribeFromTopic();
        preferences.clear();
        preferences.clear();
        Get.offAll(() => LoginScreen());
        print('logout data ${response.data}');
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
