
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../controller/sign_up/sign_up_controller.dart';
import '../../../core/colors/color_resources.dart';

class CustomSignUpDropDownField extends StatelessWidget {
  CustomSignUpDropDownField({
    super.key,
    required this.signUpController,
    required this.items,
    required this.selectedValue,
    required this.hintText,
    required this.sufixIcon,
  });

  final SignUpController signUpController;
  final List<String> items;
  RxString selectedValue;
  final String hintText;
  final IconData sufixIcon;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      iconEnabledColor: ColorResources.colorWhite,
      iconDisabledColor: ColorResources.colorWhite,
      dropdownColor: ColorResources.color717789,
      style: TextStyle(color: ColorResources.colorWhite, fontSize: 16.sp),
      decoration: InputDecoration(
        isDense: true,
        prefixIcon: Icon(
          sufixIcon,
          size: 18.sp,
          color: ColorResources.colorWhite,
        ),
        hintText: hintText,
        hintStyle: TextStyle(
          color: ColorResources.colorOffWhite,
          fontSize: 16.sp,
        ),
        filled: true,
        fillColor: ColorResources.color717789,
        border: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(8.0.r), // Optional for rounded corners
          borderSide: BorderSide.none,
        ),
        contentPadding: EdgeInsets.symmetric(
            horizontal: 10.w, vertical: 15.0.w), // Adjust padding for height
      ),
      value: selectedValue.value == '' ? null : selectedValue.value,
      items: items
          .map((qualification) => DropdownMenuItem<String>(
                value: qualification,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(qualification),
                ),
              ))
          .toList(),
      onChanged: (value) {
        if (value != null) {
          selectedValue.value = value;
        }
      },
      //   validator: (value) =>
      //       value == null ? 'Please select a qualification' : null,
    );
  }
}