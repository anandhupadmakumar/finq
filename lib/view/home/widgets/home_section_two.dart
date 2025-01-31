import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/colors/color_resources.dart';

class SectionTwo extends StatelessWidget {
  const SectionTwo({
    super.key,
    required this.title,
    required this.onTap,
  });
  final String title;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
                color: ColorResources.color670C38,
                fontSize: 16.sp,
                fontWeight: FontWeight.w400),
          ),
          InkWell(
            onTap:onTap ,
            child: Text(
              'See All',
              style: TextStyle(
                  color: ColorResources.color670C38,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400),
            ),
          )
        ],
      ),
    );
  }
}
