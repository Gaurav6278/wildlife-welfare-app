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
import '../../core/fixtures/routes.dart';
import '../../core/utils/image_resources.dart';
import '../../core/utils/string_constants.dart';
import '../controller/forestPanchnamaController.dart';
import '../provider/forest_panchnama_provider.dart';

class ForestPanchnamaScreen extends GetView<ForestPanchnamaController> {
  ForestPanchnamaScreen({Key? key}) : super(key: key);

  final FocusNode passwordNode = FocusNode();

  // Retrieve arguments here
  final arguments = Get.arguments ?? {};
  final String? panchnamaFor = Get.arguments?['panchnama_for'] as String?;
  final String? snakeId = Get.arguments?['snake_id']?.toString();
  final String? animalId = Get.arguments?['animal_id']?.toString();

  // Pass to controller on init
  late final ForestPanchnamaController controller = Get.put(
    ForestPanchnamaController(
      forestPanchnamaProvider: ForestPanchnamaProvider(),
      panchnamaFor: panchnamaFor,
      snakeId: snakeId,
      animalId: animalId,
    ),
  );
  @override
  Widget build(BuildContext context) {
    List<Widget> widgets = [];
    var scaffoldWidget = Scaffold(
      body: Obx(() {
        return Stack(
          children: [
            Container(
              height: 1.sh,
              width: 1.sw,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color.fromRGBO(255, 255, 255, 0), // Transparent white
                    Color.fromARGB(255, 223, 233, 131), // Light greenish-yellow
                  ],
                  stops: [0.0, 0.5], // Smooth transition over 50% of the height
                ),
              ),
            ),
            Column(children: [
              CommonHomeScreenHeaderWidget(
                  header: StringConstants.strForestPanchnama,
                  colorShape: lightColorPalette.primarySwatch.shade900),
              Expanded(
                child: Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: ListView(children: [
                      AssetWidget(
                        asset: Asset(
                            type: AssetType.png,
                            path: ImageResource.app_logo_color),
                        height: 180.h,
                        width: 250.w,
                      ),
                      CommonTextFieldWidget(
                        fillColor: lightColorPalette.loginEditBackgroundColor,
                        hintText: StringConstants.strRescurerName,
                        prefixIcon: AssetWidget(
                          asset: Asset(
                              type: AssetType.png,
                              path: ImageResource.profile_icon),
                        ),
                        onChange: (name) {
                          controller.nameError.value = false;
                        },
                        keyboardType: TextInputType.text,
                        textInputAction: TextInputAction.next,
                        controller: controller.nameController,
                        textCapitalization: TextCapitalization.words,
                        readOnly: false,
                        //  node: controller.numberNode,
                        showPasswordError: controller.nameError.value,
                      ),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Opacity(
                          opacity: controller.nameError.value == true ? 1 : 0,
                          child: AppTextWidget(
                              text: StringConstants.strRescurerNameWaring,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge!
                                  .copyWith(
                                      color:
                                          lightColorPalette.formFieldErrorColor,
                                      fontSize: 15.sp,
                                      fontWeight: FontWeight.w400,
                                      fontFamily: CommonStrings.sfProFont)),
                        ),
                      ),
                      SizedBox(
                        height: 5.h,
                      ),
                      CommonTextFieldWidget(
                        fillColor: lightColorPalette.loginEditBackgroundColor,
                        hintText: StringConstants.strForestDepartmentName,
                        prefixIcon: AssetWidget(
                          asset: Asset(
                              type: AssetType.png,
                              path: ImageResource.addhar_img),
                        ),
                        onChange: (departName) {
                          controller.departmentError.value = false;
                        },
                        keyboardType: TextInputType.text,
                        textInputAction: TextInputAction.next,
                        controller: controller.departmentController,
                        textCapitalization: TextCapitalization.words,
                        readOnly: false,
                        // node: controller.numberNode,
                        showPasswordError: controller.departmentError.value,
                      ),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Opacity(
                          opacity:
                              controller.departmentError.value == true ? 1 : 0,
                          child: AppTextWidget(
                              text: StringConstants
                                  .strForestDepartmentNameWarning,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge!
                                  .copyWith(
                                      color:
                                          lightColorPalette.formFieldErrorColor,
                                      fontSize: 15.sp,
                                      fontWeight: FontWeight.w400,
                                      fontFamily: CommonStrings.sfProFont)),
                        ),
                      ),
                      SizedBox(height: 5.h),
                      CommonButtonWithIcon(
                          bgColor: lightColorPalette.loginEditBackgroundColor,
                          prefixIcon: Icon(
                            Icons.date_range_sharp,
                            color: lightColorPalette.whiteColorPrimary.shade900,
                          ),
                          textColor:
                              lightColorPalette.whiteColorPrimary.shade900,
                          btnText: controller.dateController.value.isNotEmpty
                              ? controller.dateController.value
                              : StringConstants.strDate,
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
                          opacity: controller.dateError.value == true ? 1 : 0,
                          child: AppTextWidget(
                              text: StringConstants.strSelectDateWarning,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge!
                                  .copyWith(
                                      color:
                                          lightColorPalette.formFieldErrorColor,
                                      fontSize: 15.sp,
                                      fontWeight: FontWeight.w400,
                                      fontFamily: CommonStrings.sfProFont)),
                        ),
                      ),
                      SizedBox(height: 5.h),
                      CommonTextFieldWidget(
                        fillColor: lightColorPalette.loginEditBackgroundColor,
                        hintText: StringConstants.strLocation,
                        prefixIcon: Icon(
                          Icons.location_on,
                          color: lightColorPalette.whiteColorPrimary.shade900,
                        ),
                        onChange: (address) {
                          controller.locationError.value = false;
                        },
                        keyboardType: TextInputType.text,
                        textInputAction: TextInputAction.next,
                        controller: controller.locationController,
                        textCapitalization: TextCapitalization.sentences,
                        readOnly: false,
                        // node: controller.numberNode,
                        showPasswordError: controller.locationError.value,
                      ),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Opacity(
                          opacity:
                              controller.locationError.value == true ? 1 : 0,
                          child: AppTextWidget(
                              text: StringConstants.strAddressWarning,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge!
                                  .copyWith(
                                      color:
                                          lightColorPalette.formFieldErrorColor,
                                      fontSize: 15.sp,
                                      fontWeight: FontWeight.w400,
                                      fontFamily: CommonStrings.sfProFont)),
                        ),
                      ),
                      SizedBox(height: 5.h),
                      CommonTextFieldWidget(
                        fillColor: lightColorPalette.loginEditBackgroundColor,
                        hintText: StringConstants.strOfficeStaffName,
                        prefixIcon: AssetWidget(
                          asset: Asset(
                              type: AssetType.png,
                              path: ImageResource.officer_icon),
                        ),
                        onChange: (staff) {
                          controller.officerError.value = false;
                        },
                        keyboardType: TextInputType.text,
                        textInputAction: TextInputAction.next,
                        controller: controller.officerController,
                        textCapitalization: TextCapitalization.words,
                        readOnly: false,
                        //  node: controller.numberNode,
                        showPasswordError: controller.officerError.value,
                      ),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Opacity(
                          opacity:
                              controller.officerError.value == true ? 1 : 0,
                          child: AppTextWidget(
                              text: StringConstants.strOfficeStaffNameWarning,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge!
                                  .copyWith(
                                      color:
                                          lightColorPalette.formFieldErrorColor,
                                      fontSize: 15.sp,
                                      fontWeight: FontWeight.w400,
                                      fontFamily: CommonStrings.sfProFont)),
                        ),
                      ),
                      SizedBox(height: 5.h),
                      CommonTextFieldWidget(
                        fillColor: lightColorPalette.loginEditBackgroundColor,
                        hintText: StringConstants.strDescription,
                        prefixIcon: AssetWidget(
                          asset: Asset(
                              type: AssetType.png,
                              path: ImageResource.description_icon),
                        ),
                        keyboardType: TextInputType.text,
                        textInputAction: TextInputAction.next,
                        controller: controller.descriptionController,
                        textCapitalization: TextCapitalization.sentences,
                        readOnly: false,
                        onChange: (name) {
                          controller.descriptionError.value = false;
                        },
                        //  node: controller.numberNode,
                        showPasswordError: controller.descriptionError.value,
                      ),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Opacity(
                          opacity:
                              controller.descriptionError.value == true ? 1 : 0,
                          child: AppTextWidget(
                              text: StringConstants.strDescriptionWarning,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge!
                                  .copyWith(
                                      color:
                                          lightColorPalette.formFieldErrorColor,
                                      fontSize: 15.sp,
                                      fontWeight: FontWeight.w400,
                                      fontFamily: CommonStrings.sfProFont)),
                        ),
                      ),
                      SizedBox(height: 5.h),
                      CommonButtonWithIcon(
                          bgColor: lightColorPalette.loginEditBackgroundColor,
                          suffixIcon: Icon(
                            Icons.backup,
                            color: lightColorPalette.whiteColorPrimary.shade900,
                          ),
                          prefixIcon: Icon(
                            Icons.camera_alt_outlined,
                            color: lightColorPalette.whiteColorPrimary.shade900,
                          ),
                          textColor:
                              lightColorPalette.whiteColorPrimary.shade900,
                          btnText: controller.imgController.value.path.isEmpty
                              ? StringConstants.strUploadPanchnamaPaperhere
                              : controller.imgController.value.path
                                  .split("/")
                                  .last,
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w400,
                          minWidth: 40.w,
                          borderRadius: 10.r,
                          onPress: () async {
                            openPhotoOption(controller.imgController);
                          },
                          minHeight: 42.h,
                          borderDisable: false,
                          borderColor: lightColorPalette.backgroundBorderColor),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Opacity(
                          opacity: controller.imgError.value == true ? 1 : 0,
                          child: AppTextWidget(
                              text: controller.imgController.value.path.isEmpty
                                  ? StringConstants.uploadPhotoWarning
                                  : StringConstants.uploadPhotoWarning1,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge!
                                  .copyWith(
                                      color:
                                          lightColorPalette.formFieldErrorColor,
                                      fontSize: 15.sp,
                                      fontWeight: FontWeight.w400,
                                      fontFamily: CommonStrings.sfProFont)),
                        ),
                      ),
                      SizedBox(height: 20.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            flex: 1,
                            child: CommonButton(
                              bgColor: Color.fromARGB(255, 162, 98, 39),
                              textColor: Colors.white,
                              btnText: StringConstants.strFetchDetails,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w400,
                              minWidth: 1.sw,
                              borderRadius: 10.r,
                              onPress: () {
                                Get.toNamed(Routes.FetchPanchnamaList);
                              },
                              minHeight: 38.h,
                              borderDisable: false,
                              borderColor:
                                  lightColorPalette.loginEditBackgroundColor,
                            ),
                          ),
                          SizedBox(
                            width: 10.w,
                          ),
                          Expanded(
                            flex: 1,
                            child: CommonButton(
                              bgColor:
                                  lightColorPalette.loginEditBackgroundColor,
                              textColor:
                                  lightColorPalette.whiteColorPrimary.shade900,
                              btnText: StringConstants.strSubmit,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w400,
                              minWidth: 1.sw,
                              borderRadius: 10.r,
                              onPress: () {
                                controller.insertForestEntry();
                              },
                              minHeight: 38.h,
                              borderDisable: false,
                              borderColor:
                                  lightColorPalette.loginEditBackgroundColor,
                            ),
                          )
                        ],
                      ),
                    ]),
                  ),
                ),
              ),
            ])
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

  void openPhotoOption(Rx<File> fileController) {
    showMyCameraGalleryDialog(
        context: Get.context!,
        onPressedCamera: () async {
          Navigator.pop(Get.context!);
          var image = await getImage(source: ImageSource.camera);
          print("image $image ");
          if (image != null) {
            fileController.value = File(image.path);
            controller.imgError.value = false;
            print(
                "getCameraImage() ${fileController.value.path.toString()} ${fileController.value.path.length}bytes");
          }
        },
        onPressedGallery: () async {
          Navigator.pop(Get.context!);
          var image = await getImage(source: ImageSource.gallery);
          if (image != null) {
            fileController.value = File(image.path);
            controller.imgError.value = false;
            print(
                "getGalleryImage() ${fileController.value.path.toString()}  ${fileController.value.path.length}bytes");
          }
        },
        onPressedCancel: () {
          Navigator.pop(Get.context!);
        });
  }
}
