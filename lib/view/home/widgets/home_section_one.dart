import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/constants/home_data.dart';
import 'home_grid_container.dart';

class SectionOne extends StatelessWidget {
  const SectionOne({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: SizedBox(
        height: 110.h,
        width: Get.width,
        child: ListView(
          padding: EdgeInsets.all(5.w),
          scrollDirection: Axis.horizontal,
          children: List.generate(homeData.length, (index) {
            return HomeGridContainer(
              index: index,
              onTap: homeData[index]['function'],
              containerTitle: homeData[index]['title'],
              imgIcon: homeData[index]['icon'],
              
            );
          }),
        ),
      ),
    );
  }
}
