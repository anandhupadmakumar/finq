import 'package:finq/core/colors/color_resources.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorResources.colorWhite,
      appBar: AppBar(
        backgroundColor: ColorResources.colorWhite,
        title: Text('About Us'),
      ),
      body: Container(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Text('''
          
          FINQ was established as a platform for Indian nursing professionals employed across diverse sectors in Qatar to unite and address shared concerns collaboratively. We comprise registered Indian nurses in Qatar, irrespective of their organizational affiliations, educational backgrounds, specializations, positions, or work environments.
          
          Functioning as the best recognized voice of Indian nurses in Qatar, t FINQ is not engaged in any recruitment activities within Qatar and India.
          
          
          
          
          '''),
                Row(
                  children: [
                    Expanded(
                      flex: 5,
                      child: Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                            image: DecorationImage(
                                image: AssetImage('assets/images/vision.gif'))),
                      ),
                    ),
                    Expanded(
                      flex: 5,
                      child: Column(
                        children: [
                          Text('Our Vision'),
                          Text(
                              "To be the voice of Indian nursing professionals in Qatar through education, advocacy, leadership and practice"),
                        ],
                      ),
                    ),
                  ],
                )
              ],
            ),
          )),
    );
  }
}
