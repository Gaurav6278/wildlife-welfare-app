import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../core/app/theme/app_color_palette.dart';
import '../../core/common_ui/app_text_view.dart';
import '../../core/common_ui/asset.dart';
import '../../core/common_ui/commonStrings.dart';
import '../../core/common_ui/common_button.dart';
import '../../core/common_ui/common_button_with_icon.dart';
import '../../core/common_ui/common_decoration.dart';
import '../../core/common_ui/common_email_text_form_field.dart';
import '../../core/common_ui/common_image_widget.dart';
import '../../core/common_ui/common_loader.dart';
import '../../core/common_ui/common_password_text_form_field.dart';
import '../../core/common_ui/common_text_form_field.dart';
import '../../core/utils/image_resources.dart';
import '../../core/utils/string_constants.dart';
import '../controller/loginScreenController.dart';
import '../controller/signupScreenController.dart';
import '../provider/login_auth_provider.dart';

class SignUpScreen extends GetView<SignupScreenController> {
  SignUpScreen({Key? key}) : super(key: key);

  final FocusNode passwordNode = FocusNode();
  LoginScreenController loginScreenController =
      Get.put(LoginScreenController(loginAuthProvider: LoginAuthProvider()));

  final FocusNode confirmPasswordNode = FocusNode();
  String? firstName;
  String? lastName;
  String? email;
  String? social_type;
  String? device_type;
  String? social_id;
  String? userToken;

