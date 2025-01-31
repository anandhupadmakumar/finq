import 'package:finq/controller/login/login_controller.dart';
import 'package:finq/core/colors/color_resources.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../sign_up/sign_up_screen.dart';
import 'widgets/custom_login_button.dart';
import 'widgets/custom_textfield.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  final LoginController loginController = Get.put(LoginController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorResources.colorWhite,
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: 100.h,
              ),
              Container(
                height: 200.h,
                width: 200.w,
                decoration: const BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage('assets/LOGO FINQUE.png'))),
              ),
              Form(
                key: loginController.formKey,
                child: Column(
                  children: [
                    customTextField(
                      validator: loginController.validateQatarId,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                      ],
                      onChanged: (value) {
                        loginController.formKey.currentState?.validate();
                        loginController.qatarIdError.value = '';
                      },
                      keyboardType: TextInputType.number,
                      controller: loginController.qatarIdController,
                      prefixIcon: Icons.person_2_outlined,
                      hintText: 'Qatar ID',
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    Obx(
                      () => customTextField(
                        obsecure: loginController.obsecureText.value,
                        validator: loginController.validatePassword,
                        controller: loginController.passwordController,
                        hintText: 'Password',
                        onChanged: (value) {
                          loginController.formKey.currentState?.validate();
                          loginController.passwordError.value = '';
                        },
                        sufixIconButton: IconButton(
                            onPressed: () {
                              if (loginController.obsecureText.value) {
                                loginController.obsecureText.value = false;
                              } else {
                                loginController.obsecureText.value = true;
                              }
                            },
                            icon: Icon(
                              loginController.obsecureText.value
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility_outlined,
                              color: ColorResources.colorWhite,
                              size: 18.sp,
                            )),
                        prefixIcon: Icons.lock_outline,
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {
                          // forgot password function
                        },
                        child: Text(
                          'Forgot Password?',
                          style: TextStyle(
                              color: ColorResources.colorBlue, fontSize: 12.sp),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 15.h,
                    ),
                  ],
                ),
              ),
              CustomLoginButton(
                buttonText: 'Login',
                onTap: () {
                  if (loginController.formKey.currentState?.validate() ==
                      true) {
                    loginController.login(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Processing Data')),
                    );
                  }
                },
              ),
              SizedBox(
                height: 15.h,
              ),
              InkWell(
                onTap: () {
                  Get.to(() => SignUpScreen());
                },
                child: RichText(
                  text: TextSpan(children: [
                    TextSpan(
                        text: "don't have an account?",
                        style: TextStyle(
                            fontSize: 12.sp,
                            color: ColorResources.color670C38,
                            fontWeight: FontWeight.normal)),
                    TextSpan(
                        text: ' Sign Up',
                        style: TextStyle(
                            fontSize: 12.sp,
                            color: ColorResources.colorBlue,
                            fontWeight: FontWeight.bold))
                  ]),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
