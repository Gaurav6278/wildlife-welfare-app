import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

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
import '../../core/common_ui/common_text_form_field.dart';
import '../../core/common_ui/customIconButton.dart';
import '../../core/common_ui/local_storage.dart';
import '../../core/fixtures/routes.dart';
import '../../core/utils/app_end_points.dart';
import '../../core/utils/image_resources.dart';
import '../../core/utils/string_constants.dart';
import '../controller/dashboardScreenController.dart';

class ProfileScreenScreen extends GetView<DashboardScreenController> {
  const ProfileScreenScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Obx(() => Stack(
            children: [
              AssetWidget(
                asset: Asset(
                    type: AssetType.png, path: ImageResource.main_background),
                height: 1.sh,
                width: 1.sw,
                boxFit: BoxFit.fill,
              ),
              controller.showLoader.value
                  ? CommonLoader(
                      isLoading: controller.showLoader.value,
                    )
                  : Center(
                      child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 17.w),
                      child: ListView(
                        children: [
                          AssetWidget(
                            asset: Asset(
                                type: AssetType.png,
                                path: ImageResource.app_logo_color),
                            height: 100.h,
                            width: 164.w,
                          ),
                          Align(
                            alignment: Alignment.center,
                            child: Text(
                              StringConstants.strMyProfile,
                              style: Theme.of(context)
                                  .textTheme
                                  .displayLarge!
                                  .copyWith(
                                      color: lightColorPalette
                                          .additionalSwatch1.shade800,
                                      fontSize: 25.sp,
                                      fontWeight: FontWeight.w700,
                                      fontFamily: CommonStrings.abFont),
                            ),
                          ),
                          SizedBox(
                            height: 20.h,
                          ),
                          Center(
                            child: Container(
                              width: 100.w,
                              height: 100.h,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color:
                                      lightColorPalette.primarySwatch.shade700,
                                ),
                              ),
                              child: ClipOval(
                                child: GestureDetector(
                                  onTap: () {
                                    if (controller.profileData.value
                                                .profilePhoto !=
                                            null &&
                                        controller.profileData.value
                                            .profilePhoto!.isNotEmpty) {
                                      _openImageViewer(
                                        context,
                                        imageUrl:
                                            "${EndPoints.BASE_IMAGE_URL}${controller.profileData.value.profilePhoto}",
                                      );
                                    }
                                  },
                                  child: AssetWidget(
                                    placeHolder:
                                        ImageResource.userImagePlaceholder,
                                    asset: (controller.profileData.value
                                                    .profilePhoto ==
                                                null ||
                                            controller.profileData.value
                                                .profilePhoto!.isEmpty)
                                        ? Asset(
                                            path: ImageResource
                                                .userImagePlaceholder,
                                            type: AssetType.png)
                                        : Asset(
                                            path:
                                                "${EndPoints.BASE_IMAGE_URL}${controller.profileData.value.profilePhoto}",
                                            type: AssetType.network),
                                    width: 100.w,
                                    height: 100.h,
                                    boxFit: BoxFit.cover,
                                  ),
                                ),
                              ).paddingAll(2.h),
                            ),
                          ),
                          Align(
                            alignment: Alignment.topRight,
                            child: CommonButton(
                              bgColor:
                                  lightColorPalette.loginEditBackgroundColor,
                              textColor:
                                  lightColorPalette.whiteColorPrimary.shade900,
                              btnText: StringConstants.strEdit,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              minWidth: 50.w,
                              borderRadius: 5.r,
                              onPress: () async {
                                {
                                  var result = await Get.toNamed(
                                      Routes.EditProfileScreen);
                                  if (result != null &&
                                      result["update_data"] != null) {
                                    await controller.getProfile();
                                  }
                                }
                              },
                              minHeight: 25.h,
                              borderDisable: true,
                              borderColor:
                                  lightColorPalette.secondarySwatch.shade800,
                            ),
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                          AppTextWidget(
                              text: StringConstants.strName,
                              style: Theme.of(context)
                                  .textTheme
                                  .displayLarge!
                                  .copyWith(
                                      color: Colors.black,
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w600,
                                      fontFamily: CommonStrings.abFont)),
                          SizedBox(
                            height: 3.h,
                          ),
                          CommonButtonWithIcon(
                              prefixIcon: Icon(Icons.person,
                                  color:
                                      lightColorPalette.primarySwatch.shade800),
                              bgColor:
                                  lightColorPalette.loginEditBackgroundColor,
                              textColor:
                                  lightColorPalette.whiteColorPrimary.shade900,
                              btnText: controller.profileData.value.name !=
                                          null &&
                                      controller.profileData.value.name != ""
                                  ? controller.profileData.value.name.toString()
                                  : "",
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w400,
                              minWidth: 1.sw,
                              borderRadius: 10.r,
                              onPress: () async {},
                              minHeight: 42.h,
                              borderDisable: false,
                              borderColor:
                                  lightColorPalette.backgroundBorderColor),
                          SizedBox(
                            height: 10.h,
                          ),
                          AppTextWidget(
                              text: StringConstants.strPhoneNumber,
                              style: Theme.of(context)
                                  .textTheme
                                  .displayLarge!
                                  .copyWith(
                                      color: Colors.black,
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w600,
                                      fontFamily: CommonStrings.abFont)),
                          SizedBox(
                            height: 3.h,
                          ),
                          CommonButtonWithIcon(
                              prefixIcon: Icon(Icons.call,
                                  color:
                                      lightColorPalette.primarySwatch.shade800),
                              bgColor:
                                  lightColorPalette.loginEditBackgroundColor,
                              textColor:
                                  lightColorPalette.whiteColorPrimary.shade900,
                              btnText: controller.profileData.value.phone !=
                                          null &&
                                      controller.profileData.value.phone != ""
                                  ? controller.profileData.value.phone
                                      .toString()
                                  : "",
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w400,
                              minWidth: 1.sw,
                              borderRadius: 10.r,
                              onPress: () async {
                                // showInputMobileNoAlertDialog(context: context);
                              },
                              minHeight: 42.h,
                              borderDisable: false,
                              borderColor:
                                  lightColorPalette.backgroundBorderColor),
                          SizedBox(
                            height: 10.h,
                          ),
                          AppTextWidget(
                              text: StringConstants.strEmailAddress,
                              style: Theme.of(context)
                                  .textTheme
                                  .displayLarge!
                                  .copyWith(
                                      color: Colors.black,
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w600,
                                      fontFamily: CommonStrings.abFont)),
                          SizedBox(
                            height: 3.h,
                          ),
                          CommonButtonWithIcon(
                              suffixIcon: AssetWidget(
                                asset: Asset(
                                    path: ImageResource.edit,
                                    type: AssetType.svg),
                              ),
                              prefixIcon: Icon(Icons.mail,
                                  color:
                                      lightColorPalette.primarySwatch.shade800),
                              bgColor:
                                  lightColorPalette.loginEditBackgroundColor,
                              textColor:
                                  lightColorPalette.whiteColorPrimary.shade900,
                              btnText: controller.profileData.value.email !=
                                          null &&
                                      controller.profileData.value.email != ""
                                  ? controller.profileData.value.email
                                      .toString()
                                  : "",
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w400,
                              minWidth: 1.sw,
                              borderRadius: 10.r,
                              onPress: () async {
                                showInputEmailAlertDialog(context: context);
                              },
                              minHeight: 42.h,
                              borderDisable: false,
                              borderColor:
                                  lightColorPalette.backgroundBorderColor),
                          SizedBox(
                            height: 10.h,
                          ),
                          AppTextWidget(
                              text: StringConstants.strAddress,
                              style: Theme.of(context)
                                  .textTheme
                                  .displayLarge!
                                  .copyWith(
                                      color: Colors.black,
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w600,
                                      fontFamily: CommonStrings.abFont)),
                          SizedBox(
                            height: 3.h,
                          ),
                          CommonButtonWithIcon(
                              prefixIcon: Icon(Icons.location_city_sharp,
                                  color:
                                      lightColorPalette.primarySwatch.shade800),
                              bgColor:
                                  lightColorPalette.loginEditBackgroundColor,
                              textColor:
                                  lightColorPalette.whiteColorPrimary.shade900,
                              btnText: controller.profileData.value.city !=
                                          null &&
                                      controller.profileData.value.state != null
                                  ? "${controller.profileData.value.city.toString()}, ${controller.profileData.value.state.toString()}"
                                  : " ",
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w400,
                              minWidth: 1.sw,
                              borderRadius: 10.r,
                              onPress: () async {},
                              minHeight: 42.h,
                              borderDisable: false,
                              borderColor:
                                  lightColorPalette.backgroundBorderColor),
                          SizedBox(
                            height: 10.h,
                          ),
                          AppTextWidget(
                              text: StringConstants.strDateOfBirth,
                              style: Theme.of(context)
                                  .textTheme
                                  .displayLarge!
                                  .copyWith(
                                      color: Colors.black,
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w600,
                                      fontFamily: CommonStrings.abFont)),
                          SizedBox(
                            height: 5.h,
                          ),
                          CommonButtonWithIcon(
                              prefixIcon: Icon(Icons.date_range_sharp,
                                  color:
                                      lightColorPalette.primarySwatch.shade800),
                              bgColor:
                                  lightColorPalette.loginEditBackgroundColor,
                              textColor:
                                  lightColorPalette.whiteColorPrimary.shade900,
                              btnText: controller.profileData.value.dob !=
                                          null &&
                                      controller.profileData.value.dob != ""
                                  ? controller.profileData.value.dob.toString()
                                  : "",
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w400,
                              minWidth: 1.sw,
                              borderRadius: 10.r,
                              onPress: () async {},
                              minHeight: 42.h,
                              borderDisable: false,
                              borderColor:
                                  lightColorPalette.backgroundBorderColor),
                          SizedBox(
                            height: 40.h,
                          ),
                          CommonButton(
                            bgColor:
                                lightColorPalette.additionalSwatch1.shade800,
                            textColor:
                                lightColorPalette.whiteColorPrimary.shade900,
                            btnText: StringConstants.strLogOut,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w400,
                            minWidth: 1.sw,
                            borderRadius: 20.r,
                            onPress: () {
                              controller.logoutApi();
                            },
                            minHeight: 42.h,
                            borderDisable: true,
                            borderColor:
                                lightColorPalette.loginEditBackgroundColor,
                          ),
                          SizedBox(
                            height: 20.h,
                          ),
                        ],
                      ),
                    ))
            ],
          )),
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
                          color: lightColorPalette.formFieldErrorColor,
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

  void _openImageViewer(BuildContext context, {required String imageUrl}) {
    Get.dialog(
      Scaffold(
        backgroundColor: Colors.black,
        body: Stack(
          children: [
            Center(
              child: InteractiveViewer(
                minScale: 1,
                maxScale: 4,
                child: Image.network(
                  imageUrl,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            Positioned(
              top: 40,
              right: 20,
              child: IconButton(
                icon: const Icon(
                  Icons.close,
                  color: Colors.white,
                  size: 30,
                ),
                onPressed: () => Get.back(),
              ),
            ),
          ],
        ),
      ),
      barrierDismissible: false,
    );
  }
}

class MyClipper extends CustomClipper<Rect> {
  @override
  Rect getClip(Size size) {
    // The original clipper was returning a rectangle circle for a fixed point that might off-center the image.
    // Removed usage and replaced by ClipOval directly in widget tree for circular cropping.
    return Rect.fromLTWH(0, 0, size.width, size.height);
  }

  @override
  bool shouldReclip(covariant CustomClipper<Rect> oldClipper) {
    return false;
  }
}
