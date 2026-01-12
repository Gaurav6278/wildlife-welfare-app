import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../core/app/theme/app_color_palette.dart';
import '../../core/common_ui/app_text_view.dart';
import '../../core/common_ui/asset.dart';
import '../../core/common_ui/commonStrings.dart';
import '../../core/common_ui/common_button.dart';
import '../../core/common_ui/common_image_widget.dart';
import '../../core/common_ui/common_loader.dart';
import '../../core/common_ui/common_password_text_form_field.dart';
import '../../core/common_ui/customIconButton.dart';
import '../../core/utils/image_resources.dart';
import '../../core/utils/string_constants.dart';
import '../controller/reset_password_controller.dart';

class ResetPasswordScreen extends GetView<ReSetPasswordController> {
  ResetPasswordScreen({Key? key}) : super(key: key);

  TextEditingController passwordController = TextEditingController();

  TextEditingController confirmPasswordController = TextEditingController();

  final FocusNode passwordNode = FocusNode();

  final FocusNode confirmPasswordNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightColorPalette.whiteColorPrimary.shade700,
      body: Obx(() => Stack(
            children: [
              AssetWidget(
                asset: Asset(
                    type: AssetType.png, path: ImageResource.main_background),
                height: 1.sh,
                width: 1.sw,
                boxFit: BoxFit.fill,
              ),
              Column(
                children: [
                  SizedBox(
                    height: 45.h,
                  ),
                  Align(
                    alignment: Alignment.topLeft,
                    child: CustomIconButton(
                      icon: AssetWidget(
                        asset: Asset(
                            type: AssetType.svg,
                            path: ImageResource.back_arrow),
                        height: 16.h,
                        width: 20.w,
                        color: Colors.black,
                      ),
                      onPressed: () {
                        Get.back();
                      },
                    ),
                  ),
                  AssetWidget(
                    asset: Asset(
                        type: AssetType.png,
                        path: ImageResource.app_logo_color),
                    height: 116.h,
                    width: 107.w,
                    boxFit: BoxFit.fill,
                  ),
                  SizedBox(
                    height: 30.h,
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: Text(
                      StringConstants.resetPassword,
                      style: Theme.of(context).textTheme.displayLarge!.copyWith(
                          color: lightColorPalette.loginEditBackgroundColor,
                          fontSize: 25.sp,
                          fontWeight: FontWeight.w700,
                          fontFamily: CommonStrings.abFont),
                    ),
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  Container(
                    decoration: const ShapeDecoration(
                      shape: RoundedRectangleBorder(
                        side: BorderSide(
                          width: 0.3,
                          strokeAlign: BorderSide.strokeAlignCenter,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 40.h,
                  ),
                  Expanded(
                    child: ListView(
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      children: [
                        SizedBox(
                          height: 16.h,
                        ),
                        AppTextWidget(
                            textAlign: TextAlign.left,
                            text: StringConstants.newPassword,
                            style: Theme.of(context)
                                .textTheme
                                .displayLarge!
                                .copyWith(
                                    color: Colors.black,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600,
                                    fontFamily: CommonStrings.abFont)),
                        SizedBox(
                          height: 10.h,
                        ),
                        CommonPasswordTextFieldWidget(
                          keyboardType: TextInputType.text,
                          maxLength: 20,
                          textInputAction: TextInputAction.next,
                          node: controller.newPasswordNode,
                          controller: controller.newPasswordController,
                          textAlign: TextAlign.start,
                          onChange: (pass) {
                            if (pass.length >= 8 &&
                                pass.contains(RegExp(r'[A-Z]')) &&
                                pass.contains(RegExp(r'[0-9]')) &&
                                pass.contains(
                                        RegExp(r'[!@#$%^&*(),.?":{}|<>]')) &
                                    pass.contains(
                                        RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
                              controller.newPasswordErrorBool.value = false;
                            }
                          },
                          obscureText:
                              !controller.newPasswordObsecuredBool.value,
                          prefixIcon: Icon(
                            Icons.lock_sharp,
                            color: lightColorPalette.primarySwatch.shade800,
                          ),
                          suffixIcon: InkWell(
                            onTap: () {
                              if (controller.newPasswordObsecuredBool.value ==
                                  true) {
                                controller.newPasswordObsecuredBool.value =
                                    false;
                              } else {
                                controller.newPasswordObsecuredBool.value =
                                    true;
                              }
                            },
                            child: SizedBox(
                                height: 16.h,
                                width: 16.w,
                                child:
                                    controller.newPasswordObsecuredBool.value ==
                                            true
                                        ? Icon(
                                            Icons.visibility,
                                            color: lightColorPalette
                                                .primarySwatch.shade800,
                                          )
                                        : Icon(
                                            Icons.visibility_off,
                                            color: lightColorPalette
                                                .primarySwatch.shade800,
                                          )),
                          ),
                          showPasswordError:
                              controller.newPasswordErrorBool.value,
                        ),
                        SizedBox(
                          height: 2.h,
                        ),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Opacity(
                            opacity:
                                controller.newPasswordErrorBool.value == true
                                    ? 1
                                    : 0,
                            child: AppTextWidget(
                                text: controller
                                        .newPasswordController.text.isEmpty
                                    ? StringConstants.newPasswordWarning.tr
                                    : StringConstants.minPasswordWarning.tr,
                                style:
                                    Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                            color: lightColorPalette
                                                .secondarySwatch.shade800,
                                            fontSize: 10.sp,
                                            fontWeight: FontWeight.w400,
                                            fontFamily:
                                                CommonStrings.sfProFont)),
                          ),
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        AppTextWidget(
                            textAlign: TextAlign.left,
                            text: StringConstants.confirmNewPassword,
                            style: Theme.of(context)
                                .textTheme
                                .displayLarge!
                                .copyWith(
                                    color: Colors.black,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600,
                                    fontFamily: CommonStrings.abFont)),
                        SizedBox(
                          height: 10.h,
                        ),
                        CommonPasswordTextFieldWidget(
                          keyboardType: TextInputType.text,
                          maxLength: 20,
                          textAlign: TextAlign.start,
                          textInputAction: TextInputAction.next,
                          node: controller.confirmpasswordNode,
                          controller: controller.confirmPasswordController,
                          onChange: (pass) {
                            if (controller.confirmPasswordController.text
                                    .trim() ==
                                controller.newPasswordController.text.trim()) {
                              controller.confirmPasswordErrorBool.value = false;
                            }
                          },
                          obscureText:
                              !controller.confirmPasswordObsecuredBool.value,
                          prefixIcon: Icon(
                            Icons.lock_sharp,
                            color: lightColorPalette.primarySwatch.shade800,
                          ),
                          suffixIcon: InkWell(
                            onTap: () {
                              if (controller
                                      .confirmPasswordObsecuredBool.value ==
                                  true) {
                                controller.confirmPasswordObsecuredBool.value =
                                    false;
                              } else {
                                controller.confirmPasswordObsecuredBool.value =
                                    true;
                              }
                            },
                            child: SizedBox(
                                height: 16.h,
                                width: 16.w,
                                child: controller.confirmPasswordObsecuredBool
                                            .value ==
                                        true
                                    ? Icon(
                                        Icons.visibility,
                                        color: lightColorPalette
                                            .primarySwatch.shade800,
                                      )
                                    : Icon(
                                        Icons.visibility_off,
                                        color: lightColorPalette
                                            .primarySwatch.shade800,
                                      )),
                          ),
                          showPasswordError:
                              controller.confirmPasswordErrorBool.value,
                        ),
                        SizedBox(
                          height: 2.h,
                        ),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Opacity(
                            opacity:
                                controller.confirmPasswordErrorBool.value ==
                                        true
                                    ? 1
                                    : 0,
                            child: AppTextWidget(
                                text: controller
                                        .confirmPasswordController.text.isEmpty
                                    ? StringConstants.confirmPassWarning.tr
                                    : StringConstants.confirmPassWarning1.tr,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium!
                                    .copyWith(
                                        color: lightColorPalette
                                            .secondarySwatch.shade800,
                                        fontSize: 10.sp,
                                        fontWeight: FontWeight.w400,
                                        fontFamily: CommonStrings.sfProFont)),
                          ),
                        ),
                        SizedBox(
                          height: 40.h,
                        ),
                        CommonButton(
                          bgColor: lightColorPalette.additionalSwatch1.shade800,
                          textColor:
                              lightColorPalette.whiteColorPrimary.shade900,
                          btnText: StringConstants.reset.tr,
                          minWidth: 1.sw,
                          onPress: () {
                            controller.changePassword();
                          },
                          minHeight: 42.h,
                          borderDisable: true,
                          borderColor:
                              lightColorPalette.whiteColorPrimary.shade900,
                          borderRadius: 10.r,
                        ),
                      ],
                    ),
                  )
                ],
              ).paddingSymmetric(horizontal: 16.w),
              CommonLoader(
                isLoading: controller.showLoader.value,
              )
            ],
          )),
    );
  }
}
