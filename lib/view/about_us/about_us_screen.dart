import 'package:finq/controller/about_us/about_us_controller.dart';
import 'package:finq/core/colors/color_resources.dart';
import 'package:finq/view/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class AboutUsScreen extends StatefulWidget {
  const AboutUsScreen({super.key});

  @override
  State<AboutUsScreen> createState() => _AboutUsScreenState();
}

class _AboutUsScreenState extends State<AboutUsScreen> {
  final AboutUsController aboutUsController = Get.put(AboutUsController());

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      aboutUsController.aboutApi(context);
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorResources.colorWhite,
      appBar: CustomAppbar.customAppBar(title: 'About Us', isBackButton: false),
      body: Container(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: SingleChildScrollView(
            child: GetBuilder<AboutUsController>(builder: (aboutData) {
              return aboutData.aboutUsData != null
                  ? Column(
                      children: [
                        SizedBox(
                          height: 20.h,
                        ),
                        Text(aboutData.aboutUsData!.about[0].history),
                        SizedBox(
                          height: 20.h,
                        ),
                        Row(
                          children: [
                            Expanded(
                              flex: 2,
                              child: Container(
                                width: 100.w,
                                height: 100.h,
                                decoration: const BoxDecoration(
                                    image: DecorationImage(
                                        image: AssetImage(
                                            'assets/images/vision.gif'))),
                              ),
                            ),
                            Expanded(
                              flex: 7,
                              child: Column(
                                children: [
                                  Text(
                                    'Our Vision',
                                    style: TextStyle(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 14.sp),
                                  ),
                                  SizedBox(
                                    height: 15.h,
                                  ),
                                  Text(aboutData.aboutUsData!.about[0].vision),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                        Row(
                          children: [
                            Expanded(
                              flex: 2,
                              child: Container(
                                width: 100.w,
                                height: 100.h,
                                decoration: const BoxDecoration(
                                    image: DecorationImage(
                                        image: AssetImage(
                                            'assets/images/mission.gif'))),
                              ),
                            ),
                            Expanded(
                              flex: 7,
                              child: Column(
                                children: [
                                  Text(
                                    'Our Mission',
                                    style: TextStyle(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 14.sp),
                                  ),
                                  SizedBox(
                                    height: 15.h,
                                  ),
                                  Text(aboutData.aboutUsData!.about[0].mission),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 20.h,
                        )
                      ],
                    )
                  : Container();
            }),
          )),
    );
  }
}
