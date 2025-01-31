import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:finq/http/service/http_urls.dart';
import 'package:finq/http/service/loader.dart';
import 'package:finq/view/about_us/about_us_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

import '../../http/service/http_request.dart';
import '../../model/home/dashboard_modal.dart';
import '../../view/home/home_screen.dart';

class HomeController extends GetxController {
  RxInt pageIndex = 0.obs;
  final HttpService httpService = HttpService();
  final ScrollController homeScrollController = ScrollController();
  RxBool isCollapsed = false.obs;
  DashBoardModal? dashboardData;

  String userName = '';
  List<Widget> pages = [
    HomeScreen(),
    AboutUsScreen(),
    HomeScreen(),
    HomeScreen(),
  ].obs;

  // final YoutubePlayerController controller = YoutubePlayerController(
  //   initialVideoId: 'qAMUZwCcny4',
  //   flags: YoutubePlayerFlags(
  //     autoPlay: false,
  //     mute: true,
  //   ),
  // );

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
          await httpService.postRequest(HttpUrls.dashboard, queryParameters);
      // print(response.data);

      if (response.statusCode == 200) {
        // print('dashboard data ${response.data}');

        dashboardData = DashBoardModal.fromJson(response.data);
        print('dashboard modal data ${dashboardData!.galleries}');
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
}
