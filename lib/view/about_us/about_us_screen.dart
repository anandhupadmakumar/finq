import 'package:finq/controller/about_us/about_us_controller.dart';
import 'package:finq/core/colors/color_resources.dart';
import 'package:finq/view/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class AboutUsScreen extends StatefulWidget {
  const AboutUsScreen({super.key});

  @override
  State<AboutUsScreen> createState() => _AboutUsScreenState();
}

class _AboutUsScreenState extends State<AboutUsScreen> {
  final AboutUsController aboutUsController = Get.put(AboutUsController());

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      aboutUsController.aboutApi(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorResources.colorWhite,
      appBar: CustomAppbar.customAppBar(title: 'About Us', isBackButton: false),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: GetBuilder<AboutUsController>(
          builder: (controller) {
            final about = controller.aboutUsData;

            if (about == null)
              return const Center(child: CircularProgressIndicator());

            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionCard(
                    icon: Icons.history_edu_outlined,
                    title: about.data.title,
                    content: about.data.history.trim(),
                  ),
                  SizedBox(height: 16.h),
                  _buildRowSection(
                    image: 'assets/images/vision.gif',
                    title: 'Our Vision',
                    content: about.data.vision.trim(),
                  ),
                  SizedBox(height: 16.h),
                  _buildRowSection(
                    image: 'assets/images/mission.gif',
                    title: 'Our Mission',
                    content: about.data.mission.trim(),
                  ),
                  SizedBox(height: 16.h),
                  _buildSectionCard(
                    icon: Icons.check_circle_outline,
                    title: 'Objectives',
                    contentWidget: Column(
                      children: about.data.objectives.map((objective) {
                        return Padding(
                          padding: EdgeInsets.only(bottom: 6.h),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(Icons.circle,
                                  size: 6.sp, color: Colors.black),
                              SizedBox(width: 8.w),
                              Expanded(
                                child: Text(
                                  objective,
                                  style: TextStyle(fontSize: 14.sp),
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  SizedBox(height: 16.h),
                  _buildSectionCard(
                    icon: Icons.contact_page_outlined,
                    title: 'Contact Info',
                    contentWidget: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildContactItem(
                            Icons.email_outlined, about.data.contactInfo.email),
                        _buildContactItem(Icons.language_outlined,
                            about.data.contactInfo.website),
                        _buildContactItem(Icons.location_on_outlined,
                            about.data.contactInfo.address),
                        _buildContactItem(Icons.date_range_outlined,
                            "Established: ${about.data.contactInfo.established}"),
                      ],
                    ),
                  ),
                  SizedBox(height: 30.h),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildSectionCard({
    required IconData icon,
    required String title,
    String? content,
    Widget? contentWidget,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 24.sp, color: ColorResources.color670C38),
                SizedBox(width: 10.w),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            contentWidget ??
                Text(
                  content ?? '',
                  style: TextStyle(fontSize: 14.sp, color: Colors.black87),
                  textAlign: TextAlign.justify,
                ),
          ],
        ),
      ),
    );
  }

  Widget _buildRowSection({
    required String image,
    required String title,
    required String content,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 70.w,
              height: 70.w,
              margin: EdgeInsets.only(right: 12.w),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.r),
                image: DecorationImage(
                    image: AssetImage(image), fit: BoxFit.cover),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w600,
                      color: ColorResources.color670C38,
                    ),
                  ),
                  SizedBox(height: 6.h),
                  Text(
                    content,
                    style: TextStyle(fontSize: 14.sp),
                    textAlign: TextAlign.justify,
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildContactItem(IconData icon, String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 6.h),
      child: Row(
        children: [
          Icon(icon, size: 18.sp, color: ColorResources.color670C38),
          SizedBox(width: 10.w),
          Expanded(
            child: Text(
              text,
              style: TextStyle(fontSize: 14.sp),
            ),
          ),
        ],
      ),
    );
  }
}
