import 'package:expansion_tile_group/expansion_tile_group.dart';
import 'package:finq/controller/quick_link/quick_link_controller.dart';
import 'package:finq/core/colors/color_resources.dart';
import 'package:finq/view/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class QuickLinkScreen extends StatefulWidget {
  const QuickLinkScreen({super.key});

  @override
  State<QuickLinkScreen> createState() => _QuickLinkScreenState();
}

class _QuickLinkScreenState extends State<QuickLinkScreen> {
  final QuickLinkController quickLinkController =
      Get.put(QuickLinkController());
  @override
  void initState() {
    quickLinkController.quickLinkApi(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorResources.colorWhite,
      appBar: CustomAppbar.customAppBar(title: 'Quick Links'),
      body: Container(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                height: 20.h,
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: GetBuilder<QuickLinkController>(builder: (linkData) {
                  return linkData.quickLinkData != null
                      ? ExpansionTileGroup(
                          spaceBetweenItem: 15.w,
                          toggleType: ToggleType.expandOnlyCurrent,
                          children: List.generate(
                              linkData.quickLinkData!.results.length,
                              (index) => ExpansionTileItem(
                                    isHasBottomBorder: true,
                                    isHasLeftBorder: true,
                                    isHasRightBorder: true,
                                    isHasTopBorder: true,
                                    borderRadius: BorderRadius.circular(15.r),
                                    iconColor: ColorResources.colorBlack,
                                    textColor: ColorResources.colorBlack,
                                    expendedBorderColor:
                                        ColorResources.color670C38,
                                    collapsedTextColor:
                                        ColorResources.colorBlack,
                                    collapsedIconColor:
                                        ColorResources.color670C38,
                                    collapsedBackgroundColor:
                                        ColorResources.colornew,
                                    backgroundColor: ColorResources.colornew,
                                    title: Text(
                                      linkData
                                          .quickLinkData!.results[index].title,
                                    ),
                                    children: [
                                      Container(
                                          padding: EdgeInsets.all(15.w),
                                          child: Column(
                                            children: [
                                              Text(
                                                linkData.quickLinkData!
                                                    .results[index].content,
                                                style: TextStyle(
                                                    fontSize: 14.sp,
                                                    color: ColorResources
                                                        .colorBlack),
                                              ),
                                              TextButton(
                                                onPressed: () async {
                                                  await launchUrl(Uri.parse(
                                                      linkData
                                                          .quickLinkData!
                                                          .results[index]
                                                          .link));
                                                },
                                                child: Text(
                                                  linkData.quickLinkData!
                                                      .results[index].link,
                                                  style: TextStyle(
                                                      color: ColorResources
                                                          .colorBlue,
                                                      fontSize: 12.sp),
                                                ),
                                              ),
                                            ],
                                          ))
                                    ],
                                  )),
                        )
                      : Container();
                }),
              ),
              SizedBox(
                height: 20.h,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
