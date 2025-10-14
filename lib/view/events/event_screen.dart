import 'package:finq/controller/events/event_controller.dart';
import 'package:finq/core/colors/color_resources.dart';
import 'package:finq/http/service/http_urls.dart';
import 'package:finq/view/home/widgets/home_section_three.dart';
import 'package:finq/view/login/widgets/custom_login_button.dart';
import 'package:finq/view/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shimmer/shimmer.dart';

import 'widget/comment_widget.dart';

class EventScreen extends StatefulWidget {
  const EventScreen({
    super.key,
  });

  @override
  State<EventScreen> createState() => _EventScreenState();
}

class _EventScreenState extends State<EventScreen> {
  final EventController eventController = Get.put(EventController());
  @override
  void initState() {
    eventController.eventApi(context);
    eventController.clearEventData();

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
                  eventData.eventsData!.results.length,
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
                          imgUrl: eventData.eventsData!.results[index].image,
                          height: 203.w,
                          width: Get.width,
                          borderRadius: 15.r,
                        ),
                        SizedBox(
                          height: 15.w,
                        ),
                        Text(
                          eventData.eventsData!.results[index].title,
                          style: TextStyle(
                              fontSize: 16.sp, fontWeight: FontWeight.w500),
                        ),
                        SizedBox(
                          height: 15.w,
                        ),
                        HtmlWidget(
                          eventData.eventsData!.results[index].description,
                        ),
                        SizedBox(
                          height: 10.w,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                IconButton(
                                  onPressed: () {
                                    eventController.eventComments(
                                        context,
                                        eventData.eventsData!.results[index].id
                                            .toString());

                                    showCommentsModalSimple(
                                      context,
                                      eventData.eventsData!.results[index].id
                                          .toString(),
                                    );

                                    // final commentList = eventData
                                    //     .eventCommentList
                                    //     .where((element) =>
                                    //         element.eventId.toString() ==
                                    //         eventData
                                    //             .eventsData!.results[index].id
                                    //             .toString())
                                    //     .toList();

                                    // print(
                                    //     'comment list ${commentList.length}   ${eventData.eventsData!.results[index].id}');

                                    //     showModalBottomSheet(
                                    //       context: context,
                                    //       shape: RoundedRectangleBorder(
                                    //         borderRadius: BorderRadius.vertical(
                                    //             top: Radius.circular(20.r)),
                                    //       ),
                                    //       builder: (ctx) {
                                    //         return GetBuilder<EventController>(
                                    //             builder: (eventCommentData) {
                                    //           return Cn(
                                    //             bottomSheet: Container(
                                    //               color: Colors.white,
                                    //               child: Padding(
                                    //                 padding:
                                    //                     const EdgeInsets.symmetric(
                                    //                         horizontal: 12,
                                    //                         vertical: 12),
                                    //                 child: TextFormField(
                                    //                   // controller: controller
                                    //                   //     .commentController,
                                    //                   controller: eventController
                                    //                       .commentController,
                                    //                   decoration: InputDecoration(
                                    //                     border:
                                    //                         const OutlineInputBorder(),
                                    //                     suffixIcon: IconButton(
                                    //                         onPressed: () async {
                                    //                           if (eventController
                                    //                               .commentController
                                    //                               .text
                                    //                               .isNotEmpty) {
                                    //                             await eventController
                                    //                                 .addEventComment(
                                    //                               context: context,
                                    //                               message:
                                    //                                   eventController
                                    //                                       .commentController
                                    //                                       .text,
                                    //                               eventId: eventData
                                    //                                   .eventsData!
                                    //                                   .results[
                                    //                                       index]
                                    //                                   .id
                                    //                                   .toString(),
                                    //                             );
                                    //                           } else {
                                    //                             ScaffoldMessenger
                                    //                                     .of(context)
                                    //                                 .showSnackBar(
                                    //                               const SnackBar(
                                    //                                 content: Text(
                                    //                                     'Please enter a comment'),
                                    //                               ),
                                    //                             );
                                    //                           }
                                    //                         },
                                    //                         icon: const Icon(
                                    //                             Icons.send)),
                                    //                     hintText: 'Add a comment',
                                    //                     hintStyle: TextStyle(
                                    //                         fontSize: 12.sp,
                                    //                         color: ColorResources
                                    //                             .color717789),
                                    //                   ),
                                    //                   onFieldSubmitted:
                                    //                       (value) async {
                                    //                     // controller.update();
                                    //                   },
                                    //                 ),
                                    //               ),
                                    //             ),
                                    //             child: Container(
                                    //               height: 500.h,
                                    //               width: Get.width,
                                    //               decoration: BoxDecoration(
                                    //                 color:
                                    //                     ColorResources.colorWhite,
                                    //                 borderRadius: BorderRadius.only(
                                    //                   topLeft:
                                    //                       Radius.circular(20.r),
                                    //                   topRight:
                                    //                       Radius.circular(20.r),
                                    //                 ),
                                    //               ),
                                    //               child: Column(
                                    //                 children: [
                                    //                   SizedBox(height: 10.h),
                                    //                   Text(
                                    //                     'Comments',
                                    //                     style: TextStyle(
                                    //                         fontSize: 16.sp,
                                    //                         fontWeight:
                                    //                             FontWeight.w500),
                                    //                   ),
                                    //                   SizedBox(height: 10.h),
                                    //                   const Divider(),
                                    //                   SizedBox(height: 10.h),
                                    //                   eventCommentData
                                    //                               .eventCommentList
                                    //                               ?.results
                                    //                               .isEmpty ??
                                    //                           true
                                    //                       ? Center(
                                    //                           child: Text(
                                    //                             '${eventCommentData.eventCommentList?.results.length} Comments',
                                    //                             style: TextStyle(
                                    //                                 fontSize: 12.sp,
                                    //                                 color: ColorResources
                                    //                                     .color717789),
                                    //                           ),
                                    //                         )
                                    //                       : SingleChildScrollView(
                                    //                           child: Column(
                                    //                             crossAxisAlignment:
                                    //                                 CrossAxisAlignment
                                    //                                     .start,
                                    //                             children: List.generate(
                                    //                                 eventCommentData
                                    //                                         .eventCommentList
                                    //                                         ?.results
                                    //                                         .length ??
                                    //                                     0, (index) {
                                    //                               return Container(
                                    //                                 width:
                                    //                                     Get.width,
                                    //                                 padding:
                                    //                                     EdgeInsets
                                    //                                         .all(10
                                    //                                             .w),
                                    //                                 margin: EdgeInsets
                                    //                                     .only(
                                    //                                         left: 10
                                    //                                             .w,
                                    //                                         right: 10
                                    //                                             .w,
                                    //                                         bottom:
                                    //                                             10.h),
                                    //                                 decoration: BoxDecoration(
                                    //                                     color: ColorResources
                                    //                                         .colorWhite,
                                    //                                     borderRadius:
                                    //                                         BorderRadius.circular(10
                                    //                                             .r),
                                    //                                     border: Border.all(
                                    //                                         color: ColorResources
                                    //                                             .color670C38
                                    //                                             .withOpacity(0.3))),
                                    //                                 child: Column(
                                    //                                   crossAxisAlignment:
                                    //                                       CrossAxisAlignment
                                    //                                           .start,
                                    //                                   children: [
                                    //                                     Text(
                                    //                                         eventCommentData.eventCommentList?.results[index].name ??
                                    //                                             '',
                                    //                                         style: TextStyle(
                                    //                                             fontSize:
                                    //                                                 14.sp,
                                    //                                             fontWeight: FontWeight.bold)),
                                    //                                     SizedBox(
                                    //                                         height:
                                    //                                             5.h),
                                    //                                     Text(
                                    //                                         '${eventCommentData.eventCommentList?.results[index].message.toString()}',
                                    //                                         style: TextStyle(
                                    //                                             fontSize:
                                    //                                                 12.sp)),
                                    //                                     SizedBox(
                                    //                                         height:
                                    //                                             5.h),
                                    //                                     Text(
                                    //                                         DateFormat().format(eventCommentData.eventCommentList?.results[index].createdAt ??
                                    //                                             DateTime
                                    //                                                 .now()),
                                    //                                         style: TextStyle(
                                    //                                             fontSize:
                                    //                                                 10.sp,
                                    //                                             color: ColorResources.color717789)),
                                    //                                   ],
                                    //                                 ),
                                    //                               );
                                    //                             }),
                                    //                           ),
                                    //                         )
                                    //                 ],
                                    //               ),
                                    //             ),
                                    //           );
                                    //         });
                                    //       },
                                    //     );
                                  },
                                  icon: const Icon(
                                    Icons.comment_outlined,
                                    color: ColorResources.color670C38,
                                  ),
                                ), // Share Button
                                IconButton(
                                    onPressed: () {
                                      final String url =
                                          '${HttpUrls.baseUrl}${eventData.eventsData!.results[index].id}/eventspost';
                                      final String title = eventData
                                          .eventsData!.results[index].title;

                                      Share.share(
                                        Uri.encodeFull(url),
                                        subject: title,
                                      );
                                    },
                                    icon: const Icon(
                                      Icons.share,
                                      color: ColorResources.color670C38,
                                    ))
                              ],
                            ),

                            InkWell(
                              onTap: () {
                                showModalBottomSheet(
                                  context: context,
                                  isScrollControlled: true, // This is important
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.vertical(
                                        top: Radius.circular(20.r)),
                                  ),
                                  builder: (ctx) {
                                    return DraggableScrollableSheet(
                                      expand: false,
                                      initialChildSize:
                                          0.85, // % of screen height
                                      minChildSize: 0.4,
                                      maxChildSize: 0.95,
                                      builder: (context, scrollController) {
                                        return Container(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 15.w),
                                          decoration: BoxDecoration(
                                            color: ColorResources.colorWhite,
                                            borderRadius: BorderRadius.only(
                                              topLeft: Radius.circular(20.r),
                                              topRight: Radius.circular(20.r),
                                            ),
                                          ),
                                          child: SingleChildScrollView(
                                            controller: scrollController,
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                SizedBox(height: 10.h),
                                                Center(
                                                  child: Text(
                                                    'Register Now',
                                                    style: TextStyle(
                                                        fontSize: 16.sp,
                                                        fontWeight:
                                                            FontWeight.w500),
                                                  ),
                                                ),
                                                SizedBox(height: 10.h),
                                                const Divider(),
                                                SizedBox(height: 10.h),
                                                // All your TextFormFields here...

                                                GetBuilder<EventController>(
                                                    builder: (eventData) {
                                                  return Form(
                                                      key: eventData.formKey,
                                                      child: Column(
                                                        children: [
                                                          TextFormField(
                                                            autovalidateMode:
                                                                AutovalidateMode
                                                                    .onUserInteraction,
                                                            controller: eventData
                                                                .fullNameController,
                                                            decoration:
                                                                const InputDecoration(
                                                              hintText:
                                                                  'Full Name',
                                                            ),
                                                            validator: eventData
                                                                .validateFullName,
                                                          ),
                                                          SizedBox(
                                                              height: 10.h),
                                                          TextFormField(
                                                            controller: eventData
                                                                .emailController,
                                                            autovalidateMode:
                                                                AutovalidateMode
                                                                    .onUserInteraction,
                                                            decoration:
                                                                const InputDecoration(
                                                              hintText:
                                                                  'Email Address',
                                                            ),
                                                            validator: eventData
                                                                .validateEmail,
                                                          ),
                                                          SizedBox(
                                                              height: 10.h),
                                                          TextFormField(
                                                            controller: eventData
                                                                .phoneController,
                                                            autovalidateMode:
                                                                AutovalidateMode
                                                                    .onUserInteraction,
                                                            decoration:
                                                                const InputDecoration(
                                                              hintText:
                                                                  'Phone Number',
                                                            ),
                                                            validator: eventData
                                                                .validatePhone,
                                                          ),
                                                          SizedBox(
                                                              height: 10.h),
                                                          TextFormField(
                                                            controller: eventData
                                                                .qchpNumController,
                                                            decoration:
                                                                const InputDecoration(
                                                              hintText:
                                                                  'QCHP Number (Optional)',
                                                            ),
                                                          ),
                                                          SizedBox(
                                                              height: 10.h),
                                                          TextFormField(
                                                            controller:
                                                                eventController
                                                                    .qidNumController,
                                                            decoration:
                                                                const InputDecoration(
                                                              hintText:
                                                                  'QID Number (Optional)',
                                                            ),
                                                          ),
                                                        ],
                                                      ));
                                                }),

                                                SizedBox(height: 20.h),
                                                CustomLoginButton(
                                                    onTap: () {
                                                      if (eventController
                                                          .formKey.currentState!
                                                          .validate()) {
                                                        eventController.eventRegister(
                                                            eventId: eventData
                                                                .eventsData!
                                                                .results[index]
                                                                .id
                                                                .toString(),
                                                            context: context,
                                                            fullName:
                                                                eventController
                                                                    .fullNameController
                                                                    .text,
                                                            email: eventController
                                                                .emailController
                                                                .text,
                                                            phone: eventController
                                                                .phoneController
                                                                .text,
                                                            qchpNum: eventController
                                                                .qchpNumController
                                                                .text,
                                                            qidNum: eventController
                                                                .qidNumController
                                                                .text);
                                                      }
                                                    },
                                                    buttonText: 'Register'),
                                                SizedBox(height: 20.h),
                                              ],
                                            ),
                                          ),
                                        );
                                      },
                                    );
                                  },
                                );
                              },
                              child: Container(
                                  height: 40.h,
                                  width: 150.w,
                                  decoration: BoxDecoration(
                                      color: ColorResources.color670C38,
                                      boxShadow: [
                                        BoxShadow(
                                          color: ColorResources.color670C38
                                              .withValues(alpha: 0.3),
                                          spreadRadius: 3,
                                          blurRadius: 3,
                                          offset: const Offset(0, 0),
                                        ),
                                      ],
                                      borderRadius:
                                          BorderRadius.circular(20.r)),
                                  child: Center(
                                    child: Shimmer.fromColors(
                                      baseColor: Colors.purple.shade100,
                                      highlightColor: Colors.purple.shade400,
                                      period: const Duration(seconds: 3),
                                      child: Text(
                                        'Register Now',
                                        style: TextStyle(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  )),
                            )

                            // FloatingActionButton(
                            //   onPressed: () {},
                            //   backgroundColor: ColorResources.color670C38,
                            //   child: const Icon(Icons.share),
                            // ),
                          ],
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
