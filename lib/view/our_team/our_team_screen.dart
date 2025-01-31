import 'package:finq/core/colors/color_resources.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_appbar.dart';

class OurTeamScreen extends StatelessWidget {
  const OurTeamScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorResources.colorWhite,
      appBar: customAppBar(title: 'Meet Our'),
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
            GridView.builder(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: 5,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 15.w,
                  crossAxisSpacing: 15.w),
              itemBuilder: (context, index) {
                return Container(
                  width: 100.w,
                  height: 100.w,
                  decoration: BoxDecoration(
                      color: ColorResources.colorWhite,
                      boxShadow: [
                        BoxShadow(
                          color: ColorResources.color670C38.withOpacity(0.4),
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
                      Container(
                        height: 100.h,
                        width: 100.w,
                        decoration: const BoxDecoration(
                            image: DecorationImage(
                                image: AssetImage('assets/bejoy.jpg'))),
                      ),
                      Text('Bejoy Chacko',
                          style: TextStyle(
                              color: ColorResources.colorBlack,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w500)),
                      Text('Founder President',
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
                      )
                    ],
                  ),
                );
              },
            ),
            SizedBox(
              height: 20.h,
            )
          ],
        ),
      ),
    );
  }
}
