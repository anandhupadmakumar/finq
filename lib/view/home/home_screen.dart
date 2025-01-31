import 'package:finq/controller/home/home_controller.dart';
import 'package:finq/core/colors/color_resources.dart';
import 'package:finq/http/service/http_urls.dart';
import 'package:finq/view/home/widgets/home_grid_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/home_data.dart';
import 'widgets/home_section_one.dart';
import 'widgets/home_section_three.dart';
import 'widgets/home_section_two.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final HomeController homeController = Get.put(HomeController());

  final List<String> drawerTitles = [
    "Home",
    "Profile",
    "Settings",
    "Notifications",
    "Help & Support",
    "About",
    "Logout",
  ];

  @override
  void initState() {
    homeController.homeScrollController.addListener(() {
      if (homeController.homeScrollController.hasClients &&
          homeController.homeScrollController.offset > 80 &&
          !homeController.isCollapsed.value) {
        homeController.isCollapsed.value = true;
      } else if (homeController.homeScrollController.hasClients &&
          homeController.homeScrollController.offset <= 80 &&
          homeController.isCollapsed.value) {
        homeController.isCollapsed.value = false;
      }
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        drawerEnableOpenDragGesture: false,
        backgroundColor: Colors.white,
        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(
                padding: EdgeInsets.zero,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    fit: BoxFit.cover,
                    image: AssetImage('assets/pageheader.jpg'),
                  ),
                ),
                child: Container(
                  color: Colors.black.withOpacity(0.3),
                  child: const Center(
                    child: Text(
                      "FINQ",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
              ...drawerTitles.map((title) {
                return ListTile(
                  title: Text(title),
                  onTap: () {
                    Navigator.pop(context);
                    if (title == "Logout") {
                      _showLogoutDialog(context);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Tapped on $title")),
                      );
                    }
                  },
                );
              }).toList(),
            ],
          ),
        ),
        body: CustomScrollView(
          controller: homeController.homeScrollController,
          slivers: [
            Obx(
              () => SliverAppBar(
                title: homeController.isCollapsed.value
                    ? Text(
                        'Home',
                        style: TextStyle(
                            color: ColorResources.colorWhite,
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w500),
                      )
                    : Container(),
                centerTitle: true,
                collapsedHeight: 80.h,
                backgroundColor: ColorResources.color670C38,
                leading: homeController.isCollapsed.value
                    ? Builder(
                        builder: (context) {
                          return IconButton(
                            onPressed: () {
                              Scaffold.of(context).openDrawer();
                            },
                            icon: Icon(
                              Icons.menu,
                              size: 30.sp,
                              color: ColorResources.colorWhite,
                            ),
                          );
                        },
                      )
                    : Container(),
                automaticallyImplyLeading: false,
                expandedHeight: 180.0.h,
                floating: false,
                pinned: true,
                flexibleSpace: FlexibleSpaceBar(
                    background: Container(
                  decoration: const BoxDecoration(
                      image: DecorationImage(
                          fit: BoxFit.cover,
                          image: AssetImage('assets/pageheader.jpg'))),
                  child: Container(
                    color: ColorResources.colorBlack.withOpacity(0.5),
                    child: Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Builder(
                              builder: (context) {
                                return IconButton(
                                  onPressed: () {
                                    Scaffold.of(context).openDrawer();
                                  },
                                  icon: Icon(
                                    Icons.menu,
                                    size: 30.sp,
                                    color: Colors.white,
                                  ),
                                );
                              },
                            ),
                            GetBuilder<HomeController>(builder: (homeData) {
                              return Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  homeData.dashboardData != null
                                      ? Container(
                                          height: 60.h,
                                          width: 60.w,
                                          decoration: BoxDecoration(
                                            image: DecorationImage(
                                                fit: BoxFit.cover,
                                                image: NetworkImage(
                                                    '${HttpUrls.imageBaseUrl}/${homeData.dashboardData!.users.photo}')),
                                            color: Colors.white,
                                            shape: BoxShape.circle,
                                          ),
                                        )
                                      : Container(),
                                  Text(
                                    homeData.userName,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16.sp,
                                    ),
                                  ),
                                ],
                              );
                            }),
                          ],
                        ),
                      ),
                    ),
                  ),
                )),
              ),
            ),
            SliverList(
              delegate: SliverChildListDelegate([
                const SizedBox(height: 20),
                const SectionOne(),
                const SizedBox(height: 20),
                SectionTwo(
                  onTap: () {},
                  title: 'News',
                ),
                const SizedBox(height: 15),
                const HomeSectionThree(),
                const SizedBox(height: 20),
                SectionTwo(
                  onTap: () {},
                  title: 'Gallery',
                ),
                const SizedBox(height: 15),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: GetBuilder<HomeController>(builder: (homeDataGallery) {
                    return homeDataGallery.dashboardData != null
                        ? Padding(
                            padding: EdgeInsets.only(right: 10.w),
                            child: Row(
                              children: List.generate(
                                homeDataGallery.dashboardData!.galleries.length,
                                (index) => Container(
                                  margin: EdgeInsets.only(left: 15.w),
                                  child: customCachedImageNetwork(
                                    imgUrl:
                                        '${HttpUrls.newsImageBaseUrl}${homeDataGallery.dashboardData!.galleries[index].image}',
                                    height: 300.w,
                                    width: 300.w,
                                    borderRadius: 15.w,
                                  ),
                                ),
                                // Container(
                                //   margin: EdgeInsets.only(left: 15.w),
                                //   height: 300.w,
                                //   width: 300.w,
                                //   decoration: BoxDecoration(
                                //       borderRadius: BorderRadius.circular(15.w),
                                //       image: DecorationImage(
                                //           fit: BoxFit.cover,
                                //           image: NetworkImage(
                                //               '${HttpUrls.newsImageBaseUrl}${homeDataGallery.dashboardData!.galleries[index].image}'))),
                                // ),
                              ),
                            ),
                          )
                        : Container();
                  }),
                ),
                SizedBox(
                  height: 20.h,
                ),
              ]),
            ),
          ],
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text("Logout"),
            content: const Text("Are you sure you want to logout?"),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop(); // Close dialog
                },
                child: const Text(
                  "Cancel",
                ),
              ),
              TextButton(
                onPressed: () async {
                  SharedPreferences preferences =
                      await SharedPreferences.getInstance();
                  preferences.clear();
                  Navigator.of(context).pop(); // Close dialog

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Logged out")),
                  );
                },
                child: const Text("Logout"),
              ),
            ],
          );
        });
  }
}
