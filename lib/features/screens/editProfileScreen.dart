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
import '../../core/common_ui/common_header.dart';
import '../../core/common_ui/common_image_widget.dart';
import '../../core/common_ui/common_loader.dart';
import '../../core/common_ui/common_text_form_field.dart';
import '../../core/common_ui/local_storage.dart';
import '../../core/network_utility/view/no_internet_connection_screen.dart';
import '../../core/utils/app_end_points.dart';
import '../../core/utils/image_resources.dart';
import '../../core/utils/string_constants.dart';
import '../controller/edit_profile_screen_controller.dart';

class EditProfileScreen extends GetView<EditProfileScreenController> {
  const EditProfileScreen({Key? key}) : super(key: key);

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
                  CommonHomeScreenHeaderWidget(
                      header: StringConstants.strEditProfile,
                      colorShape: lightColorPalette.primarySwatch.shade900),
                  controller.networkController.connectionStatus.value == 0
                      ? const NoInternetConnectionScreen()
                      : Expanded(
                          child: ListView(
                            physics: const RangeMaintainingScrollPhysics(),
                            padding: EdgeInsets.zero,
                            shrinkWrap: true,
                            children: [
                              SizedBox(
                                height: 20.h,
                              ),
                              Column(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      openPhotoOption();
                                    },
                                    child: ClipOval(
                                        child: controller
                                                .pickupImage.value.path.isEmpty
                                            ? AssetWidget(
                                                asset: Asset(
                                                    path:
                                                        "${EndPoints.BASE_IMAGE_URL}${Prefs.read(Prefs.ProfilePhoto)}",
                                                    type: AssetType.network),
                                                width: 65.w,
                                                onClick: () {
                                                  openPhotoOption();
                                                },
                                                height: 65.h,
                                                placeHolder: ImageResource
                                                    .userImagePlaceholder,
                                                boxFit: BoxFit.cover,
                                              )
                                            : AssetWidget(
                                                asset: Asset(
                                                    path: "",
                                                    file: controller
                                                        .pickupImage.value,
                                                    type: AssetType.file),
                                                width: 65.w,
                                                height: 65.h,
                                                boxFit: BoxFit.cover,
                                              )),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 20.h,
                              ),
                              InkWell(
                                splashColor: lightColorPalette.transparentColor,
                                highlightColor:
                                    lightColorPalette.transparentColor,
                                onTap: () {
                                  openPhotoOption();
                                },
                                child: AppTextWidget(
                                  text: StringConstants.strUploadPhoto.tr,
                                  style: Theme.of(Get.context!)
                                      .textTheme
                                      .bodyLarge!
                                      .copyWith(
                                          fontSize: 12.sp,
                                          color: lightColorPalette
                                              .additionalSwatch1.shade800,
                                          fontWeight: FontWeight.w400,
                                          fontFamily: CommonStrings.sfProFont),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              SizedBox(
                                height: 32.h,
                              ),
                              AppTextWidget(
                                  textAlign: TextAlign.start,
                                  text: StringConstants.strName,
                                  style: Theme.of(context)
                                      .textTheme
                                      .displayLarge!
                                      .copyWith(
                                          color: Colors.black,
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w600,
                                          fontFamily: CommonStrings.abFont)),
                              CommonTextFieldWidget(
                                fillColor:
                                    lightColorPalette.loginEditBackgroundColor,
                                prefixIcon: Icon(
                                  Icons.person,
                                  color:
                                      lightColorPalette.primarySwatch.shade800,
                                ),
                                keyboardType: TextInputType.name,
                                textInputAction: TextInputAction.next,
                                controller: controller.nameController,
                                textCapitalization: TextCapitalization.words,
                                readOnly: false,
                                showPasswordError: false,
                              ),
                              SizedBox(
                                height: 10.h,
                              ),
                              AppTextWidget(
                                  textAlign: TextAlign.start,
                                  text: StringConstants.strDateOfBirth,
                                  style: Theme.of(context)
                                      .textTheme
                                      .displayLarge!
                                      .copyWith(
                                          color: Colors.black,
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w600,
                                          fontFamily: CommonStrings.abFont)),
                              CommonButtonWithIcon(
                                  bgColor: lightColorPalette
                                      .loginEditBackgroundColor,
                                  prefixIcon: Icon(
                                    Icons.date_range_sharp,
                                    color: lightColorPalette
                                        .primarySwatch.shade800,
                                  ),
                                  textColor: lightColorPalette
                                      .whiteColorPrimary.shade900,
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
                                  borderColor:
                                      lightColorPalette.backgroundBorderColor),
                              SizedBox(
                                height: 10.h,
                              ),
                              AppTextWidget(
                                  textAlign: TextAlign.start,
                                  text: StringConstants.strAddress,
                                  style: Theme.of(context)
                                      .textTheme
                                      .displayLarge!
                                      .copyWith(
                                          color: Colors.black,
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w600,
                                          fontFamily: CommonStrings.abFont)),
                              CommonTextFieldWidget(
                                fillColor:
                                    lightColorPalette.loginEditBackgroundColor,
                                prefixIcon: Icon(
                                  Icons.location_city_sharp,
                                  color:
                                      lightColorPalette.primarySwatch.shade800,
                                ),
                                keyboardType: TextInputType.name,
                                textInputAction: TextInputAction.next,
                                controller: controller.addressController,
                                textCapitalization: TextCapitalization.words,
                                readOnly: false,
                                showPasswordError: false,
                              ),
                              SizedBox(
                                height: 10.h,
                              ),
                              AppTextWidget(
                                  textAlign: TextAlign.start,
                                  text: StringConstants.strCity,
                                  style: Theme.of(context)
                                      .textTheme
                                      .displayLarge!
                                      .copyWith(
                                          color: Colors.black,
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w600,
                                          fontFamily: CommonStrings.abFont)),
                              CommonTextFieldWidget(
                                fillColor:
                                    lightColorPalette.loginEditBackgroundColor,
                                prefixIcon: Icon(
                                  Icons.location_city_sharp,
                                  color:
                                      lightColorPalette.primarySwatch.shade800,
                                ),
                                keyboardType: TextInputType.name,
                                textInputAction: TextInputAction.next,
                                controller: controller.cityController,
                                textCapitalization: TextCapitalization.words,
                                readOnly: false,
                                showPasswordError: false,
                              ),
                              SizedBox(
                                height: 10.h,
                              ),
                              AppTextWidget(
                                  textAlign: TextAlign.start,
                                  text: StringConstants.strState,
                                  style: Theme.of(context)
                                      .textTheme
                                      .displayLarge!
                                      .copyWith(
                                          color: Colors.black,
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w600,
                                          fontFamily: CommonStrings.abFont)),
                              CommonTextFieldWidget(
                                fillColor:
                                    lightColorPalette.loginEditBackgroundColor,
                                prefixIcon: AssetWidget(
                                  asset: Asset(
                                      type: AssetType.png,
                                      path: ImageResource.state_icon),
                                  color:
                                      lightColorPalette.primarySwatch.shade800,
                                ),
                                keyboardType: TextInputType.name,
                                textInputAction: TextInputAction.next,
                                controller: controller.stateController,
                                textCapitalization: TextCapitalization.words,
                                readOnly: false,
                                showPasswordError: false,
                              ),
                              SizedBox(
                                height: 10.h,
                              ),
                              AppTextWidget(
                                  textAlign: TextAlign.left,
                                  text: StringConstants.strQualification,
                                  style: Theme.of(context)
                                      .textTheme
                                      .displayLarge!
                                      .copyWith(
                                          color: Colors.black,
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w600,
                                          fontFamily: CommonStrings.abFont)),
                              CommonTextFieldWidget(
                                fillColor:
                                    lightColorPalette.loginEditBackgroundColor,
                                prefixIcon: AssetWidget(
                                  asset: Asset(
                                      type: AssetType.png,
                                      path: ImageResource.qualification_icon),
                                  color:
                                      lightColorPalette.primarySwatch.shade800,
                                ),
                                keyboardType: TextInputType.name,
                                textInputAction: TextInputAction.next,
                                controller: controller.qualificationController,
                                textCapitalization: TextCapitalization.words,
                                readOnly: false,
                                showPasswordError: false,
                              ),
                              SizedBox(
                                height: 10.h,
                              ),
                              AppTextWidget(
                                  textAlign: TextAlign.start,
                                  text: StringConstants.strGender,
                                  style: Theme.of(context)
                                      .textTheme
                                      .displayLarge!
                                      .copyWith(
                                          color: Colors.black,
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w600,
                                          fontFamily: CommonStrings.abFont)),
                              CommonTextFieldWidget(
                                fillColor:
                                    lightColorPalette.loginEditBackgroundColor,
                                prefixIcon: Icon(
                                  Icons.transgender_sharp,
                                  color:
                                      lightColorPalette.primarySwatch.shade800,
                                ),
                                keyboardType: TextInputType.name,
                                textInputAction: TextInputAction.next,
                                controller: controller.genderController,
                                textCapitalization: TextCapitalization.words,
                                readOnly: false,
                                showPasswordError: false,
                              ),
                              SizedBox(
                                height: 30.h,
                              ),
                              CommonButton(
                                bgColor:
                                    lightColorPalette.secondarySwatch.shade800,
                                btnText: StringConstants.save.tr,
                                minWidth: 1.sw,
                                onPress: () async {
                                  controller.showLoader.value = true;
                                  controller.editProfile(forBooking: true);
                                },
                                minHeight: 42.h,
                                borderDisable: true,
                                borderColor:
                                    lightColorPalette.loginEditBackgroundColor,
                                borderRadius: 20.r,
                                textColor: lightColorPalette
                                    .additionalSwatch1.shade800,
                              ),
                              SizedBox(
                                height: 10.h,
                              ),
                            ],
                          ).paddingSymmetric(horizontal: 16.w),
                        )
                ],
              ),
              CommonLoader(
                isLoading: controller.showLoader.value,
              )
            ],
          )),
    );
  }

  void openPhotoOption() {
    showMyCameraGalleryDialog(
        context: Get.context!,
        onPressedCamera: () async {
          Navigator.pop(Get.context!);
          var image = await getImage(source: ImageSource.camera);
          print("image $image ");
          if (image != null) {
            controller.pickupImage.value = File(image.path);
            print(
                "getCameraImage() ${controller.pickupImage.value.path.toString()} ");
          }
        },
        onPressedGallery: () async {
          Navigator.pop(Get.context!);
          var image = await getImage(source: ImageSource.gallery);
          if (image != null) {
            controller.pickupImage.value = File(image.path);
            print(
                "getGalleryImage() ${controller.pickupImage.value.path.toString()} ");
          }
        },
        onPressedCancel: () {
          Navigator.pop(Get.context!);
        });
  }
}
