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
import '../../core/common_ui/common_text_form_field.dart';
import '../../core/common_ui/customIconButton.dart';
import '../../core/utils/image_resources.dart';
import '../../core/utils/string_constants.dart';
import '../controller/forgetPasswordController.dart';

class ForgetPasswordScreen extends GetView<ForgetPasswordController> {
  ForgetPasswordScreen({super.key});

  final FocusNode passwordNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        return Stack(
          children: [
            SingleChildScrollView(
              child: Stack(
                children: [
                  AssetWidget(
                    asset: Asset(
                        type: AssetType.png,
                        path: ImageResource.main_background),
                    height: 1.sh,
                    width: 1.sw,
                    boxFit: BoxFit.fill,
                  ),
                  Center(
                      child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 17.w),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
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
                              StringConstants.forgotPassword,
                              style: Theme.of(context)
                                  .textTheme
                                  .displayLarge!
                                  .copyWith(
                                      color: lightColorPalette
                                          .loginEditBackgroundColor,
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
                            height: 100.h,
                          ),
                          Align(
                            alignment: Alignment.center,
                            child: Text(
                              StringConstants.strVerifyAccountThrough,
                              style: Theme.of(context)
                                  .textTheme
                                  .displayLarge!
                                  .copyWith(
                                      color: Colors.black,
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w400,
                                      fontFamily: CommonStrings.abFont),
                            ),
                          ),
                          // CommonButton(
                          //   bgColor:
                          //       lightColorPalette.additionalSwatch1.shade800,
                          //   textColor:
                          //       lightColorPalette.whiteColorPrimary.shade900,
                          //   btnText: StringConstants.strPhoneNumber,
                          //   fontSize: 14.sp,
                          //   fontWeight: FontWeight.w400,
                          //   minWidth: 200.w,
                          //   borderRadius: 10.r,
                          //   onPress: () {
                          //     controller.emailController.clear();
                          //     controller.emailError.value = false;
                          //     showInputMobileNoAlertDialog(context: context);
                          //   },
                          //   minHeight: 32.h,
                          //   borderDisable: true,
                          //   borderColor:
                          //       lightColorPalette.backgroundBorderColor,
                          // ),
                          // SizedBox(
                          //   height: 20.h,
                          // ),
                          // Align(
                          //   alignment: Alignment.center,
                          //   child: Text(
                          //     StringConstants.or,
                          //     style: Theme.of(context)
                          //         .textTheme
                          //         .displayLarge!
                          //         .copyWith(
                          //             color: lightColorPalette
                          //                 .loginEditBackgroundColor,
                          //             fontSize: 14.sp,
                          //             fontWeight: FontWeight.w400,
                          //             fontFamily: CommonStrings.abFont),
                          //   ),
                          // ),
                          SizedBox(
                            height: 20.h,
                          ),
                          CommonButton(
                            bgColor:
                                lightColorPalette.additionalSwatch1.shade800,
                            textColor:
                                lightColorPalette.whiteColorPrimary.shade900,
                            btnText: StringConstants.strEmailAddress,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                            minWidth: 200.w,
                            borderRadius: 10.r,
                            onPress: () {
                              controller.numberTextController.clear();
                              controller.phoneNumberError.value = false;
                              showInputEmailAlertDialog(
                                context: context,
                              );
                            },
                            minHeight: 32.h,
                            borderDisable: true,
                            borderColor:
                                lightColorPalette.backgroundBorderColor,
                          ),
                        ]),
                  ))
                ],
              ),
            ),
            CommonLoader(
              isLoading: controller.showLoader.value,
            )
          ],
        );
      }),
    );
  }

  Future<void> showInputEmailAlertDialog(
      {required BuildContext context}) async {
    if (Get.isDialogOpen == null || Get.isDialogOpen == false) {
      Get.dialog(Obx(() {
        return Dialog(
          backgroundColor: lightColorPalette.primarySwatch.shade900,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(
                children: [
                  Align(
                    alignment: Alignment.topLeft,
                    child: CustomIconButton(
                      icon: AssetWidget(
                        asset: Asset(
                            type: AssetType.svg,
                            path: ImageResource.back_arrow),
                        height: 13.h,
                        width: 16.w,
                        color: Colors.black,
                      ),
                      onPressed: () {
                        Get.back();
                      },
                    ),
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: AppTextWidget(
                        textAlign: TextAlign.center,
                        text: StringConstants.strEmailAddress,
                        style: Theme.of(context)
                            .textTheme
                            .displayLarge!
                            .copyWith(
                                color: Colors.black,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                                fontFamily: CommonStrings.abFont)),
                  ),
                ],
              ),
              SizedBox(
                height: 20.w,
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
                      style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          color: lightColorPalette.additionalSwatch1.shade800,
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w400,
                          fontFamily: CommonStrings.sfProFont)),
                ),
              ),
              SizedBox(
                height: 20.w,
              ),
              CommonButton(
                bgColor: lightColorPalette.additionalSwatch1.shade800,
                textColor: lightColorPalette.whiteColorPrimary.shade900,
                btnText: StringConstants.sendCode,
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                minWidth: 100.w,
                borderRadius: 10.r,
                onPress: () {
                  controller.forgetPasswordEmailOtp();
                },
                minHeight: 32.h,
                borderDisable: true,
                borderColor: lightColorPalette.backgroundBorderColor,
              ),
            ],
          ).paddingAll(20),
        );
      }));
    }
  }

  Future<void> showInputMobileNoAlertDialog(
      {required BuildContext context}) async {
    if (Get.isDialogOpen == null || Get.isDialogOpen == false) {
      Get.dialog(Obx(() {
        return Dialog(
          backgroundColor: lightColorPalette.primarySwatch.shade900,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(
                children: [
                  Align(
                    alignment: Alignment.topLeft,
                    child: CustomIconButton(
                      icon: AssetWidget(
                        asset: Asset(
                            type: AssetType.svg,
                            path: ImageResource.back_arrow),
                        height: 13.h,
                        width: 16.w,
                        color: Colors.black,
                      ),
                      onPressed: () {
                        Get.back();
                      },
                    ),
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: AppTextWidget(
                        textAlign: TextAlign.start,
                        text: StringConstants.strPhoneNumber,
                        style: Theme.of(context)
                            .textTheme
                            .displayLarge!
                            .copyWith(
                                color: Colors.black,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                                fontFamily: CommonStrings.abFont)),
                  ),
                ],
              ),
              SizedBox(
                height: 20.w,
              ),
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
                  opacity: controller.phoneNumberError.value == true ? 1 : 0,
                  child: AppTextWidget(
                      text: controller.numberTextController.text.isEmpty
                          ? StringConstants.phoneNumberWarning
                          : StringConstants.phoneNumberWarning1,
                      style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          color: lightColorPalette.additionalSwatch1.shade800,
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w400,
                          fontFamily: CommonStrings.sfProFont)),
                ),
              ),
              SizedBox(
                height: 20.w,
              ),
              CommonButton(
                bgColor: lightColorPalette.additionalSwatch1.shade800,
                textColor: lightColorPalette.whiteColorPrimary.shade900,
                btnText: StringConstants.sendCode,
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                minWidth: 100.w,
                borderRadius: 10.r,
                onPress: () {
                  controller.forgetPasswordPhoneNoOtp();
                },
                minHeight: 32.h,
                borderDisable: true,
                borderColor: lightColorPalette.backgroundBorderColor,
              ),
            ],
          ).paddingAll(20),
        );
      }));
    }
  }

}
