import 'package:finq/core/colors/color_resources.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeGridContainer extends StatelessWidget {
  const HomeGridContainer({
    super.key,
    required this.index,
    required this.containerTitle,
    required this.imgIcon,
    required this.onTap
  });

  final int index;
  final String containerTitle;
  final IconData imgIcon;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
          margin: EdgeInsets.only(left: 10.w),
          // padding: EdgeInsets.all(10.w),
          height: 80.h,
          width: 80.w,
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
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 40.w,
                height: 40.h,
                child:
                    Icon(imgIcon, color: ColorResources.color670C38, size: 30.sp),
              ),
              SizedBox(
                height: 10.h,
              ),
              SizedBox(
                // width: 169.w,
                child: Text(containerTitle,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: ColorResources.color670C38, fontSize: 12.sp)),
              ),
            ],
          )),
    );
  }
}
