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
import '../../core/common_ui/customIconButton.dart';
import '../../core/fixtures/routes.dart';
import '../../core/utils/image_resources.dart';
import '../../core/utils/string_constants.dart';
import '../controller/roadKillsController.dart';
import '../controller/snakeBiteController.dart';
import '../provider/road_kills_provider.dart';

class RoadKillsScreen extends GetView<RoadKillsController> {
  RoadKillsScreen({Key? key}) : super(key: key);

  final FocusNode passwordNode = FocusNode();
  final RoadKillsController roadKillsController =
      Get.put(RoadKillsController(roadKillsProvider: RoadKillsProvider()));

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
                  header: StringConstants.strRoadKillsDetails,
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
                      SizedBox(height: 10.h),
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
                          opacity: controller.nameError.value ? 1 : 0,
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
                      SizedBox(height: 7.h),
                      // State field
                      CommonButtonWithIcon(
                        bgColor: lightColorPalette.loginEditBackgroundColor,
                        suffixIcon: AssetWidget(
                          asset: Asset(
                              type: AssetType.svg,
                              path: ImageResource.drop_down),
                        ),
                        prefixIcon: AssetWidget(
                          asset: Asset(
                              type: AssetType.png,
                              path: ImageResource.address_icon),
                        ),
                        textColor: lightColorPalette.whiteColorPrimary.shade900,
                        btnText: controller.selectedState.value.isNotEmpty
                            ? controller.selectedState.value
                            : StringConstants.strState,
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w400,
                        minWidth: 1.sw,
                        minHeight: 48.h,
                        borderRadius: 10.r,
                        borderDisable: false,
                        borderColor: lightColorPalette.backgroundBorderColor,
                        onPress: () {
                          if (controller.stateList.isEmpty) {
                            showSoftSnack("States not loaded");
                            return;
                          }

                          showInputTextAlertDialog(
                            context: context,
                            itemList: controller.stateList
                                .map((e) => e.name)
                                .toList(),
                            textController: controller.selectedState,
                            onSelected: (value) {
                              final state = controller.stateList.firstWhere(
                                  (element) => element.name == value);
                              controller.selectedStateId = state.id;
                              controller.fetchDistricts(state.id);
                              controller.selectedDistrict.value = "";
                            },
                          );
                        },
                      ),
                      SizedBox(height: 30.h),
                      // District field
                      CommonButtonWithIcon(
                        bgColor: lightColorPalette.loginEditBackgroundColor,
                        suffixIcon: AssetWidget(
                          asset: Asset(
                              type: AssetType.svg,
                              path: ImageResource.drop_down),
                        ),
                        prefixIcon: AssetWidget(
                          asset: Asset(
                              type: AssetType.png,
                              path: ImageResource.address_icon),
                        ),
                        textColor: lightColorPalette.whiteColorPrimary.shade900,
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w400,
                        btnText: controller.selectedDistrict.value.isNotEmpty
                            ? controller.selectedDistrict.value
                            : StringConstants.strDistrict,
                        minWidth: 1.sw,
                        minHeight: 48.h,
                        borderRadius: 10.r,
                        borderDisable: false,
                        borderColor: lightColorPalette.backgroundBorderColor,
                        onPress: () {
                          if (controller.selectedStateId == null) {
                            showSoftSnack("Please select state first");
                            return;
                          }

                          if (controller.districtList.isEmpty) {
                            showSoftSnack("No districts found");
                            return;
                          }

                          showInputTextAlertDialog(
                            context: context,
                            itemList: controller.districtList
                                .map((e) => e.name)
                                .toList(),
                            textController: controller.selectedDistrict,
                          );
                        },
                      ),
                      SizedBox(height: 30.h),
                      // City field
                      CommonTextFieldWidget(
                        fillColor: lightColorPalette.loginEditBackgroundColor,
                        hintText: StringConstants.strCity,
                        prefixIcon: AssetWidget(
                          asset: Asset(
                              type: AssetType.png,
                              path: ImageResource.address_icon),
                        ),
                        keyboardType: TextInputType.name,
                        textInputAction: TextInputAction.next,
                        controller: controller.cityController,
                        textCapitalization: TextCapitalization.words,
                        readOnly: false,
                        showPasswordError: false,
                      ),
                      SizedBox(height: 30.h),
                      CommonButtonWithIcon(
                          bgColor: lightColorPalette.loginEditBackgroundColor,
                          suffixIcon: AssetWidget(
                            asset: Asset(
                                type: AssetType.svg,
                                path: ImageResource.drop_down),
                          ),
                          prefixIcon: AssetWidget(
                              asset: Asset(
                                  type: AssetType.png,
                                  path: ImageResource.condition_icon)),
                          textColor:
                              lightColorPalette.whiteColorPrimary.shade900,
                          btnText: controller.typeController.value.isNotEmpty
                              ? controller.typeController.value
                              : StringConstants.strRescuedAnimalCondition,
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w400,
                          minWidth: 1.sw,
                          borderRadius: 10.r,
                          onPress: () async {
                            showInputTextAlertDialog(
                                context: context,
                                itemList: itemType,
                                textController: controller.typeController,
                                error: controller.typeError);
                          },
                          minHeight: 42.h,
                          borderDisable: false,
                          borderColor: lightColorPalette.backgroundBorderColor),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Opacity(
                          opacity: controller.typeError.value ? 1 : 0,
                          child: AppTextWidget(
                              text: StringConstants.strSelectAnimalCondition,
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
                      SizedBox(height: 8.h),
                      if (controller.typeController.value ==
                          StringConstants.strAnimal)
                        CommonButtonWithIcon(
                            bgColor: lightColorPalette.loginEditBackgroundColor,
                            suffixIcon: AssetWidget(
                              asset: Asset(
                                  type: AssetType.svg,
                                  path: ImageResource.drop_down),
                            ),
                            prefixIcon: AssetWidget(
                                asset: Asset(
                                    type: AssetType.png,
                                    path: ImageResource.rescue_type)),
                            textColor:
                                lightColorPalette.whiteColorPrimary.shade900,
                            btnText:
                                controller.animalTypeController.value.isNotEmpty
                                    ? controller.animalTypeController.value
                                    : StringConstants.strRescuedAnimalType,
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w400,
                            minWidth: 1.sw,
                            borderRadius: 10.r,
                            onPress: () async {
                              if (controller.animalList.isEmpty) {
                                controller.getAnimalList();
                              } else {
                                showInputTextAlertDialog(
                                    context: context,
                                    itemList: controller.animalName,
                                    error: controller.animalError,
                                    textController:
                                        controller.animalTypeController);
                              }
                            },
                            minHeight: 42.h,
                            borderDisable: false,
                            borderColor:
                                lightColorPalette.backgroundBorderColor),
                      if (controller.typeController.value ==
                          StringConstants.strAnimal)
                        Align(
                          alignment: Alignment.centerRight,
                          child: Opacity(
                            opacity: controller.animalError.value ? 1 : 0,
                            child: AppTextWidget(
                                text: StringConstants.strSelectAnimalType,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge!
                                    .copyWith(
                                        color: lightColorPalette
                                            .formFieldErrorColor,
                                        fontSize: 15.sp,
                                        fontWeight: FontWeight.w400,
                                        fontFamily: CommonStrings.sfProFont)),
                          ),
                        ),
                      if (controller.typeController.value ==
                          StringConstants.strAnimal)
                        SizedBox(height: 10.h),
                      if (controller.typeController.value ==
                          StringConstants.strReptile)
                        CommonButtonWithIcon(
                            bgColor: lightColorPalette.loginEditBackgroundColor,
                            suffixIcon: AssetWidget(
                              asset: Asset(
                                  type: AssetType.svg,
                                  path: ImageResource.drop_down),
                            ),
                            prefixIcon: AssetWidget(
                                asset: Asset(
                                    type: AssetType.png,
                                    path: ImageResource.rescue_type)),
                            textColor:
                                lightColorPalette.whiteColorPrimary.shade900,
                            btnText: controller
                                    .reptileTypeController.value.isNotEmpty
                                ? controller.reptileTypeController.value
                                : StringConstants.strRescuedReptileType,
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w400,
                            minWidth: 1.sw,
                            borderRadius: 10.r,
                            onPress: () async {
                              showInputTextAlertDialog(
                                  context: context,
                                  itemList: controller.reptileName,
                                  error: controller.reptileError,
                                  textController:
                                      controller.reptileTypeController);
                            },
                            minHeight: 42.h,
                            borderDisable: false,
                            borderColor:
                                lightColorPalette.backgroundBorderColor),
                      if (controller.typeController.value ==
                          StringConstants.strReptile)
                        Align(
                          alignment: Alignment.centerRight,
                          child: Opacity(
                            opacity: controller.reptileError.value ? 1 : 0,
                            child: AppTextWidget(
                                text: StringConstants.strSelectReptileType,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge!
                                    .copyWith(
                                        color: lightColorPalette
                                            .formFieldErrorColor,
                                        fontSize: 15.sp,
                                        fontWeight: FontWeight.w400,
                                        fontFamily: CommonStrings.sfProFont)),
                          ),
                        ),
                      if (controller.typeController.value ==
                          StringConstants.strReptile)
                        SizedBox(height: 10.h),
                      if (controller.typeController.value ==
                              StringConstants.strReptile &&
                          controller.reptileTypeController.value == "Snakes")
                        CommonButtonWithIcon(
                            bgColor: lightColorPalette.loginEditBackgroundColor,
                            suffixIcon: AssetWidget(
                              asset: Asset(
                                  type: AssetType.svg,
                                  path: ImageResource.drop_down),
                            ),
                            prefixIcon: AssetWidget(
                                asset: Asset(
                                    type: AssetType.png,
                                    path: ImageResource.rescue_type)),
                            textColor:
                                lightColorPalette.whiteColorPrimary.shade900,
                            btnText:
                                controller.speciesController.value.isNotEmpty
                                    ? controller.speciesController.value
                                    : StringConstants.strSnakeSpecies,
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w400,
                            minWidth: 1.sw,
                            borderRadius: 10.r,
                            onPress: () async {
                              showInputTextAlertDialog(
                                  context: context,
                                  itemList: itemReptileSpecies,
                                  textController: controller.speciesController,
                                  error: controller.speciesError);
                            },
                            minHeight: 42.h,
                            borderDisable: false,
                            borderColor:
                                lightColorPalette.backgroundBorderColor),
                      if (controller.typeController.value ==
                              StringConstants.strReptile &&
                          controller.reptileTypeController.value == "Snakes")
                        Align(
                          alignment: Alignment.centerRight,
                          child: Opacity(
                            opacity: controller.speciesError.value ? 1 : 0,
                            child: AppTextWidget(
                                text: StringConstants.strSnakeSpeciesWarning,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge!
                                    .copyWith(
                                        color: lightColorPalette
                                            .formFieldErrorColor,
                                        fontSize: 15.sp,
                                        fontWeight: FontWeight.w400,
                                        fontFamily: CommonStrings.sfProFont)),
                          ),
                        ),
                      if (controller.typeController.value ==
                              StringConstants.strReptile &&
                          controller.reptileTypeController.value == "Snakes")
                        SizedBox(height: 10.h),
                      CommonTextFieldWidget(
                        fillColor: lightColorPalette.loginEditBackgroundColor,
                        hintText: StringConstants.strDescription,
                        prefixIcon: AssetWidget(
                          asset: Asset(
                              type: AssetType.png,
                              path: ImageResource.description_icon),
                        ),
                        onChange: (test) {
                          controller.descriptionError.value = false;
                        },
                        keyboardType: TextInputType.name,
                        textInputAction: TextInputAction.next,
                        controller: controller.descriptionController,
                        textCapitalization: TextCapitalization.sentences,
                        readOnly: false,
                        showPasswordError: controller.descriptionError.value,
                      ),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Opacity(
                          opacity: controller.descriptionError.value ? 1 : 0,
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
                              ? StringConstants.strUploadPhoto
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
                          opacity: controller.imgError.value ? 1 : 0,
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
                      SizedBox(height: 10.h),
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
                                Get.toNamed(Routes.FetchRoadKillsList);
                              },
                              minHeight: 38.h,
                              borderDisable: false,
                              borderColor:
                                  lightColorPalette.loginEditBackgroundColor,
                            ),
                          ),
                          SizedBox(width: 10.w),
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
                                controller.insertRoadKillsEntry();
                              },
                              minHeight: 38.h,
                              borderDisable: false,
                              borderColor:
                                  lightColorPalette.loginEditBackgroundColor,
                            ),
                          )
                        ],
                      ),
                      SizedBox(height: 20.h),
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

  Future<void> showInputTextAlertDialog({
    required BuildContext context,
    required List<String> itemList,
    required RxString textController,
    RxBool? error,
    Function(String)? onSelected,
  }) async {
    if (Get.isDialogOpen == null || Get.isDialogOpen == false) {
      Get.dialog(
        Dialog(
          backgroundColor: lightColorPalette.whiteColorPrimary.shade900,
          child: Padding(
            padding: EdgeInsets.all(8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.topLeft,
                  child: CustomIconButton(
                    icon: AssetWidget(
                      asset: Asset(
                        type: AssetType.svg,
                        path: ImageResource.back_arrow,
                      ),
                      height: 13.h,
                      width: 16.w,
                      color: Colors.black,
                    ),
                    onPressed: () => Get.back(),
                  ),
                ),
                ConstrainedBox(
                  constraints: BoxConstraints(
                    maxHeight: 350.h,
                  ),
                  child: Scrollbar(
                    thumbVisibility: true,
                    radius: Radius.circular(6.r),
                    thickness: 4,
                    child: ListView.separated(
                      shrinkWrap: true,
                      padding: EdgeInsets.symmetric(
                        vertical: 5.h,
                        horizontal: 12.w,
                      ),
                      physics: const BouncingScrollPhysics(),
                      itemCount: itemList.length,
                      separatorBuilder: (_, __) => SizedBox(height: 0.5.h),
                      itemBuilder: (context, index) {
                        return gridviewItemWidget(
                          index: index,
                          itemList: itemList,
                          error: error,
                          textController: textController,
                          onSelected: onSelected,
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }
  }

  Widget gridviewItemWidget({
    required int index,
    required List<String> itemList,
    required RxString textController,
    RxBool? error,
    Function(String)? onSelected,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 1.h),
      child: CommonButton(
        bgColor: const Color(0xFFD9D9D9),
        textColor: Colors.black,
        btnText: itemList[index],
        fontSize: 16.sp,
        fontWeight: FontWeight.w400,
        minWidth: 1.sw,
        borderRadius: 2.r,
        onPress: () async {
          Get.back();
          error?.value = false;
          textController.value = itemList[index];
          if (onSelected != null) {
            onSelected(itemList[index]);
          }
        },
        minHeight: 30.h,
        borderDisable: true,
        borderColor: lightColorPalette.transparentColor,
      ),
    );
  }

  void showSoftSnack(String message) {
    Get.rawSnackbar(
      message: message,
      snackStyle: SnackStyle.FLOATING,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.black.withOpacity(0.85),
      borderRadius: 12,
      margin: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      duration: const Duration(seconds: 2),
      animationDuration: const Duration(milliseconds: 300),
      forwardAnimationCurve: Curves.easeOut,
      reverseAnimationCurve: Curves.easeIn,
      isDismissible: true,
    );
  }
}
