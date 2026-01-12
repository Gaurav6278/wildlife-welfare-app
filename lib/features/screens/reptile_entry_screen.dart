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
import '../controller/animalEntryController.dart';
import '../controller/reptileEntryController.dart';
import '../controller/snakeBiteController.dart';
import '../provider/reptile_entry_provider.dart';
import '../../core/common_ui/customIconButton.dart';

class ReptileEntryScreen extends GetView<ReptileEntryController> {
  ReptileEntryScreen({Key? key}) : super(key: key);

  final FocusNode passwordNode = FocusNode();
  ReptileEntryController reptileEntryController = Get.put(
      ReptileEntryController(reptileEntryProvider: ReptileEntryProvider()));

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
            Column(
              children: [
                CommonHomeScreenHeaderWidget(
                  header: StringConstants.strNewReptileRescueEntry,
                  colorShape: lightColorPalette.primarySwatch.shade900,
                ),
                Expanded(
                  child: Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: ListView(
                        children: [
                          AssetWidget(
                            asset: Asset(
                                type: AssetType.png,
                                path: ImageResource.app_logo_color),
                            height: 180.h,
                            width: 250.w,
                          ),
                          SizedBox(height: 10.h),
                          // Name field
                          CommonTextFieldWidget(
                            fillColor:
                                lightColorPalette.loginEditBackgroundColor,
                            hintText: StringConstants.strCallerName,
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
                                text: StringConstants.strPleaseEnterName,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge!
                                    .copyWith(
                                        color: lightColorPalette
                                            .formFieldErrorColor,
                                        fontSize: 15.sp,
                                        fontWeight: FontWeight.w400,
                                        fontFamily: CommonStrings.sfProFont),
                              ),
                            ),
                          ),
                          SizedBox(height: 10.h),
                          // Mobile field
                          CommonTextFieldWidget(
                            maxLength: 10,
                            fillColor:
                                lightColorPalette.loginEditBackgroundColor,
                            hintText: StringConstants.strCallerMobileNo,
                            prefixIcon: AssetWidget(
                              asset: Asset(
                                  type: AssetType.png,
                                  path: ImageResource.caller_mobile),
                            ),
                            onChange: (number) {
                              if (GetUtils.isPhoneNumber(number) &&
                                  number.length == 10) {
                                controller.mobileNoError.value = false;
                              }
                            },
                            keyboardType: TextInputType.number,
                            textInputAction: TextInputAction.next,
                            controller: controller.mobileNoController,
                            textCapitalization: TextCapitalization.none,
                            readOnly: false,
                            showPasswordError: controller.mobileNoError.value,
                          ),
                          Align(
                            alignment: Alignment.centerRight,
                            child: Opacity(
                              opacity: controller.mobileNoError.value ? 1 : 0,
                              child: AppTextWidget(
                                text: controller.mobileNoController.text.isEmpty
                                    ? StringConstants.phoneNumberWarning
                                    : StringConstants.phoneNumberWarning1,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge!
                                    .copyWith(
                                        color: lightColorPalette
                                            .formFieldErrorColor,
                                        fontSize: 15.sp,
                                        fontWeight: FontWeight.w400,
                                        fontFamily: CommonStrings.sfProFont),
                              ),
                            ),
                          ),
                          SizedBox(height: 10.h),
                          // Aadhaar field
                          CommonTextFieldWidget(
                            maxLength: 12,
                            fillColor:
                                lightColorPalette.loginEditBackgroundColor,
                            hintText: StringConstants.strCallerAadharNo,
                            prefixIcon: AssetWidget(
                              asset: Asset(
                                  type: AssetType.png,
                                  path: ImageResource.addhar_img),
                            ),
                            onChange: (number) {
                              if (GetUtils.isNumericOnly(number) &&
                                  number.length <= 12) {
                                controller.aadharNoError.value = false;
                              } else {
                                controller.aadharNoError.value = true;
                              }
                            },
                            keyboardType: TextInputType.number,
                            textInputAction: TextInputAction.next,
                            controller: controller.aadharNoController,
                            textCapitalization: TextCapitalization.none,
                            readOnly: false,
                            showPasswordError: controller.aadharNoError.value,
                          ),
                          Align(
                            alignment: Alignment.centerRight,
                            child: Opacity(
                              opacity: controller.aadharNoError.value ? 1 : 0,
                              child: AppTextWidget(
                                text: controller.aadharNoController.text.isEmpty
                                    ? StringConstants.aadharNumberWarning
                                    : StringConstants.aadharNumberWarning1,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge!
                                    .copyWith(
                                        color: lightColorPalette
                                            .formFieldErrorColor,
                                        fontSize: 15.sp,
                                        fontWeight: FontWeight.w400,
                                        fontFamily: CommonStrings.sfProFont),
                              ),
                            ),
                          ),
                          SizedBox(height: 10.h),
                          // Address field
                          CommonTextFieldWidget(
                            fillColor:
                                lightColorPalette.loginEditBackgroundColor,
                            hintText: StringConstants.strCallerAddress,
                            prefixIcon: AssetWidget(
                              asset: Asset(
                                  type: AssetType.png,
                                  path: ImageResource.address_icon),
                            ),
                            onChange: (address) {
                              controller.addressError.value = false;
                            },
                            keyboardType: TextInputType.name,
                            textInputAction: TextInputAction.next,
                            controller: controller.addressController,
                            textCapitalization: TextCapitalization.sentences,
                            readOnly: false,
                            showPasswordError: controller.addressError.value,
                          ),
                          Align(
                            alignment: Alignment.centerRight,
                            child: Opacity(
                              opacity: controller.addressError.value ? 1 : 0,
                              child: AppTextWidget(
                                text: StringConstants.strAddressWarning,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge!
                                    .copyWith(
                                        color: lightColorPalette
                                            .formFieldErrorColor,
                                        fontSize: 15.sp,
                                        fontWeight: FontWeight.w400,
                                        fontFamily: CommonStrings.sfProFont),
                              ),
                            ),
                          ),
                          SizedBox(height: 10.h),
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
                            textColor:
                                lightColorPalette.whiteColorPrimary.shade900,
                            btnText: controller.selectedState.value.isNotEmpty
                                ? controller.selectedState.value
                                : StringConstants.strState,
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w400,
                            minWidth: 1.sw,
                            minHeight: 48.h,
                            borderRadius: 10.r,
                            borderDisable: false,
                            borderColor:
                                lightColorPalette.backgroundBorderColor,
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
                                  final state = controller.stateList
                                      .firstWhere((e) => e.name == value);
                                  controller.selectedStateId = state.id;
                                  controller.fetchDistricts(state.id);
                                  controller.selectedDistrict.value = "";
                                },
                              );
                            },
                          ),

                          SizedBox(height: 35.h),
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
                            textColor:
                                lightColorPalette.whiteColorPrimary.shade900,
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w400,
                            btnText:
                                controller.selectedDistrict.value.isNotEmpty
                                    ? controller.selectedDistrict.value
                                    : StringConstants.strDistrict,
                            minWidth: 1.sw,
                            minHeight: 48.h,
                            borderRadius: 10.r,
                            borderDisable: false,
                            borderColor:
                                lightColorPalette.backgroundBorderColor,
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

                          SizedBox(height: 35.h),
                          // City field
                          CommonTextFieldWidget(
                            fillColor:
                                lightColorPalette.loginEditBackgroundColor,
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
                          SizedBox(height: 35.h),
                          // Rescued Reptile Type dropdown
                          CommonButtonWithIcon(
                              bgColor:
                                  lightColorPalette.loginEditBackgroundColor,
                              suffixIcon: AssetWidget(
                                asset: Asset(
                                    type: AssetType.svg,
                                    path: ImageResource.drop_down),
                              ),
                              prefixIcon: AssetWidget(
                                asset: Asset(
                                    type: AssetType.png,
                                    path: ImageResource.rescue_type),
                              ),
                              textColor:
                                  lightColorPalette.whiteColorPrimary.shade900,
                              btnText:
                                  controller.typeController.value.isNotEmpty
                                      ? controller.typeController.value
                                      : StringConstants.strRescuedReptileType,
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w400,
                              minWidth: 1.sw,
                              borderRadius: 10.r,
                              onPress: () async {
                                if (controller.reptileList.isEmpty) {
                                  controller.getReptileList();
                                } else {
                                  List<String> reptileListWithOther =
                                      List.from(controller.reptileName)
                                        ..add(StringConstants.strOther);
                                  showInputTextAlertDialog(
                                      context: context,
                                      itemList: reptileListWithOther,
                                      error: controller.typeError,
                                      textController: controller.typeController,
                                      onSelected: (selected) {
                                        controller.typeController.value =
                                            selected;
                                        controller.speciesController.value = "";
                                        controller.speciesError.value = false;
                                        controller.selectedSnakeSpeciesName
                                            .value = "";
                                        controller.snakeSpeciesNameError.value =
                                            false;
                                        controller.snakeSpeciesNames.clear();
                                        controller.isSnakeSpeciesOther.value =
                                            false;
                                      });
                                }
                              },
                              minHeight: 42.h,
                              borderDisable: false,
                              borderColor:
                                  lightColorPalette.backgroundBorderColor),
                          Align(
                            alignment: Alignment.centerRight,
                            child: Opacity(
                              opacity: controller.typeError.value ? 1 : 0,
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
                                        fontFamily: CommonStrings.sfProFont),
                              ),
                            ),
                          ),
                          SizedBox(height: 4.h),
                          // RESCUE SPECIES UI
                          if (controller.typeController.value == "Snakes") ...[
                            // Snake Species dropdown
                            CommonButtonWithIcon(
                                bgColor:
                                    lightColorPalette.loginEditBackgroundColor,
                                suffixIcon: AssetWidget(
                                  asset: Asset(
                                      type: AssetType.svg,
                                      path: ImageResource.drop_down),
                                ),
                                prefixIcon: AssetWidget(
                                  asset: Asset(
                                      type: AssetType.png,
                                      path: ImageResource.rescue_type),
                                ),
                                textColor: lightColorPalette
                                    .whiteColorPrimary.shade900,
                                btnText: controller
                                        .speciesController.value.isNotEmpty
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
                                      textController:
                                          controller.speciesController,
                                      error: controller.speciesError,
                                      onSelected: (selected) async {
                                        controller.speciesController.value =
                                            selected;
                                        if (selected.isNotEmpty) {
                                          controller
                                              .fetchAndSetSnakeSpeciesNameList(
                                                  selected);
                                        }
                                      });
                                },
                                minHeight: 42.h,
                                borderDisable: false,
                                borderColor:
                                    lightColorPalette.backgroundBorderColor),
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
                                          fontFamily: CommonStrings.sfProFont),
                                ),
                              ),
                            ),
                            SizedBox(height: 10.h),
                            // Snake Species Name dropdown
                            if (controller
                                .speciesController.value.isNotEmpty) ...[
                              CommonButtonWithIcon(
                                  bgColor: lightColorPalette
                                      .loginEditBackgroundColor,
                                  suffixIcon: AssetWidget(
                                    asset: Asset(
                                        type: AssetType.svg,
                                        path: ImageResource.drop_down),
                                  ),
                                  prefixIcon: AssetWidget(
                                    asset: Asset(
                                        type: AssetType.png,
                                        path: ImageResource.rescue_type),
                                  ),
                                  textColor: lightColorPalette
                                      .whiteColorPrimary.shade900,
                                  btnText: controller.selectedSnakeSpeciesName
                                          .value.isNotEmpty
                                      ? controller
                                          .selectedSnakeSpeciesName.value
                                      : "Select Snake Species Name",
                                  fontSize: 13.sp,
                                  fontWeight: FontWeight.w400,
                                  minWidth: 1.sw,
                                  borderRadius: 10.r,
                                  onPress: () async {
                                    final names = controller.snakeSpeciesNames
                                        .map((e) => e.snakeSpeciesName)
                                        .toList();
                                    names.add("Other");
                                    showInputTextAlertDialog(
                                        context: context,
                                        itemList: names,
                                        error: controller.snakeSpeciesNameError,
                                        textController:
                                            controller.selectedSnakeSpeciesName,
                                        onSelected: (selected) {
                                          controller.selectedSnakeSpeciesName
                                              .value = selected;
                                          controller.isSnakeSpeciesOther.value =
                                              selected == "Other";
                                          controller.snakeSpeciesNameError
                                              .value = false;
                                          if (selected != "Other") {
                                            controller
                                                .snakeSpeciesOtherController
                                                .clear();
                                          }
                                        });
                                  },
                                  minHeight: 42.h,
                                  borderDisable: false,
                                  borderColor:
                                      lightColorPalette.backgroundBorderColor),
                              Align(
                                alignment: Alignment.centerRight,
                                child: Opacity(
                                  opacity:
                                      controller.snakeSpeciesNameError.value
                                          ? 1
                                          : 0,
                                  child: AppTextWidget(
                                    text: "Please select Snake Species Name",
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyLarge!
                                        .copyWith(
                                            color: lightColorPalette
                                                .formFieldErrorColor,
                                            fontSize: 15.sp,
                                            fontWeight: FontWeight.w400,
                                            fontFamily:
                                                CommonStrings.sfProFont),
                                  ),
                                ),
                              ),
                              if (controller.isSnakeSpeciesOther.value) ...[
                                SizedBox(height: 10.h),
                                CommonTextFieldWidget(
                                  fillColor: lightColorPalette
                                      .loginEditBackgroundColor,
                                  hintText: "Enter Snake Species Name",
                                  prefixIcon: AssetWidget(
                                    asset: Asset(
                                        type: AssetType.png,
                                        path: ImageResource.rescue_type),
                                  ),
                                  keyboardType: TextInputType.text,
                                  textInputAction: TextInputAction.next,
                                  controller:
                                      controller.snakeSpeciesOtherController,
                                  textCapitalization: TextCapitalization.words,
                                  readOnly: false,
                                  showPasswordError:
                                      controller.snakeSpeciesNameError.value,
                                ),
                              ],
                            ],
                          ],
                          // If not snakes, show general species input
                          if (controller.typeController.value != "Snakes" &&
                              controller.typeController.value.isNotEmpty) ...[
                            SizedBox(height: 10.h),
                            CommonTextFieldWidget(
                              fillColor:
                                  lightColorPalette.loginEditBackgroundColor,
                              hintText: StringConstants.strSpecies,
                              prefixIcon: AssetWidget(
                                asset: Asset(
                                    type: AssetType.png,
                                    path: ImageResource.rescue_type),
                              ),
                              onChange: (species) {
                                controller.speciesTextError.value = false;
                              },
                              keyboardType: TextInputType.text,
                              textInputAction: TextInputAction.next,
                              controller: controller.speciesTextController,
                              textCapitalization: TextCapitalization.words,
                              readOnly: false,
                              showPasswordError:
                                  controller.speciesTextError.value,
                            ),
                            Align(
                              alignment: Alignment.centerRight,
                              child: Opacity(
                                opacity:
                                    controller.speciesTextError.value ? 1 : 0,
                                child: AppTextWidget(
                                  text: StringConstants.strPleaseEnterSpecies,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyLarge!
                                      .copyWith(
                                          color: lightColorPalette
                                              .formFieldErrorColor,
                                          fontSize: 15.sp,
                                          fontWeight: FontWeight.w400,
                                          fontFamily: CommonStrings.sfProFont),
                                ),
                              ),
                            ),
                          ],
                          SizedBox(height: 10.h),
                          // Condition dropdown
                          CommonButtonWithIcon(
                              bgColor:
                                  lightColorPalette.loginEditBackgroundColor,
                              suffixIcon: AssetWidget(
                                asset: Asset(
                                    type: AssetType.svg,
                                    path: ImageResource.drop_down),
                              ),
                              prefixIcon: AssetWidget(
                                asset: Asset(
                                    type: AssetType.png,
                                    path: ImageResource.condition_icon),
                              ),
                              textColor:
                                  lightColorPalette.whiteColorPrimary.shade900,
                              btnText: controller
                                      .conditionController.value.isNotEmpty
                                  ? controller.conditionController.value
                                  : StringConstants.strRescuedReptileCondition,
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w400,
                              minWidth: 1.sw,
                              borderRadius: 10.r,
                              onPress: () async {
                                showInputTextAlertDialog(
                                  context: context,
                                  itemList: itemAnimalCondition,
                                  textController:
                                      controller.conditionController,
                                  error: controller.conditionError,
                                );
                              },
                              minHeight: 42.h,
                              borderDisable: false,
                              borderColor:
                                  lightColorPalette.backgroundBorderColor),
                          Align(
                            alignment: Alignment.centerRight,
                            child: Opacity(
                              opacity: controller.conditionError.value ? 1 : 0,
                              child: AppTextWidget(
                                text: StringConstants.strSelectAnimalCondition,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge!
                                    .copyWith(
                                        color: lightColorPalette
                                            .formFieldErrorColor,
                                        fontSize: 15.sp,
                                        fontWeight: FontWeight.w400,
                                        fontFamily: CommonStrings.sfProFont),
                              ),
                            ),
                          ),
                          if (controller.conditionController.value ==
                                  StringConstants.strInjured ||
                              controller.conditionController.value ==
                                  StringConstants.strDead) ...[
                            SizedBox(height: 10.h),
                            CommonTextFieldWidget(
                              fillColor:
                                  lightColorPalette.loginEditBackgroundColor,
                              hintText: StringConstants.strDescription,
                              prefixIcon: AssetWidget(
                                asset: Asset(
                                    type: AssetType.png,
                                    path: ImageResource.description_icon),
                              ),
                              keyboardType: TextInputType.name,
                              textInputAction: TextInputAction.next,
                              controller: controller.descriptionController,
                              textCapitalization: TextCapitalization.none,
                              readOnly: false,
                              onChange: (description) {
                                controller.descriptionError.value = false;
                              },
                              showPasswordError:
                                  controller.descriptionError.value,
                            ),
                            Align(
                              alignment: Alignment.centerRight,
                              child: Opacity(
                                opacity:
                                    controller.descriptionError.value ? 1 : 0,
                                child: AppTextWidget(
                                  text:
                                      StringConstants.strPleaseEnterDescription,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyLarge!
                                      .copyWith(
                                          color: lightColorPalette
                                              .formFieldErrorColor,
                                          fontSize: 15.sp,
                                          fontWeight: FontWeight.w400,
                                          fontFamily: CommonStrings.sfProFont),
                                ),
                              ),
                            ),
                          ],
                          SizedBox(height: 10.h),
                          // Charge field
                          CommonTextFieldWidget(
                            fillColor:
                                lightColorPalette.loginEditBackgroundColor,
                            hintText: StringConstants.strCharge,
                            prefixIcon: AssetWidget(
                              asset: Asset(
                                  type: AssetType.png,
                                  path: ImageResource.charge_icon),
                            ),
                            onChange: (number) {
                              if (GetUtils.isNumericOnly(number)) {
                                controller.chargeError.value = false;
                              }
                            },
                            keyboardType: TextInputType.number,
                            textInputAction: TextInputAction.next,
                            controller: controller.chargeController,
                            textCapitalization: TextCapitalization.none,
                            readOnly: false,
                            showPasswordError: controller.chargeError.value,
                          ),
                          Align(
                            alignment: Alignment.centerRight,
                            child: Opacity(
                              opacity: controller.chargeError.value ? 1 : 0,
                              child: AppTextWidget(
                                text: StringConstants.strPleaseEnterCharge,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge!
                                    .copyWith(
                                        color: lightColorPalette
                                            .formFieldErrorColor,
                                        fontSize: 15.sp,
                                        fontWeight: FontWeight.w400,
                                        fontFamily: CommonStrings.sfProFont),
                              ),
                            ),
                          ),
                          SizedBox(height: 10.h),
                          // Image upload
                          CommonButtonWithIcon(
                              bgColor:
                                  lightColorPalette.loginEditBackgroundColor,
                              suffixIcon: Icon(
                                Icons.backup,
                                color: lightColorPalette
                                    .whiteColorPrimary.shade900,
                              ),
                              prefixIcon: Icon(
                                Icons.camera_alt_outlined,
                                color: lightColorPalette
                                    .whiteColorPrimary.shade900,
                              ),
                              textColor:
                                  lightColorPalette.whiteColorPrimary.shade900,
                              btnText:
                                  controller.imgController.value.path.isEmpty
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
                              borderColor:
                                  lightColorPalette.backgroundBorderColor),
                          Align(
                            alignment: Alignment.centerRight,
                            child: Opacity(
                              opacity: controller.animalImgError.value ? 1 : 0,
                              child: AppTextWidget(
                                text:
                                    controller.imgController.value.path.isEmpty
                                        ? StringConstants.uploadPhotoWarning
                                        : StringConstants.uploadPhotoWarning1,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge!
                                    .copyWith(
                                        color: lightColorPalette
                                            .formFieldErrorColor,
                                        fontSize: 15.sp,
                                        fontWeight: FontWeight.w400,
                                        fontFamily: CommonStrings.sfProFont),
                              ),
                            ),
                          ),
                          SizedBox(height: 10.h),
                          // Buttons Row (Fetch Details, Submit)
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
                                    Get.toNamed(Routes.FetchReptileList);
                                  },
                                  minHeight: 38.h,
                                  borderDisable: false,
                                  borderColor: lightColorPalette
                                      .loginEditBackgroundColor,
                                ),
                              ),
                              SizedBox(width: 10.w),
                              Expanded(
                                flex: 1,
                                child: CommonButton(
                                  bgColor: lightColorPalette
                                      .loginEditBackgroundColor,
                                  textColor: lightColorPalette
                                      .whiteColorPrimary.shade900,
                                  btnText: StringConstants.strSubmit,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w400,
                                  minWidth: 1.sw,
                                  borderRadius: 10.r,
                                  onPress: () {
                                    controller.insertReptileEntry();
                                  },
                                  minHeight: 38.h,
                                  borderDisable: false,
                                  borderColor: lightColorPalette
                                      .loginEditBackgroundColor,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 20.h),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        );
      }),
    );
    widgets.add(scaffoldWidget);
    widgets.add(Obx(() => controller.showLoader.value
        ? Container(
            alignment: Alignment.center,
            child: CommonLoader(isLoading: controller.showLoader.value),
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
            controller.animalImgError.value = false;
            print(
                "getCameraImage() ${fileController.value.path.toString()} ${fileController.value.path.length}bytes");
          }
        },
        onPressedGallery: () async {
          Navigator.pop(Get.context!);
          var image = await getImage(source: ImageSource.gallery);
          if (image != null) {
            fileController.value = File(image.path);
            controller.animalImgError.value = false;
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
