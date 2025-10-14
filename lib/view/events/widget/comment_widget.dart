// ========================================
// FIXED COMMENTS MODAL BOTTOM SHEET
// ========================================
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../controller/events/event_controller.dart';

void showCommentsModal(BuildContext context, String eventId, int index) {
  final eventController = Get.find<EventController>();

  showModalBottomSheet(
    context: context,
    isScrollControlled: true, // IMPORTANT: Allows full height control
    backgroundColor: Colors.transparent, // Make background transparent
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
    ),
    builder: (ctx) {
      return GetBuilder<EventController>(
        builder: (eventCommentData) {
          return DraggableScrollableSheet(
            initialChildSize: 0.75, // 75% of screen height
            minChildSize: 0.5, // Minimum 50%
            maxChildSize: 0.95, // Maximum 95%
            builder: (context, scrollController) {
              return Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(20.r),
                  ),
                ),
                child: Column(
                  children: [
                    // Header
                    Container(
                      padding: EdgeInsets.symmetric(vertical: 10.h),
                      child: Column(
                        children: [
                          // Drag Handle
                          Container(
                            width: 40.w,
                            height: 4.h,
                            decoration: BoxDecoration(
                              color: Colors.grey[300],
                              borderRadius: BorderRadius.circular(2.r),
                            ),
                          ),
                          SizedBox(height: 10.h),
                          Text(
                            'Comments',
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(height: 10.h),
                          const Divider(height: 1),
                        ],
                      ),
                    ),

                    // Comments List (Scrollable)
                    Expanded(
                      child: eventCommentData.eventCommentList?.results.isEmpty ?? true
                          ? Center(
                              child: Text(
                                'No Comments Yet',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: Colors.grey,
                                ),
                              ),
                            )
                          : ListView.builder(
                              controller: scrollController, // IMPORTANT: Use the scrollController
                              padding: EdgeInsets.symmetric(
                                horizontal: 12.w,
                                vertical: 10.h,
                              ),
                              itemCount: eventCommentData.eventCommentList?.results.length ?? 0,
                              itemBuilder: (context, index) {
                                final comment = eventCommentData.eventCommentList!.results[index];
                                return Container(
                                  width: Get.width,
                                  padding: EdgeInsets.all(12.w),
                                  margin: EdgeInsets.only(bottom: 10.h),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(10.r),
                                    border: Border.all(
                                      color: Colors.grey.withOpacity(0.3),
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        comment.name ?? '',
                                        style: TextStyle(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(height: 5.h),
                                      Text(
                                        comment.message?.toString() ?? '',
                                        style: TextStyle(fontSize: 12.sp),
                                      ),
                                      SizedBox(height: 5.h),
                                      Text(
                                        DateFormat('dd MMM yyyy, hh:mm a').format(
                                          comment.createdAt ?? DateTime.now(),
                                        ),
                                        style: TextStyle(
                                          fontSize: 10.sp,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                    ),

                    // Comment Input (Fixed at bottom)
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.2),
                            blurRadius: 4,
                            offset: const Offset(0, -2),
                          ),
                        ],
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 8.h,
                      ),
                      child: SafeArea(
                        child: Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: eventController.commentController,
                                decoration: InputDecoration(
                                  hintText: 'Add a comment',
                                  hintStyle: TextStyle(
                                    fontSize: 12.sp,
                                    color: Colors.grey,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(25.r),
                                    borderSide: BorderSide(
                                      color: Colors.grey.shade300,
                                    ),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(25.r),
                                    borderSide: BorderSide(
                                      color: Colors.grey.shade300,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(25.r),
                                    borderSide: BorderSide(
                                      color: Colors.blue,
                                    ),
                                  ),
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 16.w,
                                    vertical: 12.h,
                                  ),
                                  suffixIcon: IconButton(
                                    onPressed: () async {
                                      if (eventController.commentController.text.isNotEmpty) {
                                        await eventController.addEventComment(
                                          context: context,
                                          message: eventController.commentController.text,
                                          eventId: eventId,
                                        );
                                        eventController.commentController.clear();
                                      } else {
                                        Get.snackbar(
                                          'Error',
                                          'Please enter a comment',
                                          snackPosition: SnackPosition.BOTTOM,
                                          backgroundColor: Colors.red.withOpacity(0.8),
                                          colorText: Colors.white,
                                        );
                                      }
                                    },
                                    icon: const Icon(Icons.send),
                                    color: Colors.blue,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      );
    },
  );
}

// ========================================
// ALTERNATIVE: SIMPLER FIXED VERSION
// ========================================
void showCommentsModalSimple(BuildContext context, String eventId) {
  final eventController = Get.find<EventController>();

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
    ),
    builder: (ctx) {
      return Container(
        height: MediaQuery.of(context).size.height * 0.85, // 85% of screen
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
        ),
        child: Column(
          children: [
            // Header
            SizedBox(height: 10.h),
            Container(
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
            SizedBox(height: 10.h),
            Text(
              'Comments',
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 10.h),
            const Divider(height: 1),

            // Comments List (Scrollable)
            Expanded(
              child: GetBuilder<EventController>(
                builder: (eventCommentData) {
                  if (eventCommentData.eventCommentList?.results.isEmpty ?? true) {
                    return Center(
                      child: Text(
                        'No Comments Yet',
                        style: TextStyle(fontSize: 14.sp, color: Colors.grey),
                      ),
                    );
                  }

                  return ListView.builder(
                    padding: EdgeInsets.all(12.w),
                    itemCount: eventCommentData.eventCommentList?.results.length ?? 0,
                    itemBuilder: (context, index) {
                      final comment = eventCommentData.eventCommentList!.results[index];
                      return Container(
                        padding: EdgeInsets.all(12.w),
                        margin: EdgeInsets.only(bottom: 10.h),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10.r),
                          border: Border.all(color: Colors.grey.withOpacity(0.3)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              comment.name ?? '',
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 5.h),
                            Text(
                              comment.message?.toString() ?? '',
                              style: TextStyle(fontSize: 12.sp),
                            ),
                            SizedBox(height: 5.h),
                            Text(
                              DateFormat('dd MMM yyyy, hh:mm a').format(
                                comment.createdAt ?? DateTime.now(),
                              ),
                              style: TextStyle(
                                fontSize: 10.sp,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),

            // Comment Input (Fixed at bottom)
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    blurRadius: 4,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
              child: SafeArea(
                child: TextField(
                  controller: eventController.commentController,
                  decoration: InputDecoration(
                    hintText: 'Add a comment',
                    hintStyle: TextStyle(fontSize: 12.sp, color: Colors.grey),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25.r),
                    ),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 12.h,
                    ),
                    suffixIcon: IconButton(
                      onPressed: () async {
                        if (eventController.commentController.text.isNotEmpty) {
                          await eventController.addEventComment(
                            context: context,
                            message: eventController.commentController.text,
                            eventId: eventId,
                          );
                          eventController.commentController.clear();
                        }
                      },
                      icon: const Icon(Icons.send,color: Colors.blue,),
                      
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    },
  );
}

// ========================================
// USAGE IN YOUR ICON BUTTON
// ========================================
// IconButton(
//   onPressed: () {
//     // Get event ID from your data
//     final eventId = eventData.eventsData!.results[index].id.toString();
    
//     // Show comments modal
//     showCommentsModal(context, eventId, index);
    
//     // Or use simpler version
//     // showCommentsModalSimple(context, eventId);
//   },
//   icon: const Icon(
//     Icons.comment_outlined,
//     color: ColorResources.color670C38,
//   ),
// )