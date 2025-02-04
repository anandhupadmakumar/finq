import 'package:finq/controller/contact_us/contact_us_controller.dart';
import 'package:finq/core/colors/color_resources.dart';
import 'package:finq/view/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactUsScreen extends StatefulWidget {
  const ContactUsScreen({super.key});

  @override
  State<ContactUsScreen> createState() => _ContactUsScreenState();
}

class _ContactUsScreenState extends State<ContactUsScreen> {
  final ContactUsController contactUsController =
      Get.put(ContactUsController());
  @override
  void initState() {
    contactUsController.contactApi(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorResources.colorWhite,
      appBar: CustomAppbar.customAppBar(title: 'Contact', isBackButton: false),
      body: SingleChildScrollView(
          child: GetBuilder<ContactUsController>(builder: (contactData) {
        return contactData.contactData != null
            ? Center(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 20.h,
                    ),
                    Text(
                      'We Are Here!',
                      style: TextStyle(
                          color: ColorResources.color670C38,
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w500),
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    Container(
                      height: 250.h,
                      width: 250.w,
                      decoration: BoxDecoration(
                          color: ColorResources.colorWhite,
                          borderRadius: BorderRadius.circular(10.r),
                          boxShadow: [
                            BoxShadow(
                              color:
                                  ColorResources.color670C38.withOpacity(0.3),
                              spreadRadius: 3,
                              blurRadius: 3,
                              offset: const Offset(0, 0),
                            ),
                          ]),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            backgroundColor: ColorResources.color670C38,
                            radius: 30.r,
                            child: Center(
                              child: Icon(
                                Icons.home,
                                size: 30.sp,
                                color: ColorResources.colorWhite,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 20.h,
                          ),
                          SizedBox(
                              width: 200.w,
                              child: Center(
                                child: Text(
                                    contactData.contactData!.contact.address,
                                    style: TextStyle(
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w400)),
                              )),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    InkWell(
                      onTap: () {
                        launchUrl(Uri.parse(
                            "mailto:${contactData.contactData!.contact.email}?subject='Enquiry'&body=body"));
                      },
                      child: Container(
                        height: 250.h,
                        width: 250.w,
                        decoration: BoxDecoration(
                            color: ColorResources.colorWhite,
                            borderRadius: BorderRadius.circular(10.r),
                            boxShadow: [
                              BoxShadow(
                                color:
                                    ColorResources.color670C38.withOpacity(0.3),
                                spreadRadius: 3,
                                blurRadius: 3,
                                offset: const Offset(0, 0),
                              ),
                            ]),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CircleAvatar(
                                backgroundColor: ColorResources.color670C38,
                                radius: 30.r,
                                child: Center(
                                  child: Icon(
                                    Icons.email,
                                    size: 30.sp,
                                    color: ColorResources.colorWhite,
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: 20.h,
                              ),
                              SizedBox(
                                  width: 200.w,
                                  child: Center(
                                    child: Text(
                                        contactData.contactData!.contact.email,
                                        style: TextStyle(
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w400)),
                                  )),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    InkWell(
                      onTap: () {
                        launchUrl(Uri.parse(
                            'tel://${contactData.contactData!.contact.mobile}'));
                      },
                      child: Container(
                        height: 250.h,
                        width: 250.w,
                        decoration: BoxDecoration(
                            color: ColorResources.colorWhite,
                            borderRadius: BorderRadius.circular(10.r),
                            boxShadow: [
                              BoxShadow(
                                color:
                                    ColorResources.color670C38.withOpacity(0.3),
                                spreadRadius: 3,
                                blurRadius: 3,
                                offset: const Offset(0, 0),
                              ),
                            ]),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CircleAvatar(
                                backgroundColor: ColorResources.color670C38,
                                radius: 30.r,
                                child: Center(
                                  child: Icon(
                                    Icons.phone,
                                    size: 30.sp,
                                    color: ColorResources.colorWhite,
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: 20.h,
                              ),
                              SizedBox(
                                  width: 200.w,
                                  child: Center(
                                      child: Text(
                                          contactData
                                              .contactData!.contact.mobile,
                                          style: TextStyle(
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w400)))),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 20.h,
                    )
                  ],
                ),
              )
            : Container();
      })),
    );
  }
}
