import 'package:finq/controller/our_team/our_team_controller.dart';
import 'package:finq/core/colors/color_resources.dart';
import 'package:finq/http/service/http_urls.dart';
import 'package:finq/view/home/widgets/home_section_three.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../widgets/custom_appbar.dart';

class OurTeamScreen extends StatefulWidget {
  const OurTeamScreen({super.key});

  @override
  State<OurTeamScreen> createState() => _OurTeamScreenState();
}

class _OurTeamScreenState extends State<OurTeamScreen> {
  final OurTeamController ourTeamController = Get.put(OurTeamController());
  @override
  void initState() {
    ourTeamController.teamApi(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorResources.colorWhite,
      appBar: CustomAppbar.customAppBar(title: 'Meet Our'),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 20.sp,
            ),
            Center(
              child: Text('Presidents',
                  style: TextStyle(
                      color: ColorResources.colorBlack,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500)),
            ),
            SizedBox(
              height: 20.h,
            ),
            GetBuilder<OurTeamController>(builder: (teamData) {
              return teamData.teamsData != null
                  ? Wrap(
                      spacing: 20.w,
                      runSpacing: 20.w,
                      children: List.generate(
                        teamData.teamsData!.data.allLeaders.length,
                        (index) {
                          return Container(
                            // height: 500,
                            decoration: BoxDecoration(
                                color: ColorResources.colorWhite,
                                boxShadow: [
                                  BoxShadow(
                                    color: ColorResources.color670C38
                                        .withOpacity(0.4),
                                    spreadRadius: 2,
                                    blurRadius: 3,
                                    offset: const Offset(0, 0),
                                  ),
                                ],
                                borderRadius: BorderRadius.circular(20.r)),
                            child: Column(
                              children: [
                                SizedBox(
                                  height: 15.h,
                                ),

                                customCachedImageNetwork(
                                    imgUrl:
                                        '${HttpUrls.baseUrl}${teamData.teamsData!.data.allLeaders[index].image}',
                                    height: 100.h,
                                    width: 160.w,
                                    boxFit: BoxFit.contain,
                                    borderRadius: 0),
                                // Container(
                                //   height: 100.h,
                                //   width: 100.w,
                                //   decoration: const BoxDecoration(
                                //       image: DecorationImage(
                                //           image: AssetImage('assets/bejoy.jpg'))),
                                // ),
                                Text(
                                    teamData.teamsData!.data.allLeaders[index]
                                        .title,
                                    style: TextStyle(
                                        color: ColorResources.colorBlack,
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.w500)),
                                Text(
                                    teamData.teamsData!.data.allLeaders[index]
                                        .position,
                                    style: TextStyle(
                                        color: ColorResources.colorBlack,
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w400)),
                                Text(
                                  '${teamData.teamsData!.data.allLeaders[index].tentureStartDate.year} - ${teamData.teamsData!.data.allLeaders[index].tentureEndDate.year}',
                                  style: TextStyle(
                                      color: ColorResources.colorBlack,
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w500),
                                ),
                                SizedBox(
                                  height: 15.h,
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    )
                  : Container();
            }),
            SizedBox(
              height: 20.sp,
            ),
            Center(
              child: Text('Founders',
                  style: TextStyle(
                      color: ColorResources.colorBlack,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500)),
            ),
            SizedBox(
              height: 20.h,
            ),
            GetBuilder<OurTeamController>(builder: (teamData) {
              return teamData.teamsData != null
                  ? Wrap(
                      spacing: 20.w,
                      runSpacing: 20.w,
                      children: List.generate(
                        teamData.teamsData!.data.founders.length,
                        (index) => Container(
                          decoration: BoxDecoration(
                              color: ColorResources.colorWhite,
                              boxShadow: [
                                BoxShadow(
                                  color: ColorResources.color670C38
                                      .withOpacity(0.4),
                                  spreadRadius: 2,
                                  blurRadius: 3,
                                  offset: const Offset(0, 0),
                                ),
                              ],
                              borderRadius: BorderRadius.circular(20.r)),
                          child: Column(
                            children: [
                              SizedBox(
                                height: 15.h,
                              ),

                              customCachedImageNetwork(
                                  imgUrl:
                                      '${HttpUrls.baseUrl}${teamData.teamsData!.data.founders[index].image}',
                                  height: 100.h,
                                  width: 160.w,
                                  boxFit: BoxFit.contain,
                                  borderRadius: 0),
                              // Container(
                              //   height: 100.h,
                              //   width: 100.w,
                              //   decoration: const BoxDecoration(
                              //       image: DecorationImage(
                              //           image: AssetImage('assets/bejoy.jpg'))),
                              // ),
                              Text(
                                  teamData.teamsData!.data.founders[index].name,
                                  style: TextStyle(
                                      color: ColorResources.colorBlack,
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w500)),
                              Text('Founder',
                                  style: TextStyle(
                                      color: ColorResources.colorBlack,
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w400)),
                              Text(
                                '2000-2002',
                                style: TextStyle(
                                    color: ColorResources.colorBlack,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w500),
                              ),
                              SizedBox(
                                height: 15.h,
                              ),
                            ],
                          ),
                        ),
                      ),
                    )

                  // GridView.builder(
                  //     padding: EdgeInsets.symmetric(horizontal: 20.w),
                  //     physics: const NeverScrollableScrollPhysics(),
                  //     shrinkWrap: true,
                  //     itemCount: teamData.teamsData!.founders.length,
                  //     gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  //         crossAxisCount: 2,
                  //         childAspectRatio: 8.w / 9.h,
                  //         mainAxisSpacing: 15.w,
                  //         crossAxisSpacing: 15.w),
                  //     itemBuilder: (context, index) {
                  //       return Container(
                  //         decoration: BoxDecoration(
                  //             color: ColorResources.colorWhite,
                  //             boxShadow: [
                  //               BoxShadow(
                  //                 color: ColorResources.color670C38
                  //                     .withOpacity(0.4),
                  //                 spreadRadius: 2,
                  //                 blurRadius: 3,
                  //                 offset: const Offset(0, 0),
                  //               ),
                  //             ],
                  //             borderRadius: BorderRadius.circular(20.r)),
                  //         child: Column(
                  //           children: [
                  //             SizedBox(
                  //               height: 15.h,
                  //             ),

                  //             customCachedImageNetwork(
                  //                 imgUrl:
                  //                     '${HttpUrls.newsImageBaseUrl}${teamData.teamsData!.founders[index].image}',
                  //                 height: 100.h,
                  //                 width: 100.h,
                  //                 boxFit: BoxFit.contain,
                  //                 borderRadius: 0),
                  //             // Container(
                  //             //   height: 100.h,
                  //             //   width: 100.w,
                  //             //   decoration: const BoxDecoration(
                  //             //       image: DecorationImage(
                  //             //           image: AssetImage('assets/bejoy.jpg'))),
                  //             // ),
                  //             Text(teamData.teamsData!.founders[index].name,
                  //                 style: TextStyle(
                  //                     color: ColorResources.colorBlack,
                  //                     fontSize: 16.sp,
                  //                     fontWeight: FontWeight.w500)),
                  //             Text('Founder',
                  //                 style: TextStyle(
                  //                     color: ColorResources.colorBlack,
                  //                     fontSize: 14.sp,
                  //                     fontWeight: FontWeight.w400)),
                  //             Text(
                  //               '2000-2002',
                  //               style: TextStyle(
                  //                   color: ColorResources.colorBlack,
                  //                   fontSize: 14.sp,
                  //                   fontWeight: FontWeight.w500),
                  //             )
                  //           ],
                  //         ),
                  //       );
                  //     },
                  //   )
                  : Container();
            }),
            SizedBox(
              height: 20.h,
            ),
            GetBuilder<OurTeamController>(builder: (ourTeamData) {
              return ourTeamData.teamsData != null
                  ? Column(
                      children: List.generate(
                          ourTeamData.teamsData!.data.yearWiseLeaders.length,
                          (index) => Container(
                                margin: EdgeInsets.only(
                                    left: 15.w, right: 15.w, top: 15.h),
                                child: customCachedImageNetwork(
                                    boxFit: BoxFit.contain,
                                    imgUrl:
                                        '${HttpUrls.baseUrl}${ourTeamData.teamsData!.data.yearWiseLeaders[index].image}',
                                    height: 400.h,
                                    width: Get.width,
                                    borderRadius: 15.r),
                              )),
                    )
                  : Container();
            }),
          ],
        ),
      ),
    );
  }
}
