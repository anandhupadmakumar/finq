import 'package:finq/core/colors/color_resources.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

void showLoader() {
  showDialog(
      barrierColor: ColorResources.colorBlack.withOpacity(0.2),
      barrierDismissible: false,
      context: Get.context!,
      builder: (context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: LoadingAnimationWidget.flickr(
            leftDotColor: ColorResources.color670C38,
            rightDotColor: ColorResources.color717789,
            size: 40,
          ),
        );
      });
}

void cancelLoader() {
  Get.back();
}
