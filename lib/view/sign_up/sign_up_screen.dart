import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:finq/controller/sign_up/sign_up_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../core/colors/color_resources.dart';
import '../login/login_screen.dart';
import '../login/widgets/custom_login_button.dart';
import '../login/widgets/custom_textfield.dart';
import '../our_team/our_team_screen.dart';
import '../widgets/custom_appbar.dart';
import 'widgets/custom_signUp_dropdown.dart';

class SignUpScreen extends StatelessWidget {
  SignUpScreen({super.key});
  final SignUpController signUpController = Get.put(SignUpController());
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorResources.colorWhite,
      appBar: CustomAppbar.customAppBar(title: 'Sign Up'),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                height: 20.h,
              ),
              Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      FormField<File>(
                        builder: (FormFieldState<File> state) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Center(
                                child: GestureDetector(
                                  onTap: () async {
                                    FilePickerResult? result =
                                        await FilePicker.platform.pickFiles(
                                      type: FileType.image,
                                    );
                                    if (result != null) {
                                      File file =
                                          File(result.files.single.path!);
                                      state.didChange(file);
                                      signUpController.passportPhoto = file;
                                    }
                                  },
                                  child: CircleAvatar(
                                    radius: 50,
                                    backgroundImage: state.value != null
                                        ? FileImage(state.value!)
                                        : null,
                                    child: state.value == null
                                        ? Icon(Icons.photo,
                                            size: 50, color: Colors.white)
                                        : null,
                                  ),
                                ),
                              ),
                              if (state.hasError)
                                Padding(
                                  padding: const EdgeInsets.only(top: 8.0),
                                  child: Text(
                                    state.errorText!,
                                    style: TextStyle(
                                      color: Colors.red,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                            ],
                          );
                        },
                        validator: (value) {
                          if (value == null) {
                            return 'Please upload a passport size photo';
                          }
                          return null;
                        },
                      ),
                      SizedBox(
                        height: 15.h,
                      ),
                      Obx(
                        () => customTextField(
                          focusNode: signUpController.firstNameFocusNode,
                          prefixIcon: Icons.person,
                          hintText: 'First Name *',
                          controller: signUpController.firstNameController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your first name';
                            }
                            return null;
                          },
                          onChanged: (value) {
                            _formKey.currentState!.validate();
                          },
                          showError: signUpController.firstNameError.isNotEmpty,
                        ),
                      ),
                      SizedBox(
                        height: 15.h,
                      ),
                      Obx(
                        () => customTextField(
                          focusNode: signUpController.lastNameFocusNode,
                          prefixIcon: Icons.person,
                          hintText: 'Last Name *',
                          controller: signUpController.lastNameController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your last name';
                            }
                            return null;
                          },
                          onChanged: (value) {
                            _formKey.currentState!.validate();
                          },
                          showError: signUpController.lastNameError.isNotEmpty,
                        ),
                      ),
                      SizedBox(
                        height: 15.h,
                      ),
                      Obx(
                        () => customTextField(
                          focusNode: signUpController.emailFocusNode,
                          prefixIcon: Icons.mail,
                          hintText: 'Email Address *',
                          controller: signUpController.emailController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your email address';
                            }
                            if (!RegExp(r'^[^@]+@[^@]+\.[^@]+')
                                .hasMatch(value)) {
                              return 'Please enter a valid email address';
                            }
                            return null;
                          },
                          onChanged: (value) {
                            _formKey.currentState!.validate();
                          },
                          showError: signUpController.emailError.isNotEmpty,
                        ),
                      ),
                      SizedBox(
                        height: 15.h,
                      ),
                      CustomSignUpDropDownField(
                        sufixIcon: Icons.person,
                        hintText: 'Select Your Gender *',
                        selectedValue: signUpController.selectedGender,
                        signUpController: signUpController,
                        items: ['Male', 'Female', 'Other'],
                      ),
                      SizedBox(
                        height: 15.h,
                      ),
                      GestureDetector(
                        onTap: () async {
                          DateTime? pickedDate = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime(1900),
                            lastDate: DateTime.now(),
                          );
                          if (pickedDate != null) {
                            signUpController.dobController.text =
                                DateFormat('yyyy-MM-dd').format(pickedDate);
                          }
                        },
                        child: AbsorbPointer(
                          child: customTextField(
                            focusNode: signUpController.dobFocusNode,
                            prefixIcon: Icons.calendar_today,
                            hintText: 'Date of Birth ',
                            controller: signUpController.dobController,
                            validator: null,
                            onChanged: null,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 15.h,
                      ),
                      CustomSignUpDropDownField(
                        sufixIcon: Icons.bloodtype,
                        hintText: 'Blood Group ',
                        selectedValue: signUpController.selectedBloodGroup,
                        signUpController: signUpController,
                        items: ['A +', 'A -', 'O +', 'O -', 'AB +', 'AB -'],
                      ),
                      SizedBox(
                        height: 15.h,
                      ),
                      CustomSignUpDropDownField(
                        sufixIcon: Icons.school,
                        hintText: 'Education Qualification *',
                        selectedValue: signUpController.selectedQualification,
                        signUpController: signUpController,
                        items: ['Diploma', 'MSN', 'BSN'],
                      ),
                      SizedBox(
                        height: 15.h,
                      ),
                      customTextField(
                        prefixIcon: Icons.business,
                        hintText: 'Organization *',
                        controller: signUpController.organizationController,
                        validator: null,
                        onChanged: null,
                      ),
                      SizedBox(
                        height: 15.h,
                      ),
                      customTextField(
                        prefixIcon: Icons.work,
                        hintText: 'Working Facility ',
                        controller: signUpController.workingFecilityController,
                        validator: null,
                        onChanged: null,
                      ),
                      SizedBox(
                        height: 15.h,
                      ),
                      customTextField(
                        prefixIcon: Icons.school,
                        hintText: 'Designation *',
                        controller: signUpController.designationController,
                        validator: null,
                        onChanged: null,
                      ),
                      SizedBox(
                        height: 15.h,
                      ),
                      GestureDetector(
                        onTap: () async {
                          DateTime? pickedDate = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime(1900),
                            lastDate: DateTime.now(),
                          );
                          if (pickedDate != null) {
                            signUpController.joiningDateController.text =
                                DateFormat('yyyy-MM-dd').format(pickedDate);
                          }
                        },
                        child: AbsorbPointer(
                          child: customTextField(
                            prefixIcon: Icons.calendar_today,
                            hintText: 'Date of Joining ',
                            controller: signUpController.joiningDateController,
                            validator: null,
                            onChanged: null,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 15.h,
                      ),
                      customTextField(
                        prefixIcon: Icons.work,
                        hintText: 'Total Experience in Nursing ',
                        controller:
                            signUpController.nursingExperienceController,
                        validator: null,
                        onChanged: null,
                      ),
                      SizedBox(
                        height: 15.h,
                      ),
                      customTextField(
                        prefixIcon: Icons.call,
                        keyboardType: TextInputType.phone,
                        hintText: 'Mobile Number (without +974) ',
                        controller: signUpController.mobileNumberController,
                        validator: null,
                        onChanged: null,
                      ),
                      SizedBox(
                        height: 15.h,
                      ),
                      customTextField(
                        focusNode: signUpController.qatarIdFocusNode,
                        keyboardType: TextInputType.phone,
                        prefixIcon: Icons.numbers,
                        hintText: 'Qatar ID Number ',
                        controller: signUpController.qatarIdController,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your Qatar ID';
                          }
                          return null;
                        },
                        onChanged: (value) {
                          _formKey.currentState!.validate();
                        },
                        showError: signUpController.qatarIdError.isNotEmpty,
                      ),
                      SizedBox(
                        height: 15.h,
                      ),
                      customTextField(
                        keyboardType: TextInputType.phone,
                        prefixIcon: Icons.account_circle_rounded,
                        hintText: 'QCHP Number ',
                        controller: signUpController.qchpNumberController,
                        validator: null,
                        onChanged: null,
                      ),
                      SizedBox(
                        height: 15.h,
                      ),
                      GestureDetector(
                        onTap: () async {
                          DateTime? pickedDate = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime(1900),
                            lastDate: DateTime.now(),
                          );
                          if (pickedDate != null) {
                            signUpController.qchpExpiryDateController.text =
                                DateFormat('yyyy-MM-dd').format(pickedDate);
                          }
                        },
                        child: AbsorbPointer(
                          child: customTextField(
                            prefixIcon: Icons.calendar_today,
                            hintText: 'QCHP Expiry Date ',
                            controller:
                                signUpController.qchpExpiryDateController,
                            validator: null,
                            onChanged: null,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 15.h,
                      ),
                      customTextField(
                        prefixIcon: Icons.location_city,
                        hintText: 'India Address ',
                        controller: signUpController.addressIndiaController,
                        validator: null,
                        onChanged: null,
                      ),
                      SizedBox(
                        height: 15.h,
                      ),
                      customTextField(
                        keyboardType: TextInputType.phone,
                        prefixIcon: Icons.call,
                        hintText: 'India Contact Number (without +91) ',
                        controller: signUpController.indianContactController,
                        validator: null,
                        onChanged: null,
                      ),
                    ],
                  )),
              SizedBox(
                height: 15.h,
              ),
              CustomLoginButton(
                  buttonText: 'Sign Up',
                  onTap: () {
                    if (_formKey.currentState != null) {
                      if (_formKey.currentState!.validate()) {
                        signUpController.signup(context);
                      }
                    }
                  }),
              SizedBox(
                height: 20.h,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
