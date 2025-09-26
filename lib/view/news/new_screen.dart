import 'package:finq/controller/blogs/blogs_controller.dart';
import 'package:finq/controller/events/event_controller.dart';
import 'package:finq/core/colors/color_resources.dart';
import 'package:finq/http/service/http_urls.dart';
import 'package:finq/view/home/widgets/home_section_three.dart';
import 'package:finq/view/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:get/get.dart';

import '../../controller/news/news_controller.dart';

class NewsScreen extends StatefulWidget {
  const NewsScreen({
    super.key,
  });

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  final NewsController eventController = Get.put(NewsController());
  @override
  void initState() {
    eventController.newsApi(context);

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorResources.colorWhite,
      appBar: CustomAppbar.customAppBar(title: 'News'),
      body: SingleChildScrollView(
        child: GetBuilder<NewsController>(builder: (eventData) {
          return eventData.newsData != null
              ? Column(
                  children: List.generate(
                  eventData.newsData!.news.length,
                  (index) => Container(
                    margin:
                        EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.w),
                    padding:
                        EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.w),
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: ColorResources.color670C38.withOpacity(0.3),
                          spreadRadius: 3,
                          blurRadius: 3,
                          offset: const Offset(0, 0),
                        ),
                      ],
                      color: ColorResources.colorWhite,
                      borderRadius: BorderRadius.circular(15.r),
                    ),
                    child: Column(
                      children: [
                        customCachedImageNetwork(
                          imgUrl:
                              '${HttpUrls.newsImageBaseUrl}${eventData.newsData!.news[index].image}',
                          height: 300.h,
                          width: Get.width,
                          borderRadius: 15.r,
                        ),
                        SizedBox(
                          height: 15.h,
                        ),
                        Text(
                          eventData.newsData!.news[index].title,
                          style: TextStyle(
                              fontSize: 16.sp, fontWeight: FontWeight.w500),
                        ),
                        SizedBox(
                          height: 15.h,
                        ),
                        HtmlWidget(
                          eventData.newsData!.news[index].contant,
                          customStylesBuilder: (element) {
                            if (element.localName == 'p') {
                              return {
                                'font-size': '14px',
                                'color': 'black',
                                'font-weight': '400'
                              };
                            }
                            if (element.localName == 'img') {
                              return {'width': '100%', 'height': 'auto'};
                            }
                            return null;
                          },
                          customWidgetBuilder: (element) {
                            print('element name ${element.localName}');
                            if (element.localName == 'img') {
                              print('element check ${element.attributes}');
                              return customCachedImageNetwork(
                                boxFit: BoxFit.cover,
                                imgUrl: element.attributes['srcset']!
                                    .split(',')
                                    .map((s) => s.trim())
                                    .toList()[0]
                                    .replaceAll('1176w', ''),
                                height: 200.h,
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
                        )
                      ],
                    ),
                  ),
                ))
              : Container();
        }),
      ),
    );
  }
}