  @override
  Widget build(BuildContext context) {
    List<Widget> widgets = [];
    var scaffoldWidget = Scaffold(
      body: Obx(() {
        return Stack(
          children: [
            AssetWidget(
              asset: Asset(
                  type: AssetType.png, path: ImageResource.main_background),
              height: 1.sh,
              width: 1.sw,
              boxFit: BoxFit.fill,
            ),
            Center(
                child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 17.w),
              child: ListView(
                children: [
                  AssetWidget(
                    asset: Asset(
                        type: AssetType.png,
                        path: ImageResource.app_logo_transparent),
                    height: 100.h,
                    width: 164.w,
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: Text(
                      StringConstants.createAccount,
                      style: Theme.of(context).textTheme.displayLarge!.copyWith(
                          color: lightColorPalette.additionalSwatch1.shade800,
                          fontSize: 25.sp,
                          fontWeight: FontWeight.w700,
                          fontFamily: CommonStrings.abFont),
                    ),
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  AppTextWidget(
                      textAlign: TextAlign.start,
                      text: StringConstants.strName,
                      style: Theme.of(context).textTheme.displayLarge!.copyWith(
                          color: Colors.black,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          fontFamily: CommonStrings.abFont)),

                  CommonTextFieldWidget(
                    fillColor: lightColorPalette.loginEditBackgroundColor,
                    prefixIcon: Icon(
                      Icons.person,
                      color: lightColorPalette.primarySwatch.shade800,
                    ),
                    onChange: (name) {
                      controller.nameError.value = false;
                    },
                    keyboardType: TextInputType.name,
                    textInputAction: TextInputAction.next,
                    controller: controller.nameController,
                    textCapitalization: TextCapitalization.words,
                    readOnly: false,
                    showPasswordError: controller.nameError.value,
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Opacity(
                      opacity: controller.nameError.value == true ? 1 : 0,
                      child: AppTextWidget(
                          text: StringConstants.strPleaseEnterName,
                          style: Theme.of(context)
                              .textTheme
                              .bodyLarge!
                              .copyWith(
                                  color: lightColorPalette
                                      .secondarySwatch.shade800,
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: CommonStrings.sfProFont)),
                    ),
                  ),
                  SizedBox(
                    height: 3.h,
                  ),
                  AppTextWidget(
                      textAlign: TextAlign.start,
                      text: StringConstants.strPhoneNumber,
                      style: Theme.of(context).textTheme.displayLarge!.copyWith(
                          color: Colors.black,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          fontFamily: CommonStrings.abFont)),

                  CommonTextFieldWidget(
                    fillColor: lightColorPalette.loginEditBackgroundColor,
                    node: controller.numberNode,
                    prefixIcon: Icon(
                      Icons.call,
                      color: lightColorPalette.primarySwatch.shade800,
                    ),
                    onChange: (number) {
                      if (GetUtils.isPhoneNumber(number)) {
                        controller.phoneNumberError.value = false;
                      }
                    },
                    keyboardType: TextInputType.number,
                    textInputAction: TextInputAction.next,
                    controller: controller.numberTextController,
                    textCapitalization: TextCapitalization.none,
                    readOnly: false,
                    showPasswordError: controller.phoneNumberError.value,
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Opacity(
                      opacity:
                          controller.phoneNumberError.value == true ? 1 : 0,
                      child: AppTextWidget(
                          text: controller.numberTextController.text.isEmpty
                              ? StringConstants.phoneNumberWarning
                              : StringConstants.phoneNumberWarning1,
                          style: Theme.of(context)
                              .textTheme
                              .bodyLarge!
                              .copyWith(
                                  color: lightColorPalette
                                      .secondarySwatch.shade800,
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: CommonStrings.sfProFont)),
                    ),
                  ),
                  SizedBox(
                    height: 3.h,
                  ),
                  AppTextWidget(
                      textAlign: TextAlign.start,
                      text: StringConstants.strEmailAddress,
                      style: Theme.of(context).textTheme.displayLarge!.copyWith(
                          color: Colors.black,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          fontFamily: CommonStrings.abFont)),

                  CommonEmailTextFieldWidget(
                      controller: controller.emailController,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      onChange: (email) {
                        if (GetUtils.isEmail(email)) {
                          controller.emailError.value = false;
                        }
                      },
                      decoration: showInputDecoration(
                          prefixIcon: Icon(
                            Icons.mail,
                            color: lightColorPalette.primarySwatch.shade800,
                          ),
                          context: context,
                          errorBool: controller.emailError.value,
                          radius: 10.r)),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Opacity(
                      opacity: controller.emailError.value == true ? 1 : 0,
                      child: AppTextWidget(
                          text: controller.emailController.text.isEmpty
                              ? StringConstants.emailWarning
                              : StringConstants.emailWarning1,
                          style: Theme.of(context)
                              .textTheme
                              .bodyLarge!
                              .copyWith(
                                  color: lightColorPalette
                                      .secondarySwatch.shade800,
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: CommonStrings.sfProFont)),
                    ),
                  ),
                  SizedBox(
                    height: 3.h,
                  ),
                  AppTextWidget(
                      textAlign: TextAlign.start,
                      text: StringConstants.strDateOfBirth,
                      style: Theme.of(context).textTheme.displayLarge!.copyWith(
                          color: Colors.black,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          fontFamily: CommonStrings.abFont)),

                  CommonButtonWithIcon(
                      bgColor: lightColorPalette.loginEditBackgroundColor,
                      prefixIcon: Icon(
                        Icons.date_range_sharp,
                        color: lightColorPalette.primarySwatch.shade800,
                      ),
                      textColor: lightColorPalette.whiteColorPrimary.shade900,
                      btnText: controller.dateOfBirth.value,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w400,
                      minWidth: 1.sw,
                      borderRadius: 10.r,
                      onPress: () async {
                        controller.onSelectStartDate();
                      },
                      minHeight: 42.h,
                      borderDisable: false,
                      borderColor: lightColorPalette.backgroundBorderColor),

                  Align(
                    alignment: Alignment.centerRight,
                    child: Opacity(
                      opacity:
                          controller.dateOfBirthError.value == true ? 1 : 0,
                      child: AppTextWidget(
                          text: StringConstants.strDateOfBirthWarning,
                          style: Theme.of(context)
                              .textTheme
                              .bodyLarge!
                              .copyWith(
                                  color: lightColorPalette
                                      .secondarySwatch.shade800,
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: CommonStrings.sfProFont)),
                    ),
                  ),
                  SizedBox(
                    height: 3.h,
                  ),
                  AppTextWidget(
                      textAlign: TextAlign.start,
                      text: StringConstants.strAddress,
                      style: Theme.of(context).textTheme.displayLarge!.copyWith(
                          color: Colors.black,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          fontFamily: CommonStrings.abFont)),

                  CommonTextFieldWidget(
                    fillColor: lightColorPalette.loginEditBackgroundColor,
                    prefixIcon: Icon(
                      Icons.location_city_sharp,
                      color: lightColorPalette.primarySwatch.shade800,
                    ),
                    onChange: (address) {
                      controller.addressError.value = false;

                    },
                    keyboardType: TextInputType.name,
                    textInputAction: TextInputAction.next,
                    controller: controller.addressController,
                    textCapitalization: TextCapitalization.words,
                    readOnly: false,
                    showPasswordError: controller.cityError.value,
                  ),

                  Align(
                    alignment: Alignment.centerRight,
                    child: Opacity(
                      opacity: controller.addressError.value == true ? 1 : 0,
                      child: AppTextWidget(
                          text: StringConstants.strAddressWarning,
                          style: Theme.of(context)
                              .textTheme
                              .bodyLarge!
                              .copyWith(
                              color: lightColorPalette
                                  .secondarySwatch.shade800,
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w400,
                              fontFamily: CommonStrings.sfProFont)),
                    ),
                  ),
                  SizedBox(
                    height: 3.h,
                  ),
                  AppTextWidget(
                      textAlign: TextAlign.start,
                      text: StringConstants.strCity,
                      style: Theme.of(context).textTheme.displayLarge!.copyWith(
                          color: Colors.black,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          fontFamily: CommonStrings.abFont)),

                  CommonTextFieldWidget(
                    fillColor: lightColorPalette.loginEditBackgroundColor,
                    prefixIcon: Icon(
                      Icons.location_city_sharp,
                      color: lightColorPalette.primarySwatch.shade800,
                    ),
                    onChange: (city) {
                      controller.cityError.value = false;

                    },
                    keyboardType: TextInputType.name,
                    textInputAction: TextInputAction.next,
                    controller: controller.cityController,
                    textCapitalization: TextCapitalization.words,
                    readOnly: false,
                    showPasswordError: controller.cityError.value,
                  ),

                  Align(
                    alignment: Alignment.centerRight,
                    child: Opacity(
                      opacity: controller.cityError.value == true ? 1 : 0,
                      child: AppTextWidget(
                          text: StringConstants.strCityWarning,
                          style: Theme.of(context)
                              .textTheme
                              .bodyLarge!
                              .copyWith(
                                  color: lightColorPalette
                                      .secondarySwatch.shade800,
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: CommonStrings.sfProFont)),
                    ),
                  ),
                  SizedBox(
                    height: 3.h,
                  ),
                  AppTextWidget(
                      textAlign: TextAlign.start,
                      text: StringConstants.strState,
                      style: Theme.of(context).textTheme.displayLarge!.copyWith(
                          color: Colors.black,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          fontFamily: CommonStrings.abFont)),

                  CommonTextFieldWidget(
                    fillColor: lightColorPalette.loginEditBackgroundColor,
                    prefixIcon: AssetWidget(
                      asset: Asset(
                          type: AssetType.png, path: ImageResource.state_icon),
                      color: lightColorPalette.primarySwatch.shade800,
                    ),
                    onChange: (state) {
                      controller.stateError.value = false;

                    },
                    keyboardType: TextInputType.name,
                    textInputAction: TextInputAction.next,
                    controller: controller.stateController,
                    textCapitalization: TextCapitalization.words,
                    readOnly: false,
                    showPasswordError: controller.stateError.value,
                  ),

                  Align(
                    alignment: Alignment.centerRight,
                    child: Opacity(
                      opacity: controller.stateError.value == true ? 1 : 0,
                      child: AppTextWidget(
                          text: StringConstants.strStateWarning,
                          style: Theme.of(context)
                              .textTheme
                              .bodyLarge!
                              .copyWith(
                                  color: lightColorPalette
                                      .secondarySwatch.shade800,
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: CommonStrings.sfProFont)),
                    ),
                  ),
                  SizedBox(
                    height: 3.h,
                  ),
                  AppTextWidget(
                      textAlign: TextAlign.left,
                      text: StringConstants.strQualification,
                      style: Theme.of(context).textTheme.displayLarge!.copyWith(
                          color: Colors.black,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          fontFamily: CommonStrings.abFont)),

                  CommonTextFieldWidget(
                    fillColor: lightColorPalette.loginEditBackgroundColor,
                    prefixIcon: AssetWidget(
                      asset: Asset(
                          type: AssetType.png,
                          path: ImageResource.qualification_icon),
                      color: lightColorPalette.primarySwatch.shade800,
                    ),
                    onChange: (qualify) {
                      controller.qualificationError.value = false;

                    },
                    keyboardType: TextInputType.name,
                    textInputAction: TextInputAction.next,
                    controller: controller.qualificationController,
                    textCapitalization: TextCapitalization.words,
                    readOnly: false,
                    showPasswordError: controller.qualificationError.value,
                  ),

                  Align(
                    alignment: Alignment.centerRight,
                    child: Opacity(
                      opacity:
                          controller.qualificationError.value == true ? 1 : 0,
                      child: AppTextWidget(
                          text: StringConstants.strQualificationWarning,
                          style: Theme.of(context)
                              .textTheme
                              .bodyLarge!
                              .copyWith(
                                  color: lightColorPalette
                                      .secondarySwatch.shade800,
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: CommonStrings.sfProFont)),
                    ),
                  ),
                  SizedBox(
                    height: 3.h,
                  ),
                  AppTextWidget(
                      textAlign: TextAlign.start,
                      text: StringConstants.strGender,
                      style: Theme.of(context).textTheme.displayLarge!.copyWith(
                          color: Colors.black,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          fontFamily: CommonStrings.abFont)),

                  CommonTextFieldWidget(
                    fillColor: lightColorPalette.loginEditBackgroundColor,
                    prefixIcon: Icon(
                      Icons.transgender_sharp,
                      color: lightColorPalette.primarySwatch.shade800,
                    ),
                    onChange: (sex) {
                      controller.genderError.value = false;

                    },
                    keyboardType: TextInputType.name,
                    textInputAction: TextInputAction.next,
                    controller: controller.genderController,
                    textCapitalization: TextCapitalization.words,
                    readOnly: false,
                    showPasswordError: controller.genderError.value,
                  ),

                  Align(
                    alignment: Alignment.centerRight,
                    child: Opacity(
                      opacity: controller.genderError.value == true ? 1 : 0,
                      child: AppTextWidget(
                          text: StringConstants.strGenderWarning,
                          style: Theme.of(context)
                              .textTheme
                              .bodyLarge!
                              .copyWith(
                                  color: lightColorPalette
                                      .secondarySwatch.shade800,
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: CommonStrings.sfProFont)),
                    ),
                  ),
                  SizedBox(
                    height: 3.h,
                  ),
                  AppTextWidget(
                      text: StringConstants.strProfilePhoto,
                      style: Theme.of(context).textTheme.displayLarge!.copyWith(
                          color: Colors.black,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          fontFamily: CommonStrings.abFont)),

                  CommonButtonWithIcon(
                      prefixIcon: Icon(Icons.upload_sharp,
                          color: lightColorPalette.primarySwatch.shade800),
                      bgColor: lightColorPalette.loginEditBackgroundColor,
                      textColor: lightColorPalette.whiteColorPrimary.shade900,
                      btnText: controller.profileController.value.path.isEmpty
                          ? StringConstants.strUploadPhoto
                          : controller.profileController.value.path
                              .split("/")
                              .last,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w400,
                      minWidth: 1.sw,
                      borderRadius: 10.r,
                      onPress: () async {
                        openPhotoOption(controller.profileController,
                            controller.profileError);
                      },
                      minHeight: 42.h,
                      borderDisable: false,
                      borderColor: lightColorPalette.backgroundBorderColor),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Opacity(
                      opacity: controller.profileError.value == true ? 1 : 0,
                      child: AppTextWidget(
                          text: controller.profileController.value.path.isEmpty
                              ? StringConstants.uploadPhotoWarning
                              : StringConstants.uploadPhotoWarning1,
                          style: Theme.of(context)
                              .textTheme
                              .bodyLarge!
                              .copyWith(
                                  color: lightColorPalette
                                      .secondarySwatch.shade800,
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: CommonStrings.sfProFont)),
                    ),
                  ),
                  SizedBox(
                    height: 3.h,
                  ),
                  AppTextWidget(
                      text: StringConstants.strAadharPhotoFront,
                      style: Theme.of(context).textTheme.displayLarge!.copyWith(
                          color: Colors.black,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          fontFamily: CommonStrings.abFont)),

                  CommonButtonWithIcon(
                      prefixIcon: Icon(Icons.upload_sharp,
                          color: lightColorPalette.primarySwatch.shade800),
                      bgColor: lightColorPalette.loginEditBackgroundColor,
                      textColor: lightColorPalette.whiteColorPrimary.shade900,
                      btnText:
                          controller.aadharFrontController.value.path.isEmpty
                              ? StringConstants.strUploadPhoto
                              : controller.aadharFrontController.value.path
                                  .split("/")
                                  .last,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w400,
                      minWidth: 1.sw,
                      borderRadius: 10.r,
                      onPress: () async {
                        openPhotoOption(controller.aadharFrontController,
                            controller.aadharFrontError);
                      },
                      minHeight: 42.h,
                      borderDisable: false,
                      borderColor: lightColorPalette.backgroundBorderColor),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Opacity(
                      opacity:
                          controller.aadharFrontError.value == true ? 1 : 0,
                      child: AppTextWidget(
                          text: controller
                                  .aadharFrontController.value.path.isEmpty
                              ? StringConstants.uploadPhotoWarning
                              : StringConstants.uploadPhotoWarning1,
                          style: Theme.of(context)
                              .textTheme
                              .bodyLarge!
                              .copyWith(
                                  color: lightColorPalette
                                      .secondarySwatch.shade800,
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: CommonStrings.sfProFont)),
                    ),
                  ),
                  SizedBox(
                    height: 3.h,
                  ),
                  AppTextWidget(
                      text: StringConstants.strAadharPhotoBack,
                      style: Theme.of(context).textTheme.displayLarge!.copyWith(
                          color: Colors.black,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          fontFamily: CommonStrings.abFont)),

                  CommonButtonWithIcon(
                      prefixIcon: Icon(Icons.upload_sharp,
                          color: lightColorPalette.primarySwatch.shade800),
                      bgColor: lightColorPalette.loginEditBackgroundColor,
                      textColor: lightColorPalette.whiteColorPrimary.shade900,
                      btnText:
                          controller.aadharBackController.value.path.isEmpty
                              ? StringConstants.strUploadPhoto
                              : controller.aadharBackController.value.path
                                  .split("/")
                                  .last,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w400,
                      minWidth: 1.sw,
                      borderRadius: 10.r,
                      onPress: () async {
                        openPhotoOption(controller.aadharBackController,
                            controller.aadharBackError);
                      },
                      minHeight: 42.h,
                      borderDisable: false,
                      borderColor: lightColorPalette.backgroundBorderColor),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Opacity(
                      opacity: controller.aadharBackError.value == true ? 1 : 0,
                      child: AppTextWidget(
                          text:
                              controller.aadharBackController.value.path.isEmpty
                                  ? StringConstants.uploadPhotoWarning
                                  : StringConstants.uploadPhotoWarning1,
                          style: Theme.of(context)
                              .textTheme
                              .bodyLarge!
                              .copyWith(
                                  color: lightColorPalette
                                      .secondarySwatch.shade800,
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: CommonStrings.sfProFont)),
                    ),
                  ),
                  SizedBox(
                    height: 3.h,
                  ),
                  AppTextWidget(
                      textAlign: TextAlign.left,
                      text: StringConstants.password,
                      style: Theme.of(context).textTheme.displayLarge!.copyWith(
                          color: Colors.black,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          fontFamily: CommonStrings.abFont)),
                  CommonPasswordTextFieldWidget(
                    keyboardType: TextInputType.text,
                    maxLength: 20,
                    textInputAction: TextInputAction.next,
                    controller: controller.passwordController,
                    textAlign: TextAlign.start,
                    node: passwordNode,

                    onChange: (pass) {
                      if (pass.length >= 8 &&
                          pass.contains(RegExp(r'[A-Z]')) &&
                          pass.contains(RegExp(r'[0-9]')) &&
                          pass.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]')) &
                              pass.contains(
                                  RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
                        controller.showPasswordError.value = false;
                      }
                    },
                    obscureText: !controller.passwordObsecuredBool.value,
                    prefixIcon: Icon(
                      Icons.lock_sharp,
                      color: lightColorPalette.primarySwatch.shade800,
                    ),
                    suffixIcon: InkWell(
                      onTap: () {
                        if (controller.passwordObsecuredBool.value == true) {
                          controller.passwordObsecuredBool.value = false;
                        } else {
                          controller.passwordObsecuredBool.value = true;
                        }
                      },
                      child: SizedBox(
                          height: 16.h,
                          width: 16.w,
                          child: controller.passwordObsecuredBool.value == true
                              ? Icon(
                                  Icons.visibility,
                                  color:
                                      lightColorPalette.primarySwatch.shade800,
                                )
                              : Icon(
                                  Icons.visibility_off,
                                  color:
                                      lightColorPalette.primarySwatch.shade800,
                                )),
                    ),
                    showPasswordError: controller.showPasswordError.value,
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Opacity(
                      opacity:
                          controller.showPasswordError.value == true ? 1 : 0,
                      child: AppTextWidget(
                          text: controller.passwordController.text.isEmpty
                              ? StringConstants.passWarning
                              : StringConstants.strPasswordValidation,
                          style: Theme.of(context)
                              .textTheme
                              .bodyLarge!
                              .copyWith(
                                  color: lightColorPalette
                                      .secondarySwatch.shade800,
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: CommonStrings.sfProFont)),
                    ),
                  ),
                  SizedBox(
                    height: 3.h,
                  ),
                  AppTextWidget(
                      textAlign: TextAlign.left,
                      text: StringConstants.confirmPassword,
                      style: Theme.of(context).textTheme.displayLarge!.copyWith(
                          color: Colors.black,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          fontFamily: CommonStrings.abFont)),

                  CommonPasswordTextFieldWidget(
                    prefixIcon: Icon(
                      Icons.lock_sharp,
                      color: lightColorPalette.primarySwatch.shade800,
                    ),
                    obscureText: !controller.confirmPasswordObsecuredBool.value,
                    keyboardType: TextInputType.text,
                    textAlign: TextAlign.start,
                    maxLength: 20,
                    textInputAction: TextInputAction.next,
                    controller: controller.confirmPasswordController,
                    node: confirmPasswordNode,
                    onChange: (confirmPass) {
                      if (confirmPass.length >= 8 &&
                          confirmPass.contains(RegExp(r'[A-Z]')) &&
                          confirmPass.contains(RegExp(r'[0-9]')) &&
                          confirmPass
                                  .contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]')) &
                              confirmPass.contains(
                                  RegExp(r'[!@#$%^&*(),.?":{}|<>]')) &&
                          controller.confirmPasswordController.text.trim() ==
                              controller.passwordController.text.trim()) {
                        controller.showConfirmPasswordError.value = false;
                      }
                    },
                    suffixIcon: InkWell(
                      onTap: () {
                        if (controller.confirmPasswordObsecuredBool.value ==
                            true) {
                          controller.confirmPasswordObsecuredBool.value = false;
                        } else {
                          controller.confirmPasswordObsecuredBool.value = true;
                        }
                      },
                      child: SizedBox(
                          height: 16.h,
                          width: 16.w,
                          child: controller
                                      .confirmPasswordObsecuredBool.value ==
                                  true
                              ? Icon(
                                  Icons.visibility,
                                  color:
                                      lightColorPalette.primarySwatch.shade800,
                                )
                              : Icon(
                                  Icons.visibility_off,
                                  color:
                                      lightColorPalette.primarySwatch.shade800,
                                )),
                    ),
                    showPasswordError:
                        controller.showConfirmPasswordError.value,
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Opacity(
                      opacity: controller.showConfirmPasswordError.value == true
                          ? 1
                          : 0,
                      child: AppTextWidget(
                          text:
                              controller.confirmPasswordController.text.isEmpty
                                  ? StringConstants.confirmPassWarning
                                  : StringConstants.confirmPassWarning1,
                          style: Theme.of(context)
                              .textTheme
                              .bodyLarge!
                              .copyWith(
                                  color: lightColorPalette
                                      .secondarySwatch.shade800,
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: CommonStrings.sfProFont)),
                    ),
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: CommonButton(
                      bgColor: lightColorPalette.loginEditBackgroundColor,
                      textColor: lightColorPalette.whiteColorPrimary.shade900,
                      btnText: StringConstants.save,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w400,
                      minWidth: 150.w,
                      borderRadius: 20.r,
                      onPress: () {
                        controller.createAccount();
                      },
                      minHeight: 42.h,
                      borderDisable: true,
                      borderColor: lightColorPalette.backgroundBorderColor,
                    ),
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                ],
              ),
            ))
          ],
        );
      }),
    );
    widgets.add(scaffoldWidget);
    widgets.add(Obx(() => controller.showLoader.value
        ? Container(
            // margin: EdgeInsets.only(top: 60.h),
            alignment: Alignment.center,
            child: CommonLoader(
              isLoading: controller.showLoader.value,
            ),
          )
        : Container()));
    return Stack(
      children: widgets,
    );
  }

  void openPhotoOption(Rx<File> fileController, RxBool fileError) {
    showMyCameraGalleryDialog(
        context: Get.context!,
        onPressedCamera: () async {
          Navigator.pop(Get.context!);
          var image = await getImage(source: ImageSource.camera);
          print("image $image ");
          if (image != null) {
            fileController.value = File(image.path);
            fileError.value = false;

            print(
                "getCameraImage() ${fileController.value.path.toString()} ${fileController.value.path.length}bytes");
          }
        },
        onPressedGallery: () async {
          Navigator.pop(Get.context!);
          var image = await getImage(source: ImageSource.gallery);
          if (image != null) {
            fileController.value = File(image.path);
            fileError.value = false;

            print(
                "getGalleryImage() ${fileController.value.path.toString()}  ${fileController.value.path.length}bytes");
          }
        },
        onPressedCancel: () {
          Navigator.pop(Get.context!);
        });
  }
}
