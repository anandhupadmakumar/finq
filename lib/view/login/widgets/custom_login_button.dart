
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/colors/color_resources.dart';

class CustomLoginButton extends StatelessWidget {
  const CustomLoginButton({
    required this.onTap,
    required this.buttonText,
    super.key,
  });
  final Function() onTap;
  final String buttonText;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      onSecondaryTap: null,
      borderRadius: BorderRadius.circular(20.r),
      child: Container(
        height: 50.h,
        width: 303.w,
        decoration: BoxDecoration(
            color: ColorResources.color670C38,
            borderRadius: BorderRadius.circular(20.r)),
        child: Center(
          child: Text(
            buttonText,
            style: TextStyle(color: ColorResources.colorWhite, fontSize: 14.sp),
          ),
        ),
      ),
    );
  }
}
