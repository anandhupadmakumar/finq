import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart' as dio;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http_parser/http_parser.dart';
import 'package:path/path.dart' as path;
import '../../http/service/http_request.dart';
import '../../http/service/http_urls.dart';

class SignUpController extends GetxController {
  final TextEditingController addressIndiaController = TextEditingController();
  final TextEditingController indianContactController = TextEditingController();
  final TextEditingController dobController = TextEditingController();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController qatarIdController = TextEditingController();
  final TextEditingController organizationController = TextEditingController();
  final TextEditingController workingFecilityController =
      TextEditingController();
  final TextEditingController mobileNumberController = TextEditingController();
  final TextEditingController qchpNumberController = TextEditingController();
  final TextEditingController qchpExpiryDateController =
      TextEditingController();
  final TextEditingController joiningDateController = TextEditingController();
  final TextEditingController nursingExperienceController =
      TextEditingController();
  final TextEditingController designationController = TextEditingController();

  final HttpService httpService = HttpService();
  RxString selectedQualification = ''.obs;
  RxString selectedGender = ''.obs;
  RxString selectedBloodGroup = ''.obs;
  File? passportPhoto;
  File? qatarIdScan;
  File? nursingIdScan;

  // Focus nodes for tracking focus state
  final FocusNode firstNameFocusNode = FocusNode();
  final FocusNode lastNameFocusNode = FocusNode();
  final FocusNode emailFocusNode = FocusNode();
  final FocusNode dobFocusNode = FocusNode();
  final FocusNode qatarIdFocusNode = FocusNode();
  final FocusNode mobileNumberFocusNode = FocusNode();
  final FocusNode organizationFocusNode = FocusNode();
  final FocusNode workingFecilityFocusNode = FocusNode();

  // Reactive variables to track error messages
  var firstNameError = ''.obs;
  var lastNameError = ''.obs;
  var emailError = ''.obs;
  var dobError = ''.obs;
  var qatarIdError = ''.obs;
  var mobileNumberError = ''.obs;
  var organizationError = ''.obs;
  var workingFecilityError = ''.obs;

  @override
  void onInit() {
    super.onInit();
    clearValues();
    addFocusListeners();
  }

  void clearValues() {
    firstNameController.clear();
    lastNameController.clear();
    dobController.clear();
    selectedGender.value = '';
    emailController.clear();
    selectedBloodGroup.value = '';
    qatarIdController.clear();
    addressIndiaController.clear();
    organizationController.clear();
    workingFecilityController.clear();
    mobileNumberController.clear();
    qchpNumberController.clear();
    qchpExpiryDateController.clear();
    indianContactController.clear();
    selectedQualification.value = '';
    designationController.clear();
    joiningDateController.clear();
    nursingExperienceController.clear();
    passportPhoto = null;
    qatarIdScan = null;
    nursingIdScan = null;
  }

  void addFocusListeners() {
    firstNameFocusNode.addListener(() {
      if (!firstNameFocusNode.hasFocus) {
        validateFirstName();
      }
    });
    lastNameFocusNode.addListener(() {
      if (!lastNameFocusNode.hasFocus) {
        validateLastName();
      }
    });
    emailFocusNode.addListener(() {
      if (!emailFocusNode.hasFocus) {
        validateEmail();
      }
    });
    dobFocusNode.addListener(() {
      if (!dobFocusNode.hasFocus) {
        validateDob();
      }
    });
    qatarIdFocusNode.addListener(() {
      if (!qatarIdFocusNode.hasFocus) {
        validateQatarId();
      }
    });
    mobileNumberFocusNode.addListener(() {
      if (!mobileNumberFocusNode.hasFocus) {
        validateMobileNumber();
      }
    });
    organizationFocusNode.addListener(() {
      if (!organizationFocusNode.hasFocus) {
        validateOrganization();
      }
    });
    workingFecilityFocusNode.addListener(() {
      if (!workingFecilityFocusNode.hasFocus) {
        validateWorkingFecility();
      }
    });
  }

  void validateFirstName() {
    if (firstNameController.text.isEmpty) {
      firstNameError.value = 'Please enter your first name';
    } else {
      firstNameError.value = '';
    }
  }

