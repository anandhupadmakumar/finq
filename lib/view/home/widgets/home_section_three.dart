import 'package:cached_network_image/cached_network_image.dart';
import 'package:finq/controller/home/home_controller.dart';
import 'package:finq/http/service/http_urls.dart';
import 'package:finq/http/service/loader.dart';
import 'package:finq/view/news/new_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:shimmer/shimmer.dart';

import '../../../core/colors/color_resources.dart';
import '../../news/news_details_screen.dart';

const htmlContent = """
      <p><img alt="" srcset="https://finq.info/wp-content/uploads/2021/11/MEDCamp-Morning-Shift-112024.jpg 1176w, https://finq.info/wp-content/uploads/2021/11/MEDCamp-Morning-Shift-112024-300x125.jpg 300w, https://finq.info/wp-content/uploads/2021/11/MEDCamp-Morning-Shift-112024-1024x426.jpg 1024w, https://finq.info/wp-content/uploads/2021/11/MEDCamp-Morning-Shift-112024-768x319.jpg 768w" sizes="100vw" width="1176"></p><p><img alt="" srcset="https://finq.info/wp-content/uploads/2021/11/MEDCamp-Evening-Shift-112024.jpg 1176w, https://finq.info/wp-content/uploads/2021/11/MEDCamp-Evening-Shift-112024-300x125.jpg 300w, https://finq.info/wp-content/uploads/2021/11/MEDCamp-Evening-Shift-112024-1024x426.jpg 1024w, https://finq.info/wp-content/uploads/2021/11/MEDCamp-Evening-Shift-112024-768x319.jpg 768w" sizes="100vw" width="1176"></p>
      """;

