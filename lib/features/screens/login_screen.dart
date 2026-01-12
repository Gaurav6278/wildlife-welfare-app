import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../core/app/theme/app_color_palette.dart';
import '../../core/common_ui/app_text_view.dart';
import '../../core/common_ui/asset.dart';
import '../../core/common_ui/commonStrings.dart';
import '../../core/common_ui/common_button.dart';
import '../../core/common_ui/common_decoration.dart';
import '../../core/common_ui/common_email_text_form_field.dart';
import '../../core/common_ui/common_image_widget.dart';
import '../../core/common_ui/common_loader.dart';
import '../../core/common_ui/common_password_text_form_field.dart';
import '../../core/fixtures/routes.dart';
import '../../core/utils/image_resources.dart';
import '../../core/utils/string_constants.dart';
import '../controller/loginScreenController.dart';

class LoginScreen extends GetView<LoginScreenController> {
  LoginScreen({Key? key}) : super(key: key);

  final FocusNode passwordNode = FocusNode();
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
                  type: AssetType.png, path: ImageResource.login_background),
              height: 1.sh,
              width: 1.sw,
              boxFit: BoxFit.fill,
            ),
            Center(
                child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 17.w),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AssetWidget(
                      asset: Asset(
                          type: AssetType.png,
                          path: ImageResource.app_logo_transparent),
                      height: 150.h,
                      width: 164.w,
                    ),
                    SizedBox(
                      height: 30.h,
                    ),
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
                            hintText: StringConstants.strUserName,
                            prefixIcon: AssetWidget(
                              asset: Asset(
                                  type: AssetType.png,
                                  path: ImageResource.profile_icon),
                            ),
                            errorBool: controller.emailError.value,
                            context: context,
                            radius: 10.r)),
                    SizedBox(
                      height: 5.h,
                    ),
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
                                    color:
                                        lightColorPalette.formFieldErrorColor,
                                    fontSize: 10.sp,
                                    fontWeight: FontWeight.w400,
                                    fontFamily: CommonStrings.sfProFont)),
                      ),
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    CommonPasswordTextFieldWidget(
                      textAlign: TextAlign.start,
                      keyboardType: TextInputType.text,
                      textInputAction: TextInputAction.next,
                      node: passwordNode,
                      controller: controller.passwordController,
                      onChange: (pass) {
                        if (pass.isNotEmpty) {
                          controller.showPasswordError.value = false;
                        }
                      },
                      obscureText: !controller.passwordObsecuredBool.value,
                      prefixIcon: AssetWidget(
                        asset: Asset(
                            type: AssetType.png,
                            path: ImageResource.password_icon),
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
                            child:
                                controller.passwordObsecuredBool.value == true
                                    ? Icon(
                                        Icons.visibility,
                                        color: lightColorPalette
                                            .whiteColorPrimary.shade900,
                                      )
                                    : Icon(
                                        Icons.visibility_off,
                                        color: lightColorPalette
                                            .whiteColorPrimary.shade900,
                                      )),
                      ),
                      showPasswordError: controller.showPasswordError.value,
                    ),
                    SizedBox(
                      height: 5.h,
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Opacity(
                        opacity:
                            controller.showPasswordError.value == true ? 1 : 0,
                        child: AppTextWidget(
                            text: controller.passwordController.text.isEmpty
                                ? StringConstants.passWarning
                                : StringConstants.passWarning1,
                            style: Theme.of(context)
                                .textTheme
                                .bodyLarge!
                                .copyWith(
                                    color:
                                        lightColorPalette.formFieldErrorColor,
                                    fontSize: 10.sp,
                                    fontWeight: FontWeight.w400,
                                    fontFamily: CommonStrings.abFont)),
                      ),
                    ),
                    SizedBox(
                      height: 5.h,
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: InkWell(
                          onTap: () async {
                            await Get.toNamed(Routes.ForgetPasswordScreen);
                            controller.passwordController.text = "";
                            controller.emailController.text = "";
                          },
                          child: AppTextWidget(
                              text: StringConstants.forgotPassword,
                              style: Theme.of(context)
                                  .textTheme
                                  .displayLarge!
                                  .copyWith(
                                      color: lightColorPalette
                                          .whiteColorPrimary.shade900,
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w400,
                                      fontFamily: CommonStrings.abFont))),
                    ),
                    SizedBox(
                      height: 84.h,
                    ),
                    CommonButton(
                      bgColor: lightColorPalette.loginEditBackgroundColor,
                      textColor: lightColorPalette.whiteColorPrimary.shade900,
                      btnText: StringConstants.strSubmit,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      minWidth: 1.sw,
                      borderRadius: 10.r,
                      onPress: () {
                        controller.loginUser();
                      },
                      minHeight: 42.h,
                      borderDisable: true,
                      borderColor: lightColorPalette.backgroundBorderColor,
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    InkWell(
                      onTap: () {
                        controller.goToSignupScreen();
                      },
                      child: AppTextWidget(
                          text: StringConstants.strDontHaveAccountRegister,
                          style: Theme.of(context)
                              .textTheme
                              .displayLarge!
                              .copyWith(
                                  color: lightColorPalette
                                      .whiteColorPrimary.shade900,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: CommonStrings.abFont)),
                    ),
                    /*    CommonButton(
                      bgColor: lightColorPalette.backgroundColor,
                      textColor: Colors.black,
                      btnText: StringConstants.strCreateAnAccount,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      minWidth: 1.sw,
                      borderRadius: 30.r,
                      onPress: () {
                        controller.goToSignupScreen();
                      },
                      minHeight: 42.h,
                      borderDisable: true,
                      borderColor: lightColorPalette.backgroundBorderColor,
                    )*/
                  ],
                ),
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
    print("Check Store Value id ${controller.showLoader.value}");

    return Stack(
      children: widgets,
    );
  }
}
