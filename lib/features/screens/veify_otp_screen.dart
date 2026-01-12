import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:keyboard_actions/keyboard_actions.dart';

import '../../core/app/theme/app_color_palette.dart';
import '../../core/common_ui/asset.dart';
import '../../core/common_ui/commonStrings.dart';
import '../../core/common_ui/common_button.dart';
import '../../core/common_ui/common_image_widget.dart';
import '../../core/common_ui/common_loader.dart';
import '../../core/common_ui/common_otp_custom_pin.dart';
import '../../core/common_ui/customIconButton.dart';
import '../../core/utils/image_resources.dart';
import '../../core/utils/string_constants.dart';
import '../controller/otp_verification_controller.dart';
import '../provider/login_auth_provider.dart';

class VerifyOtpScreen extends StatefulWidget {
  const VerifyOtpScreen({Key? key}) : super(key: key);

  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
  late OtpVerificationController controller;

  LoginAuthProvider loginAuthProvider = LoginAuthProvider();
  String? email;
  String? phone;

  @override
  void initState() {
    super.initState();
    controller = Get.put(
        OtpVerificationController(loginAuthProvider: loginAuthProvider));

    email = controller.registerFormDataModel.value.email;
    phone = controller.registerFormDataModel.value.phone;

    Future.delayed(const Duration(milliseconds: 100), () {
      //  controller.otpController.text = otp ?? "";
    });
    if (mounted) {
      setState(() {});
    }

    //print("received email ${email} otp ${otp}");
  }

  @override
  Widget build(BuildContext context) {
    KeyboardActions buildConfig(BuildContext context, Widget child) {
      return KeyboardActions(
          config: KeyboardActionsConfig(
              keyboardActionsPlatform: KeyboardActionsPlatform.ALL,
              keyboardBarColor: lightColorPalette.whiteColorPrimary.shade900,
              nextFocus: true,
              actions: [
                KeyboardActionsItem(
                  focusNode: controller.otpPhoneFocusNode,
                ),
              ]),
          child: child);
    }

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
                              ),
                              onPressed: () {
                                Get.back();
                              },
                            ),
                          ),
                          AssetWidget(
                            asset: Asset(
                                type: AssetType.png,
                                path: ImageResource.app_logo_transparent),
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
                              StringConstants.strVerifyYourAccount,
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
                                  width: 1,
                                  strokeAlign: BorderSide.strokeAlignCenter,
                                  color:  Color(0x4D000000),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 80.h,
                          ),
                          // Align(
                          //   alignment: Alignment.center,
                          //   child: Text(
                          //     "${StringConstants.strVerificationCode} $phone",
                          //     style: Theme.of(context)
                          //         .textTheme
                          //         .displayLarge!
                          //         .copyWith(
                          //             color: Colors.black,
                          //             fontSize: 14.sp,
                          //             fontWeight: FontWeight.w400,
                          //             fontFamily: CommonStrings.abFont),
                          //   ),
                          // ),
                          // SizedBox(
                          //   height: 40.h,
                          // ),
                          // CustomPinInputTextField(
                          //     pinController: controller.otpPhoneController,
                          //     focusNode: controller.otpPhoneFocusNode,
                          //     onComplete: (otp) {
                          //       // validateCode(otp);
                          //     }),

                          Align(
                            alignment: Alignment.center,
                            child: Text(
                              "${StringConstants.strVerificationCode} $email",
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
                          SizedBox(
                            height: 40.h,
                          ),
                          CustomPinInputTextField(
                              pinController: controller.otpEmailController,
                              focusNode: controller.otpEmailFocusNode,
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
                                  bgColor: lightColorPalette
                                      .loginEditBackgroundColor,
                                  textColor: lightColorPalette
                                      .whiteColorPrimary.shade900,
                                  btnText: StringConstants.strVerify,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w400,
                                  minWidth: 1.sw,
                                  borderRadius: 10.r,
                                  onPress: () {
                                    controller.otpVerification();
                                  },
                                  minHeight: 32.h,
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
                                        controller.otpEmailController.clear();
                                        controller.otpPhoneController.clear();
                                        controller.resendOtpApi(
                                            email ?? "", phone ?? "");
                                      }
                                    },
                                    minHeight: 32.h,
                                    borderDisable: false,
                                    borderColor:
                                        lightColorPalette.loginEditBackgroundColor,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Visibility(
                            visible: !controller.isCounterStop.value,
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
}
