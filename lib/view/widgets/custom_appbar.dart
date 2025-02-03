
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../core/colors/color_resources.dart';


class  CustomAppbar {

static PreferredSize customAppBar({required String title,bool isBackButton=true}) {
  return PreferredSize(
      preferredSize: Size(130.w, 130.h),
      child: Container(
        color: ColorResources.color670C38,
        height: 120.h,
        alignment: Alignment.bottomCenter,
        child: AppBar(
          centerTitle: true,
          backgroundColor: ColorResources.color670C38,
          leading: isBackButton==true?IconButton(
            padding: EdgeInsets.zero,
              onPressed: () {
                Get.back();
              },
              icon: Container(
                height: 40.h,
                width: 40.w,
                decoration: BoxDecoration(
                    border: Border.all(color: ColorResources.colorWhite),
                    shape: BoxShape.circle),
                child: Center(
                  child: Icon(
                    Icons.arrow_back_ios,
                    size: 18.sp,
                    color: ColorResources.colorWhite,
                  ),
                ),
              )):Container(),
          title: Text(
            title,
            style: TextStyle(
              color: ColorResources.colorWhite,
              fontSize: 20.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      )

      // child: Container(
      //   height: 130.h,
      //   color: ColorResources.color670C38,
      //   child: Align(

      //     child: Row(
      //       crossAxisAlignment: CrossAxisAlignment.end,
      //       children: [
      //         IconButton(
      //             onPressed: () {
      //               Get.back();
      //             },
      //             icon: Container(
      //               height: 40.w,
      //               width: 40.w,
      //               decoration: BoxDecoration(
      //                   border: Border.all(color: ColorResources.colorWhite),
      //                   shape: BoxShape.circle),
      //               child: Center(
      //                 child: Icon(
      //                   Icons.arrow_back_ios,
      //                   size: 20.sp,
      //                   color: ColorResources.colorWhite,
      //                 ),
      //               ),
      //             )),
      //         SizedBox(
      //           width: 30.w,
      //         ),
      //         Text(
      //           'Meet Our',
      //           style: TextStyle(
      //             color: ColorResources.colorWhite,
      //             fontSize: 20.sp,
      //             fontWeight: FontWeight.w500,
      //           ),
      //         )
      //       ],
      //     ),
      //   ),
      // )

      );
  
}

}