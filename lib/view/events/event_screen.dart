import 'package:finq/controller/events/event_controller.dart';
import 'package:finq/core/colors/color_resources.dart';
import 'package:finq/http/service/http_urls.dart';
import 'package:finq/view/home/widgets/home_section_three.dart';
import 'package:finq/view/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:get/get.dart';

class EventScreen extends StatefulWidget {
  const EventScreen({super.key});

  @override
  State<EventScreen> createState() => _EventScreenState();
}

class _EventScreenState extends State<EventScreen> {
  final EventController eventController = Get.put(EventController());
  @override
  void initState() {
    eventController.eventApi(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorResources.colorWhite,
      appBar: CustomAppbar.customAppBar(title: 'Events'),
      body: SingleChildScrollView(
        child: GetBuilder<EventController>(builder: (eventData) {
          return eventData.eventsData != null
              ? Column(
                  children: List.generate(
                  eventData.eventsData!.news.length,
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
                              '${HttpUrls.newsImageBaseUrl}${eventData.eventsData!.news[index].image}',
                          height: 203.w,
                          width: Get.width,
                          borderRadius: 15.r,
                        ),
                        SizedBox(
                          height: 15.w,
                        ),
                        Text(
                          eventData.eventsData!.news[index].title,
                          style: TextStyle(
                              fontSize: 16.sp, fontWeight: FontWeight.w500),
                        ),
                        SizedBox(
                          height: 15.w,
                        ),
                        HtmlWidget(
                          eventData.eventsData!.news[index].contant,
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
