import 'package:finq/model/profile/profile_modal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import '../../../core/colors/color_resources.dart';

import '../../../http/service/http_urls.dart';

void showIdCardPopup(BuildContext context, {required ProfileModal userData}) {
  showDialog(
    context: context,
    builder: (_) => Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      child: Container(
        width: 400.w,
        padding: EdgeInsets.all(8.sp),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.bottomLeft,
            end: Alignment.topRight,
            colors: [ColorResources.color670C38, ColorResources.color670C38],
          ),
          borderRadius: BorderRadius.all(Radius.circular(16.r)),
        ),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Company Logo and Name
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                      width: 100.w,
                      height: 50.h,
                      decoration: const BoxDecoration(
                        // color: Colors.white,

                        image: DecorationImage(
                          fit: BoxFit.cover,
                          image: AssetImage('assets/LOGO FINQUE.png'),
                        ),
                      )),
                ],
              ),
              const Text(
                "",
                style: TextStyle(fontSize: 12, color: Colors.purple),
              ),
              const SizedBox(height: 16),

              // Profile Image
              CircleAvatar(
                radius: 50.r,
                backgroundColor: Colors.purple,
                child: CircleAvatar(
                  radius: 46.r,
                  backgroundImage:
                      NetworkImage('${HttpUrls.baseUrl}/${userData.image}'),
                ),
              ),

              const SizedBox(height: 16),

              // Name and Role
              Text(
                '${userData.firstname} ${userData.lastname}',
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20.sp,
                    color: Colors.pink),
              ),
              // Text(
              //   "DESIGNER",
              //   style: TextStyle(fontSize: 14),
              // ),
              SizedBox(height: 16.h),

              // Info Table
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InfoRow(label: "ID NO", value: userData.qid),
                  // InfoRow(label: "DOB", value:"${userData.}"),
                  // InfoRow(label: "Blood", value: "A+"),
                  InfoRow(label: "Phone", value: userData.qphone1),
                  InfoRow(label: "E-mail", value: userData.email),
                  InfoRow(
                      label: "Expiry",
                      value: formatDate(userData.expiredAt.toString())),
                ],
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

String formatDate(String date) {
  String originalDate = date;

  DateTime parsedDate = DateTime.parse(originalDate);

  String formattedDate = DateFormat('dd-MM-yyyy').format(parsedDate);

  print(formattedDate);
  return formattedDate;
}

class InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const InfoRow({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
              width: 60.w,
              child: Text("$label :",
                  style: const TextStyle(fontWeight: FontWeight.bold))),
          Expanded(flex: 3, child: Text(value)),
        ],
      ),
    );
  }
}
