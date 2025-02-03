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

class BlogsScreen extends StatefulWidget {
  const BlogsScreen({super.key});

  @override
  State<BlogsScreen> createState() => _BlogsScreenState();
}

class _BlogsScreenState extends State<BlogsScreen> {
  final BlogsController eventController = Get.put(BlogsController());
  @override
  void initState() {
    eventController.blogsApi(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorResources.colorWhite,
      appBar: CustomAppbar.customAppBar(title: 'Blogs'),
      body: SingleChildScrollView(
        child: GetBuilder<BlogsController>(builder: (eventData) {
          return eventData.blogsData != null
              ? Column(
                  children: List.generate(
                  eventData.blogsData!.news.length,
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
                              '${HttpUrls.newsImageBaseUrl}${eventData.blogsData!.news[index].image}',
                          height: 203.w,
                          width: Get.width,
                          borderRadius: 15.r,
                        ),
                        SizedBox(
                          height: 15.w,
                        ),
                        Text(
                          eventData.blogsData!.news[index].title,
                          style: TextStyle(
                              fontSize: 16.sp, fontWeight: FontWeight.w500),
                        ),
                        SizedBox(
                          height: 15.w,
                        ),
                        HtmlWidget(
                          eventData.blogsData!.news[index].description,
                        ),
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
