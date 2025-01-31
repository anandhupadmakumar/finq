import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/colors/color_resources.dart';

class customTextField extends StatelessWidget {
  const customTextField({
    required this.prefixIcon,
    required this.hintText,
    required this.controller,
    required this.validator,
    required this.onChanged,
    this.inputFormatters,
    this.keyboardType,
    this.focusNode,
    this.obsecure = false,
    this.showError = false,
    this.filledColor = ColorResources.color717789,
    this.sufixIconButton,
    super.key,
  });
  final Widget? sufixIconButton;

  final bool showError;
  final String hintText;
  final IconData prefixIcon;
  final TextEditingController controller;
  final List<TextInputFormatter>? inputFormatters;
  final Color filledColor;

  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final bool obsecure;

  final FocusNode? focusNode;

  final void Function(String)? onChanged;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: obsecure,
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      inputFormatters: inputFormatters,
      onChanged: onChanged,
      focusNode: focusNode,
      decoration: InputDecoration(
        hintStyle:
            TextStyle(color: ColorResources.colorOffWhite, fontSize: 16.sp),
        hintText: hintText,
        errorText: showError ? validator?.call(controller.text) : null,
        prefixIcon: Icon(
          prefixIcon,
          size: 18.sp,
          color: ColorResources.colorWhite,
        ),
        suffixIcon: sufixIconButton,
        filled: true,
        fillColor: filledColor,
        border: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(8.0.r), // Optional for rounded corners
          borderSide: BorderSide.none,
        ),
        contentPadding:
            EdgeInsets.symmetric(vertical: 15.0.w), // Adjust padding for height
      ),
      style: TextStyle(
        color: ColorResources.colorWhite, // Text color white
        fontSize: 16.0.sp, // Adjust text size if needed
      ),
    );
  }
}
