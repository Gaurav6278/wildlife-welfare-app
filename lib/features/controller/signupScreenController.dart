import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../core/common_ui/date_picker_helper.dart';
import '../../core/fixtures/routes.dart';
import '../../core/utils/string_constants.dart';
import '../model/request/registration_form_data_model.dart';
import '../provider/signup_auth_provider.dart';

class SignupScreenController extends GetxController {
  final SignUpProvider signUpProvider;

  SignupScreenController({required this.signUpProvider});

  RxBool showLoader = false.obs;

  RxBool nameError = false.obs;
  RxBool phoneNumberError = false.obs;
  RxBool emailError = false.obs;
  RxBool dateOfBirthError = false.obs;
  RxBool cityError = false.obs;
  RxBool addressError = false.obs;
  RxBool stateError = false.obs;
  RxBool qualificationError = false.obs;
  RxBool genderError = false.obs;
  RxBool profileError = false.obs;
  RxBool aadharFrontError = false.obs;
  RxBool aadharBackError = false.obs;
  RxBool showPasswordError = false.obs;
  RxBool showConfirmPasswordError = false.obs;

  RxBool passwordObsecuredBool = false.obs;
  RxBool confirmPasswordObsecuredBool = false.obs;

  TextEditingController nameController = TextEditingController();
  TextEditingController numberTextController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  TextEditingController qualificationController = TextEditingController();
  TextEditingController genderController = TextEditingController();

  Rx<File> profileController = File("").obs;
  Rx<File> aadharFrontController = File("").obs;
  Rx<File> aadharBackController = File("").obs;

  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  FocusNode numberNode = FocusNode();
  var dateOfBirth = "".obs;

  void createAccount() async {
    if (nameController.text.isEmpty &&
        numberTextController.text.isEmpty &&
        emailController.text.isEmpty &&
        dateOfBirth.isEmpty &&
        addressController.text.isEmpty &&
        cityController.text.isEmpty &&
        stateController.text.isEmpty &&
        qualificationController.text.isEmpty &&
        genderController.text.isEmpty &&
        profileController.value.path.isEmpty &&
        aadharFrontController.value.path.isEmpty &&
        aadharBackController.value.path.isEmpty &&
        passwordController.text.isEmpty &&
        confirmPasswordController.text.isEmpty) {
      nameError.value = true;
      phoneNumberError.value = true;
      emailError.value = true;
      dateOfBirthError.value = true;
      addressError.value = true;
      cityError.value = true;
      stateError.value = true;
      qualificationError.value = true;
      genderError.value = true;
      profileError.value = true;
      aadharFrontError.value = true;
      aadharBackError.value = true;
      showPasswordError.value = true;
      showConfirmPasswordError.value = true;
    } else {
      if (nameController.text.isEmpty) {
        nameError.value = true;
      } else if (numberTextController.text.isEmpty ||
          !GetUtils.isPhoneNumber(numberTextController.text)) {
        phoneNumberError.value = true;
      } else if (emailController.text.isEmpty ||
          !GetUtils.isEmail(emailController.text)) {
        emailError.value = true;
      } else if (addressController.text.isEmpty) {
        addressError.value = true;
      } else if (cityController.text.isEmpty) {
        cityError.value = true;
      } else if (stateController.text.isEmpty) {
        stateError.value = true;
      } else if (qualificationController.text.isEmpty) {
        qualificationError.value = true;
      } else if (genderController.text.isEmpty) {
        genderError.value = true;
      } else if (profileController.value.path.isEmpty ||
          !GetUtils.isImage(profileController.value.path)) {
        profileError.value = true;
      } else if (aadharFrontController.value.path.isEmpty ||
          !GetUtils.isImage(aadharFrontController.value.path)) {
        aadharFrontError.value = true;
      } else if (aadharBackController.value.path.isEmpty ||
          !GetUtils.isImage(aadharBackController.value.path)) {
        aadharBackError.value = true;
      } else if (passwordController.text.length < 8 ||
          validateStructure(passwordController.text) == false) {
        showPasswordError.value = true;
      } else if (confirmPasswordController.text.length < 8 ||
          validateStructure(passwordController.text) == false) {
        showConfirmPasswordError.value = true;
      } else {
        if (confirmPasswordController.text.toString() !=
            passwordController.text.toString()) {
          showConfirmPasswordError.value = true;
        } else {
          showLoader.value = true;
          await signUpProvider
              .signUp(
                  phone: numberTextController.text, email: emailController.text)
              .then((loginResponse) {
            showLoader.value = false;
            showLoader.refresh();
            if (loginResponse?.status == true) {
              showLoader.value = false;
              var signUpData = RegistrationFormDataModel();

              signUpData.name = nameController.text.trim();
              signUpData.phone = numberTextController.text.trim();
              signUpData.email = emailController.text.trim();
              signUpData.dob = dateOfBirth.trim();
              signUpData.address = addressController.text.trim();
              signUpData.city = cityController.text.trim();
              signUpData.state = stateController.text.trim();
              signUpData.qualification = qualificationController.text.trim();
              signUpData.gender = genderController.text.trim();
              signUpData.profile_photo = profileController.value;
              signUpData.aadhar_photo_front = aadharFrontController.value;
              signUpData.aadhar_photo_back = aadharBackController.value;
              signUpData.password = passwordController.text.trim();

              // signUpData.email_otp = loginResponse?.data?.otpEmail;
              // signUpData.phone_otp = loginResponse?.data?.otpPhone;
              print("regitred succefully");
              Get.toNamed(Routes.confirm_otp, arguments: {
                GetArgumentConstants.registrationFormData: signUpData
              });
            } else {
              showLoader.value = false;
            }
          }).catchError((onError) {
            showLoader.value = false;
          });
        }
      }
    }
  }

  bool validateStructure(String value) {
    String pattern =
        r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~%]).{8,}$';
    RegExp regExp = RegExp(pattern);
    return regExp.hasMatch(value.trim());
  }

  onSelectStartDate() async {
    FocusManager.instance.primaryFocus?.unfocus();

    var initialDate = DateTime.now();
    if (dateOfBirth.value != "") {
      initialDate =
          DateFormat(DateFormatConstants.dd_mm_yyyy).parse(dateOfBirth.value);
    }

    var selectedDate = await DateTimePickerHelper.selectDate(
        Get.context!, initialDate, DateTime.now(),
        firstDate: DateTime(1950));
    if (selectedDate != "") {
      dateOfBirthError.value = false;
      dateOfBirth.value = selectedDate.toString();
      dateOfBirth.refresh();
    }
  }
}
