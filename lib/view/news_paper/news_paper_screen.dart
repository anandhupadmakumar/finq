import 'package:finq/controller/news_letter/news_letter_controller.dart';
import 'package:finq/http/service/http_urls.dart';
import 'package:finq/view/home/widgets/home_section_three.dart';
import 'package:finq/view/news_paper/news_paper_inner_screen.dart';
import 'package:finq/view/profile/profile_screen.dart';
import 'package:finq/view/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../core/colors/color_resources.dart';

class NewsPaperScreen extends StatefulWidget {
  const NewsPaperScreen({super.key});

  @override
  State<NewsPaperScreen> createState() => _NewsPaperScreenState();
}

class _NewsPaperScreenState extends State<NewsPaperScreen> {
  final NewsLetterController newsLetterController =
      Get.put(NewsLetterController());
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      newsLetterController.newsLetterApi(context);
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorResources.colorWhite,
      appBar: CustomAppbar.customAppBar(title: 'News Letter'),
      body: GetBuilder<NewsLetterController>(builder: (newsLetterData) {
        return newsLetterData.newsLetterData != null
            ? SingleChildScrollView(
                child: Center(
                  child: Column(
                    children: List.generate(
                      newsLetterData.newsLetterData!.newsletter.length,
                      (index) => InkWell(
                        onTap: () {
                          Get.to(() => NewsPaperInnerScreen(
                                pdfUrl: newsLetterData
                                    .newsLetterData!.newsletter[index].newsPdf,
                              ));
                        },
                        child: Container(
                          margin: EdgeInsets.only(top: 20.h),
                          padding: EdgeInsets.all(10.w),
                          width: 300.w,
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
                            children: [
                              SizedBox(
                                height: 15.h,
                              ),
                              customCachedImageNetwork(
                                  boxFit: BoxFit.contain,
                                  imgUrl:
                                      "${HttpUrls.newsImageBaseUrl}${newsLetterData.newsLetterData!.newsletter[index].image}",
                                  height: 400.h,
                                  width: Get.width,
                                  borderRadius: 15.r),
                              SizedBox(
                                height: 15.h,
                              ),
                              Text(
                                newsLetterData
                                    .newsLetterData!.newsletter[index].title,
                                style: TextStyle(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w500),
                              ),
                              SizedBox(
                                height: 15.h,
                              ),
                              Text(
                                DateFormat('yyyy-MM-dd').format(newsLetterData
                                    .newsLetterData!
                                    .newsletter[index]
                                    .newsDate),
                                style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400),
                              ),
                              SizedBox(
                                height: 15.h,
                              ),
                              Text(
                                'Read more >>',
                                style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w500,
                                    color: ColorResources.color670C38),
                              ),
                              SizedBox(
                                height: 15.h,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              )
            : Container();
      }),
    );
  }
}
