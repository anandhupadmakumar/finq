import 'package:finq/controller/home/home_controller.dart';
import 'package:finq/core/colors/color_resources.dart';
import 'package:finq/http/service/http_urls.dart';
import 'package:finq/view/gallery/gallery_screen.dart';
import 'package:finq/view/login/widgets/custom_login_button.dart';
import 'package:finq/view/login/widgets/custom_textfield.dart';
import 'package:finq/view/news/new_screen.dart';
import 'package:finq/view/news_paper/news_paper_screen.dart';
import 'package:finq/view/quick_links/quick_link_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../controller/profile/profile_controller.dart';
import 'widgets/home_section_one.dart';
import 'widgets/home_section_three.dart';
import 'widgets/home_section_two.dart';
import 'widgets/id_card_popup.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final HomeController homeController = Get.put(HomeController());

  final List<String> drawerTitles = [
    "Home",
    "Quick Links",
    "News Paper",
    "Reset Password",
    "Help & Support",
    "Logout",
  ];
  final ProfileController profileController = Get.put(ProfileController());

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

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your password';
    }
    if (!RegExp(r'^[A-Z]').hasMatch(value)) {
      return 'First letter must be capitalized';
    }
    if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(value)) {
      return 'Must contain at least one special character';
    }
    if (!RegExp(r'[0-9]').hasMatch(value)) {
      return 'Must contain at least one number';
    }
    return null;
  }

  String? validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please confirm your password';
    }
    if (value != homeController.newPasswordController.text) {
      return 'Passwords do not match';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawerEnableOpenDragGesture: false,
      backgroundColor: Colors.white,
      drawer: Drawer(
        width: 200.w,
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                height: 207.h,
                padding: EdgeInsets.zero,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    fit: BoxFit.cover,
                    image: AssetImage('assets/pageheader.jpg'),
                  ),
                ),
                child: Container(
                  color: Colors.black.withOpacity(0.7),
                  child: Center(
                    child: Container(
                        width: 100.w,
                        height: 50.h,
                        decoration: const BoxDecoration(
                          // color: Colors.white,

                          image: DecorationImage(
                            fit: BoxFit.cover,
                            image: AssetImage('assets/LOGO FINQUE.png'),
                          ),
                        )),

                    // Text(
                    //   "FINQ",
                    //   style: TextStyle(
                    //     color: Colors.white,
                    //     fontSize: 32.sp,
                    //     fontWeight: FontWeight.bold,
                    //   ),
                    // ),
                  ),
                ),
              ),
              ...drawerTitles.map((title) {
                return ListTile(
                  title: Text(title),
                  onTap: () {
                    Navigator.pop(context);

                    switch (title) {
                      case 'Home':
                        Get.back();

                        break;

                      case 'Quick Links':
                        Get.to(() => const QuickLinkScreen());

                        break;

                      case 'News Paper':
                        Get.to(() => const NewsPaperScreen());
                      case 'Reset Password':
                        showDialog(
                            useSafeArea: false,
                            context: context,
                            builder: (context) {
                              return Dialog(
                                child: Container(
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 15.w),
                                  width: Get.width,
                                  height: 400.h,
                                  child: Form(
                                    key: homeController.resetFormKey,
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        customTextField(
                                            focusNode: homeController
                                                .oldPasswordFocusNode,
                                            prefixIcon: Icons.lock,
                                            hintText: 'Old Password',
                                            controller: homeController
                                                .oldPasswordController,
                                            validator: (value) =>
                                                validatePassword(value),
                                            onChanged: null),
                                        SizedBox(
                                          height: 20.h,
                                        ),
                                        customTextField(
                                            focusNode: homeController
                                                .newPasswordFocusNode,
                                            prefixIcon: Icons.lock,
                                            hintText: 'New Password',
                                            controller: homeController
                                                .newPasswordController,
                                            validator: (value) =>
                                                validatePassword(value),
                                            onChanged: null),
                                        SizedBox(
                                          height: 20.h,
                                        ),
                                        customTextField(
                                            focusNode: homeController
                                                .confirmPasswordFocusNode,
                                            prefixIcon: Icons.lock,
                                            hintText: 'Confirm Password',
                                            controller: homeController
                                                .confirmPasswordController,
                                            validator: (value) =>
                                                validateConfirmPassword(value),
                                            onChanged: null),
                                        SizedBox(
                                          height: 20.h,
                                        ),
                                        CustomLoginButton(
                                            onTap: () {
                                              homeController
                                                  .resetPassword(context);
                                            },
                                            buttonText: 'Continue')
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            });
                        break;

                      default:
                        Get.back();
                        break;
                    }

                    if (title == "Logout") {
                      _showLogoutDialog(context);
                    } else {
                      // ScaffoldMessenger.of(context).showSnackBar(
                      //   SnackBar(content: Text("Tapped on $title")),
                      // );
                    }
                  },
                );
              }),
            ],
          ),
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
              expandedHeight: 180.h,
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
                                    ? InkWell(
                                        onTap: () {
                                          if (profileController.profileData !=
                                              null) {
                                            showIdCardPopup(context,
                                                userData: profileController
                                                    .profileData!);
                                          }
                                        },
                                        child: Container(
                                          height: 60.h,
                                          width: 60.w,
                                          decoration: BoxDecoration(
                                            image: DecorationImage(
                                                fit: BoxFit.cover,
                                                image: NetworkImage(
                                                    '${HttpUrls.baseUrl}${profileController.profileData?.image}')),
                                            color: Colors.white,
                                            shape: BoxShape.circle,
                                          ),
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
                onTap: () {
                  Get.to(() => const NewsScreen());
                },
                title: 'News',
              ),
              const SizedBox(height: 15),
              HomeSectionThree(),
              const SizedBox(height: 20),
              SectionTwo(
                onTap: () {
                  Get.to(() => const GalleryScreen());
                },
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
                              homeDataGallery.dashboardData!.dashboardData
                                  .galleryItems.length,
                              (index) => InkWell(
                                onTap: () {
                                  Get.to(() => const GalleryScreen());
                                },
                                child: Container(
                                  padding: EdgeInsets.only(
                                    left: 10.w,
                                  ),
                                  // margin: EdgeInsets.only(left: 15.w),
                                  child: customCachedImageNetwork(
                                    boxFit: BoxFit.cover,
                                    imgUrl:
                                        '${HttpUrls.baseUrl}${homeDataGallery.dashboardData!.dashboardData.galleryItems[index].mainPhoto}',
                                    height: 300.h,
                                    width: Get.width - 30.w,
                                    borderRadius: 0.w,
                                  ),
                                ),
                              ),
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
                  homeController.logout(context);

                  Navigator.of(context).pop(); // Close dialog
                },
                child: const Text("Logout"),
              ),
            ],
          );
        });
  }
}
