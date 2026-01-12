import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:keyboard_actions/keyboard_actions.dart';

import '../../core/app/theme/app_color_palette.dart';
import '../../core/common_ui/asset.dart';
import '../../core/common_ui/commonStrings.dart';
import '../../core/common_ui/common_button.dart';
import '../../core/common_ui/common_image_widget.dart';
import '../../core/common_ui/common_loader.dart';
import '../../core/common_ui/common_otp_custom_pin.dart';
import '../../core/common_ui/customIconButton.dart';
import '../../core/common_ui/local_storage.dart';
import '../../core/fixtures/routes.dart';
import '../../core/utils/image_resources.dart';
import '../../core/utils/string_constants.dart';
import '../controller/code_verification_controller.dart';

class CodeVerificationScreen extends GetView<CodeVerificationController> {
  CodeVerificationScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    KeyboardActions _buildConfig(BuildContext context, Widget child) {
      return KeyboardActions(
          config: KeyboardActionsConfig(
              keyboardActionsPlatform: KeyboardActionsPlatform.ALL,
              keyboardBarColor: lightColorPalette.whiteColorPrimary.shade900,
              nextFocus: true,
              actions: [
                KeyboardActionsItem(
                  focusNode: controller.otpFocusNode,
                ),
              ]),
          child: child);
    }

    return Scaffold(
        body: Obx(
      () => Stack(
        children: [
          AssetWidget(
            asset:
                Asset(type: AssetType.png, path: ImageResource.main_background),
            height: 1.sh,
            width: 1.sw,
            boxFit: BoxFit.fill,
          ),
          Column(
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
                        type: AssetType.svg, path: ImageResource.back_arrow),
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
                    type: AssetType.png, path: ImageResource.app_logo_color),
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
                  StringConstants.codeVerification,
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
              Align(
                alignment: Alignment.center,
                child: Text(
                  StringConstants.strVerificationCode,
                  style: Theme.of(context).textTheme.displayLarge!.copyWith(
                      color: Colors.black,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      fontFamily: CommonStrings.abFont),
                ),
              ),
              Align(
                alignment: Alignment.center,
                child: Text(
                  controller.identifier.value,
                  style: Theme.of(context).textTheme.displayLarge!.copyWith(
                      color: lightColorPalette.loginEditBackgroundColor,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      fontFamily: CommonStrings.abFont),
                ),
              ),
              SizedBox(
                height: 40.h,
              ),
              Expanded(
                child: _buildConfig(
                    context,
                    ListView(
                      padding: EdgeInsets.zero,
                      children: [
                        CustomPinInputTextField(
                            pinController: controller.pinController,
                            focusNode: controller.otpFocusNode,
                            onComplete: (otp) {
                              // validateCode(otp);
                            }),
                        SizedBox(
                          height: 40.h,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              flex: 1,
                              child: CommonButton(
                                bgColor:
                                    lightColorPalette.loginEditBackgroundColor,
                                textColor: lightColorPalette
                                    .whiteColorPrimary.shade900,
                                btnText: StringConstants.strVerify,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w400,
                                minWidth: 1.sw,
                                borderRadius: 10.r,
                                onPress: () async {
                                  if (controller
                                      .pinController.text.isNotEmpty) {
                                    String? uUid =
                                        await Prefs.read(Prefs.UserId);

                                    if (uUid != null && uUid.isNotEmpty) {
                                      controller.verifyEmailOrMobileNo();
                                    } else {
                                      Get.toNamed(Routes.ResetPasswordScreen,
                                          arguments: {
                                            "identifier":
                                                controller.identifier.value,
                                            "otp": controller.pinController.text
                                          });
                                    }
                                  } else {
                                    errorAlertBox(
                                        response:
                                            StringConstants.validOtpWarning.tr,
                                        onPressed: () {
                                          Get.back();
                                        });
                                  }
                                },
                                minHeight: 38.h,
                                borderDisable: true,
                                borderColor:
                                    lightColorPalette.backgroundBorderColor,
                              ),
                            ),
                            SizedBox(
                              width: 10.w,
                            ),
                            Visibility(
                              visible: controller.isCounterStop.value,
                              child: Expanded(
                                flex: 1,
                                child: CommonButton(
                                  bgColor: lightColorPalette
                                      .whiteColorPrimary.shade900,
                                  textColor: lightColorPalette
                                      .loginEditBackgroundColor,
                                  btnText: StringConstants.resend,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w400,
                                  minWidth: 1.sw,
                                  borderRadius: 10.r,
                                  onPress: () {
                                    if (controller.isCounterStop.value) {
                                      controller.pinController.clear();
                                      controller.resendOtpApi();
                                    }
                                  },
                                  minHeight: 32.h,
                                  borderDisable: false,
                                  borderColor: lightColorPalette
                                      .loginEditBackgroundColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Visibility(
                          visible: !controller.isCounterStop.value,
                          child: Align(
                            alignment: Alignment.center,
                            child: Text(
                              " ${StringConstants.resendOtpIn} ${controller.formatTime(controller.start.value).substring(3, 8)}",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge!
                                  .copyWith(
                                      color: Colors.black,
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w600,
                                      fontFamily: CommonStrings.abFont),
                            ),
                          ),
                        ),
                      ],
                    )),
              )
            ],
          ).paddingSymmetric(horizontal: 20.w),
          CommonLoader(
            isLoading: controller.showLoader.value,
          )
        ],
      ),
    ));
  }
}