class HomeSectionThree extends StatelessWidget {
  HomeSectionThree({super.key});
  final HomeController homeController = Get.find();
  @override
  Widget build(BuildContext context) {
    return Container(
      // height: 520.h,
      child: Center(
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: GetBuilder<HomeController>(builder: (homeData) {
              if (homeData.dashboardData == null) {
                return Container();
              } else {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: List.generate(
                    homeData.dashboardData!.dashboardData.recentNews.length,
                    (index) => InkWell(
                      onTap: () {
                        Get.to(() => NewsDetailsScreen(
                              newsDAta: homeData.dashboardData!.dashboardData.recentNews[index],
                            ));
                      },
                      child: Container(
                        margin: EdgeInsets.only(left: 20.w),
                        width: 270.w,
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color:
                                  ColorResources.color670C38.withOpacity(0.3),
                              spreadRadius: 3,
                              blurRadius: 3,
                              offset: const Offset(0, 0),
                            ),
                          ],
                          color: ColorResources.colorWhite,
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            customCachedImageNetwork(
                              imgUrl:
                                  '${HttpUrls.baseUrl}${homeData.dashboardData!.dashboardData.recentNews[index].image}',
                              height: 200.h,
                              width: Get.width,
                              borderRadius: 20.r,
                            ),
                            // Container(
                            //   height: 200.h,
                            //   width: Get.width,
                            //   decoration: BoxDecoration(
                            //     borderRadius: BorderRadius.only(
                            //         topLeft: Radius.circular(20.r),
                            //         topRight: Radius.circular(20.r)),
                            //     image: DecorationImage(
                            //         fit: BoxFit.cover,
                            //         image: CachedNetworkImage(
                            //           imageUrl:
                            //               '${HttpUrls.newsImageBaseUrl}${homeData.dashboardData!.news[index].image}',
                            //         ) as ImageProvider

                            //         //  NetworkImage(
                            //         //     ),
                            //         ),
                            //   ),
                            // ),
                            SizedBox(
                              height: 15.h,
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 15.w),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Icon(
                                    Icons.person,
                                    size: 18.sp,
                                    color: ColorResources.color670C38,
                                  ),
                                  SizedBox(
                                    width: 10.w,
                                  ),
                                  Text(
                                      homeData.dashboardData!.dashboardData.recentNews[index].title,
                                      style: TextStyle(
                                          color: ColorResources.color670C38,
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w400)),
                                ],
                              ),
                            ),
                            SizedBox(
                              height: 15.h,
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 15.w),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    homeData.dashboardData!.dashboardData.recentNews[index].title,
                                    overflow:
                                        homeController.maxLineValues[index] !=
                                                null
                                            ? TextOverflow.ellipsis
                                            : null,
                                    style: TextStyle(
                                        color: ColorResources.color670C38,
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.w500),
                                  ),
                                  SizedBox(
                                    height: 15.h,
                                  ),

                                  SizedBox(
                                    height:
                                        homeController.maxLineValues[index] !=
                                                null
                                            ? 100.h
                                            : null,
                                    child: SingleChildScrollView(
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      child: HtmlWidget(
                                        homeData.dashboardData!.dashboardData.recentNews[index]
                                            .description,
                                        customStylesBuilder: (element) {
                                          if (element.localName == 'p') {
                                            return {
                                              'font-size': '14px',
                                              'color': 'black',
                                              'font-weight': '400'
                                            };
                                          }
                                          if (element.localName == 'img') {
                                            return {
                                              'width': '100%',
                                              'height': 'auto'
                                            };
                                          }
                                          return null;
                                        },
                                        customWidgetBuilder: (element) {
                                          print(
                                              'element name ${element.localName}');
                                          if (element.localName == 'img') {
                                            print(
                                                'element check ${element.attributes}');
                                            return customCachedImageNetwork(
                                              boxFit: BoxFit.contain,
                                              imgUrl: element
                                                  .attributes['srcset']!
                                                  .split(',')
                                                  .map((s) => s.trim())
                                                  .toList()[0]
                                                  .replaceAll('1176w', ''),
                                              height: 100.h,
                                              width: Get.width,
                                              borderRadius: 10.r,
                                            );
                                          }
                                          return null;
                                        },
                                        onTapImage: (metadata) {
                                          print(
                                              'Tapped on image: ${metadata.sources.first.url}');
                                        },
                                        onTapUrl: (url) async {
                                          print('Tapped on link: $url');
                                          return true;
                                        },
                                        textStyle: TextStyle(
                                            color: ColorResources.colorBlack,
                                            fontSize: 14.sp,
                                            overflow: TextOverflow.ellipsis,
                                            fontWeight: FontWeight.w400),
                                      ),
                                    ),
                                  ),

                                  // HtmlWidget(
                                  //   homeData.dashboardData!.news[index].contant,
                                  //   // maxLines: homeController.maxLineValues[index],
                                  //   textStyle: TextStyle(
                                  //       color: ColorResources.colorBlack,
                                  //       fontSize: 14.sp,
                                  //       fontWeight: FontWeight.w400),

                                  // ),
                                  SizedBox(
                                    height: 30.h,
                                  ),
                                  InkWell(
                                    onTap: () {
                                      Get.to(() => NewsDetailsScreen(
                                            newsDAta: homeData
                                                .dashboardData!.dashboardData.recentNews[index],
                                          ));
                                      // if (homeController.maxLineValues[index] !=
                                      //         null &&
                                      //     homeController.maxLineValues[index] ==
                                      //         4) {
                                      //   homeController.maxLineValues[index] =
                                      //       null;
                                      //   homeController.update();
                                      // } else {
                                      //   homeController.maxLineValues[index] = 4;
                                      //   homeController.update();
                                      // }
                                    },
                                    child: Text(
                                      homeController.maxLineValues[index] !=
                                              null
                                          ? 'Read More >>'
                                          : 'Read Less >>',
                                      style: TextStyle(
                                          color: ColorResources.colorBlue,
                                          fontSize: 14.sp),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 15.h,
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }
            }),
          ),
        ),
      ),
    );
  }
}

class customCachedImageNetwork extends StatelessWidget {
  const customCachedImageNetwork({
    super.key,
    required this.imgUrl,
    required this.height,
    required this.width,
    required this.borderRadius,
    this.boxFit = BoxFit.cover,
  });

  final String imgUrl;
  final double height;
  final double width;
  final double borderRadius;
  final BoxFit boxFit;

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: imgUrl,
      imageBuilder: (context, imageProvider) => Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(borderRadius),
              topRight: Radius.circular(borderRadius)),
          image: DecorationImage(
            image: imageProvider,
            fit: boxFit,
          ),
        ),
      ),
      placeholder: (context, url) => Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        child: Container(
          width: width,
          height: height,
          color: Colors.white,
        ),
      ),
      errorWidget: (context, url, error) => const Icon(Icons.error),
    );
  }
}
