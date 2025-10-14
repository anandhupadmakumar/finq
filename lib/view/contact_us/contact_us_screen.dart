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
  final ContactUsController controller = Get.put(ContactUsController());

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
  }

  /// Contact Info Card
  Widget _buildContactInfo({
    required IconData icon,
    required String title,
    required String value,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(14.r),
        width: double.infinity,
        decoration: BoxDecoration(
          color: ColorResources.colorWhite,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: ColorResources.color670C38.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: ColorResources.color670C38,
              radius: 24.r,
              child: Icon(icon, color: Colors.white, size: 22.sp),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(fontSize: 12.sp, color: Colors.grey[600]),
                  ),
                  Text(
                    value,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: 16.sp, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  /// Generic TextField with validation
  Widget _buildTextField({
    required String label,
    required TextEditingController textController,
    required TextInputType keyboardType,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: TextFormField(
        controller: textController,
        keyboardType: keyboardType,
        maxLines: maxLines,
        validator: validator,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(fontSize: 14.sp, color: Colors.grey[700]),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.r),
            borderSide:
                const BorderSide(color: ColorResources.color670C38, width: 1.5),
          ),
          errorStyle: TextStyle(fontSize: 12.sp, color: Colors.red),
          contentPadding:
              EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
        ),
      ),
    );
  }

  /// Validators
  String? _validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Please enter your full name";
    } else if (value.trim().length < 3) {
      return "Name must be at least 3 characters long";
    } else if (!RegExp(r"^[a-zA-Z\s]+$").hasMatch(value.trim())) {
      return "Name can only contain letters and spaces";
    }
    return null;
  }

  String? _validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Please enter your email";
    }
    final emailRegex = RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$");
    if (!emailRegex.hasMatch(value.trim())) {
      return "Please enter a valid email address";
    }
    return null;
  }

  String? _validatePhone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Please enter your phone number";
    }
    if (!RegExp(r"^[0-9]+$").hasMatch(value.trim())) {
      return "Phone number must contain only digits";
    }
    if (value.trim().length < 10) {
      return "Phone number must be at least 10 digits";
    }
    return null;
  }

  String? _validateSubject(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Please enter a subject";
    } else if (value.trim().length < 3) {
      return "Subject must be at least 3 characters";
    }
    return null;
  }

  String? _validateMessage(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Please enter a message";
    } else if (value.trim().length < 10) {
      return "Message must be at least 10 characters";
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorResources.colorWhite,
      appBar:
          CustomAppbar.customAppBar(title: 'Contact Us', isBackButton: false),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.r),
        child: GetBuilder<ContactUsController>(
          builder: (data) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.center,
                  child: Text(
                    "Send us a message",
                    style:
                        TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
                  ),
                ),
                SizedBox(height: 12.h),

                /// Contact Form
                Form(
                  key: _formKey,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  child: Column(
                    children: [
                      _buildTextField(
                        label: "Full Name",
                        textController: controller.nameController,
                        keyboardType: TextInputType.name,
                        validator: _validateName,
                      ),
                      _buildTextField(
                        label: "Email",
                        textController: controller.emailController,
                        keyboardType: TextInputType.emailAddress,
                        validator: _validateEmail,
                      ),
                      _buildTextField(
                        label: "Phone",
                        textController: controller.phoneController,
                        keyboardType: TextInputType.phone,
                        validator: _validatePhone,
                      ),
                      _buildTextField(
                        label: "Subject",
                        textController: controller.subjectController,
                        keyboardType: TextInputType.text,
                        validator: _validateSubject,
                      ),
                      _buildTextField(
                        label: "Message",
                        textController: controller.messageController,
                        keyboardType: TextInputType.multiline,
                        maxLines: 4,
                        validator: _validateMessage,
                      ),
                      SizedBox(height: 20.h),

                      /// Submit Button
                      SizedBox(
                        width: double.infinity,
                        height: 50.h,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: ColorResources.color670C38,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                          ),
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              controller.contactApi(context, _formKey);
                            }
                          },
                          child: Text(
                            "Submit",
                            style: TextStyle(
                              fontSize: 16.sp,
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