  void validateLastName() {
    if (lastNameController.text.isEmpty) {
      lastNameError.value = 'Please enter your last name';
    } else {
      lastNameError.value = '';
    }
  }

  void validateEmail() {
    if (emailController.text.isEmpty) {
      emailError.value = 'Please enter your email';
    } else {
      emailError.value = '';
    }
  }

  void validateDob() {
    if (dobController.text.isEmpty) {
      dobError.value = 'Please enter your date of birth';
    } else {
      dobError.value = '';
    }
  }

  void validateQatarId() {
    if (qatarIdController.text.isEmpty) {
      qatarIdError.value = 'Please enter your Qatar ID';
    } else {
      qatarIdError.value = '';
    }
  }

  void validateMobileNumber() {
    if (mobileNumberController.text.isEmpty) {
      mobileNumberError.value = 'Please enter your mobile number';
    } else {
      mobileNumberError.value = '';
    }
  }

  void validateOrganization() {
    if (organizationController.text.isEmpty) {
      organizationError.value = 'Please enter your organization';
    } else {
      organizationError.value = '';
    }
  }

  void validateWorkingFecility() {
    if (workingFecilityController.text.isEmpty) {
      workingFecilityError.value = 'Please enter your working facility';
    } else {
      workingFecilityError.value = '';
    }
  }

  signup(BuildContext context) async {
    try {
      dio.MultipartFile? imageFile;
      dio.MultipartFile? qidFile;
      dio.MultipartFile? idCardFile;

      if (passportPhoto != null) {
        imageFile = await dio.MultipartFile.fromFile(
          passportPhoto!.path,
          filename: path.basename(passportPhoto!.path),
          contentType:
              MediaType('image', 'jpeg'), // Adjust the content type as needed
        );
      }

      if (qatarIdScan != null) {
        qidFile = await dio.MultipartFile.fromFile(
          qatarIdScan!.path,
          filename: path.basename(qatarIdScan!.path),
          contentType:
              MediaType('image', 'jpeg'), // Adjust the content type as needed
        );
      }

      if (nursingIdScan != null) {
        idCardFile = await dio.MultipartFile.fromFile(
          nursingIdScan!.path,
          filename: path.basename(nursingIdScan!.path),
          contentType:
              MediaType('image', 'jpeg'), // Adjust the content type as needed
        );
      }

      final requestData = {
        'image': imageFile,
        'qidfile': qidFile,
        'idcardimage': idCardFile,
        'firstname': firstNameController.text,
        'lastname': lastNameController.text,
        'dob': dobController.text,
        'gender': selectedGender.value,
        'email': emailController.text,
        'blood_grp': selectedBloodGroup.value,
        'qid': qatarIdController.text,
        'addressind': addressIndiaController.text,
        'organisation': organizationController.text,
        'workfacility': workingFecilityController.text,
        'qphone1': mobileNumberController.text,
        'qphone2': '',
        'qchpnum': qchpNumberController.text,
        'qchpexpry': qchpExpiryDateController.text,
        'indiacontact': indianContactController.text,
        'eduquali': selectedQualification.value,
        'designation': designationController.text,
        'dojoin': joiningDateController.text,
        'totalexp': nursingExperienceController.text,
      };

      print('Request Data: $requestData');

      final response =
          await httpService.postRequest(HttpUrls.registration, requestData);

      print('Response Data: ${response.data}');

      if (response.statusCode == 200) {
        clearValues();
        Get.back();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Registration Successful'),
          ),
        );
      }
    } catch (e) {
      if (e is dio.DioException) {
        print('DioException: ${e.response?.data}');
        print('DioException: ${e.message}');
        print('DioException: ${e.requestOptions.data}');
        print('DioException: ${e.response?.statusCode}');
        String errorMessage = 'An error occurred';
        if (e.response != null && e.response?.data != null) {
          try {
            final Map<String, dynamic> responseData =
                jsonDecode(e.response?.data.toString() ?? '');
            errorMessage = responseData['error'] ?? 'An error occurred';
          } catch (jsonError) {
            errorMessage = e.response?.data['error'] ?? '';
          }
        } else {
          errorMessage = jsonDecode(e.message ?? '')['error'];
        }
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $errorMessage'),
          ),
        );
      } else {
        print('Error: $e');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
          ),
        );
      }
    }
  }
}
