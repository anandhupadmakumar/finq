import 'package:finq/controller/home/home_controller.dart';
import 'package:finq/controller/profile/profile_controller.dart';
import 'package:finq/core/colors/color_resources.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BottomNavigationScreen extends StatefulWidget {
  const BottomNavigationScreen({super.key});

  @override
  State<BottomNavigationScreen> createState() => _BottomNavigationScreenState();
}

class _BottomNavigationScreenState extends State<BottomNavigationScreen> {
  final HomeController homeController = Get.put(HomeController());
  final ProfileController profileController = Get.put(ProfileController());

  @override
  void initState() {
    profileController.profileApi(context);
    homeController.dashBoardApi(context);

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        body: homeController.pages[homeController.pageIndex.value],
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            color: ColorResources.colorWhite,
            borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20), topRight: Radius.circular(20)),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.5),
                spreadRadius: 5,
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: BottomNavigationBar(
              elevation: 0,
              backgroundColor: Colors.transparent,
              type: BottomNavigationBarType.fixed,
              useLegacyColorScheme: false,
              currentIndex: homeController.pageIndex.value,
              selectedItemColor: ColorResources.color670C38,
              unselectedItemColor: ColorResources.color717789,
              onTap: (index) {
                if (index != 0) {
                  homeController.isCollapsed.value = false;
                }

                homeController.pageIndex.value = index;
              },
              items: const [
                BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
                BottomNavigationBarItem(
                    icon: Icon(Icons.group), label: 'About'),
                BottomNavigationBarItem(
                    icon: Icon(Icons.mail), label: 'Contact'),
                BottomNavigationBarItem(
                    icon: Icon(Icons.account_circle), label: 'Profile'),
              ]),
        ),
      ),
    );
  }
}
