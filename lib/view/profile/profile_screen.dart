import 'package:finq/core/colors/color_resources.dart';
import 'package:finq/view/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../controller/home/home_controller.dart';
import '../../controller/profile/profile_controller.dart';
import '../../core/constants/home_data.dart';
import '../../http/service/http_urls.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final ProfileController profileController = Get.put(ProfileController());

  final HomeController homeController = Get.find();

  @override
  void initState() {
    profileController.profileApi(context);

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorResources.colorWhite,
      appBar: CustomAppbar.customAppBar(title: 'Profile', isBackButton: false),
      body: SingleChildScrollView(
        child: Container(
          child: GetBuilder<ProfileController>(builder: (profileData) {
            if (profileData.profileData != null) {
              profileData.firstNameController.text =
                  profileData.profileData!.profile.firstname;
              profileData.lastNameController.text =
                  profileData.profileData!.profile.lastname;
              profileData.emailController.text =
                  profileData.profileData!.profile.email;
              profileData.mobileNumberController.text =
                  profileData.profileData!.profile.qphone1;
              profileData.qatarIdController.text =
                  profileData.profileData!.profile.qid;
            }

            return profileData.profileData != null
                ? Column(
                    children: [
                      Container(
                        margin: EdgeInsets.symmetric(
                            horizontal: 20.w, vertical: 20.w),
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        decoration: BoxDecoration(
                          color: ColorResources.colorWhite,
                          borderRadius: BorderRadius.circular(20.r),
                          boxShadow: [
                            BoxShadow(
                              color:
                                  ColorResources.color670C38.withOpacity(0.3),
                              spreadRadius: 3,
                              blurRadius: 3,
                              offset: const Offset(0, 0),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Column(
                            children: [
                              SizedBox(
                                height: 20.h,
                              ),
                              CircleAvatar(
                                radius: 50.r,
                                backgroundColor: ColorResources.color670C38,
                                backgroundImage: NetworkImage(
                                  '${HttpUrls.imageBaseUrl}${profileData.profileData!.profile.photo}',
                                ),
                              ),
                              SizedBox(
                                height: 30.h,
                              ),

                              Text(
                                '${profileData.profileData!.profile.firstname} ${profileData.profileData!.profile.lastname}',
                                style: TextStyle(
                                    color: ColorResources.color670C38,
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w500),
                              ),
                              SizedBox(
                                height: 10.h,
                              ),

                              Text(
                                profileData.profileData!.profile.email,
                                style: TextStyle(
                                    color: ColorResources.color670C38,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400),
                              ),
                              SizedBox(
                                height: 10.h,
                              ),
                              Text(
                                profileData.profileData!.profile.qid,
                                style: TextStyle(
                                    color: ColorResources.color670C38,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400),
                              ),
                              SizedBox(
                                height: 10.h,
                              ),
                              Text(
                                profileData.profileData!.profile.qphone1,
                                style: TextStyle(
                                    color: ColorResources.color670C38,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400),
                              ),
                              SizedBox(
                                height: 10.h,
                              ),

                              // Container(
                              //   decoration: BoxDecoration(boxShadow: [
                              //     // BoxShadow(
                              //     //   color:
                              //     //       ColorResources.color670C38.withOpacity(0.3),
                              //     //   spreadRadius: 2,
                              //     //   blurRadius: 2,
                              //     //   offset: const Offset(0, 0),
                              //     // ),
                              //   ]),
                              //   child: TextFormField(
                              //     controller: profileData.firstNameController,
                              //     readOnly: profileData.isEdit,
                              //     decoration: const InputDecoration(
                              //       label: Text(
                              //         'First Name',
                              //         style: TextStyle(
                              //             color: ColorResources.colorBlue),
                              //       ),
                              //       border: OutlineInputBorder(
                              //           borderSide: BorderSide()),
                              //       filled: true,
                              //       fillColor: ColorResources.colorWhite,
                              //     ),
                              //   ),
                              // ),
                              // SizedBox(
                              //   height: 20.h,
                              // ),
                              // TextFormField(
                              //   controller: profileData.lastNameController,
                              //   readOnly: profileData.isEdit,
                              //   decoration: const InputDecoration(
                              //     label: Text(
                              //       'Last Name',
                              //       style:
                              //           TextStyle(color: ColorResources.colorBlue),
                              //     ),
                              //     border:
                              //         OutlineInputBorder(borderSide: BorderSide()),
                              //     filled: true,
                              //     fillColor: ColorResources.colorWhite,
                              //   ),
                              // ),
                              // SizedBox(
                              //   height: 20.h,
                              // ),
                              // TextFormField(
                              //   controller: profileData.emailController,
                              //   readOnly: profileData.isEdit,
                              //   decoration: const InputDecoration(
                              //     label: Text(
                              //       'Email',
                              //       style:
                              //           TextStyle(color: ColorResources.colorBlue),
                              //     ),
                              //     border:
                              //         OutlineInputBorder(borderSide: BorderSide()),
                              //     filled: true,
                              //     fillColor: ColorResources.colorWhite,
                              //   ),
                              // ),
                              // SizedBox(
                              //   height: 20.h,
                              // ),
                              // TextFormField(
                              //   controller: profileData.mobileNumberController,
                              //   readOnly: profileData.isEdit,
                              //   decoration: const InputDecoration(
                              //     label: Text(
                              //       'Mobile No.',
                              //       style:
                              //           TextStyle(color: ColorResources.colorBlue),
                              //     ),
                              //     border:
                              //         OutlineInputBorder(borderSide: BorderSide()),
                              //     filled: true,
                              //     fillColor: ColorResources.colorWhite,
                              //   ),
                              // ),
                              // SizedBox(
                              //   height: 20.h,
                              // ),
                              // TextFormField(
                              //   controller: profileData.qatarIdController,
                              //   readOnly: profileData.isEdit,
                              //   decoration: const InputDecoration(
                              //     label: Text(
                              //       'Qatar ID',
                              //       style:
                              //           TextStyle(color: ColorResources.colorBlue),
                              //     ),
                              //     border:
                              //         OutlineInputBorder(borderSide: BorderSide()),
                              //     filled: true,
                              //     fillColor: ColorResources.colorWhite,
                              //   ),
                              // ),
                              SizedBox(
                                height: 20.h,
                              ),
                            ],
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          _showLogoutDialog(context);
                        },
                        child: Container(
                            height: 50.h,
                            margin: EdgeInsets.symmetric(
                                horizontal: 20.w, vertical: 0.w),
                            padding: EdgeInsets.symmetric(horizontal: 20.w),
                            decoration: BoxDecoration(
                              color: ColorResources.colorWhite,
                              borderRadius: BorderRadius.circular(20.r),
                              boxShadow: [
                                BoxShadow(
                                  color: ColorResources.color670C38
                                      .withOpacity(0.3),
                                  spreadRadius: 3,
                                  blurRadius: 3,
                                  offset: const Offset(0, 0),
                                ),
                              ],
                            ),
                            child: Center(
                                child: Text('Logout',
                                    style: TextStyle(
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w500)))),
                      )
                    ],
                  )
                : Container();
          }),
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
