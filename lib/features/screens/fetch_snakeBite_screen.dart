import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:wildlife_welfare/core/common_ui/dialer_helper.dart';
import 'package:wildlife_welfare/core/common_ui/local_storage.dart';
import 'dart:convert';

import '../../core/app/theme/app_color_palette.dart';
import '../../core/common_ui/app_text_view.dart';
import '../../core/common_ui/asset.dart';
import '../../core/common_ui/commonStrings.dart';
import '../../core/common_ui/common_header.dart';
import '../../core/common_ui/common_image_widget.dart';
import '../../core/common_ui/common_widgets.dart';
import '../../core/common_ui/date_picker_helper.dart';
import '../../core/common_ui/loading_card.dart';
import '../../core/network_utility/view/no_internet_connection_screen.dart';
import '../../core/utils/app_end_points.dart';
import '../../core/utils/image_resources.dart';
import '../../core/utils/string_constants.dart';
import '../controller/fetch_snakeBite_controller.dart';
import '../provider/snake_bite_list_provider.dart';
import '../screens/snake_bite_detail_screen.dart';

class FetchSnakeBiteScreen extends GetView<FetchSnakeBiteController> {
  FetchSnakeBiteScreen({Key? key}) : super(key: key);
  final colorGreen = const Color(0xFF33825A);

  final TextEditingController patientNameController = TextEditingController();
  final TextEditingController snakeTypeController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController dischargeDateController = TextEditingController();
  final RxnInt selectedMonth = RxnInt();
  final RxnInt selectedYear = RxnInt();
  FetchSnakeBiteController snakeBiteController = Get.put(
      FetchSnakeBiteController(snakeBiteListProvider: SnakeBiteListProvider()));
  String _getFirstImage(dynamic imageData) {
    if (imageData == null) return "";

    try {
      // Decode JSON list string to List
      List<dynamic> imageList = jsonDecode(imageData.toString());

      // Return first element, making sure it’s a string
      return imageList.isNotEmpty
          ? imageList.first.toString().replaceAll('\\/', '/')
          : "";
    } catch (e) {
      // In case imageData is already a single path string
      String path = imageData
          .toString()
          .replaceAll('[', '')
          .replaceAll(']', '')
          .replaceAll('\\/', '/');
      if (path.contains(',')) {
        path = path.split(',').first;
      }
      return path.trim();
    }
  }

  @override
  Widget build(BuildContext context) {
    const List<String> monthNames = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    List<Widget> widgets = [];
    var scaffoldWidget = Scaffold(
      body: Obx(() {
        return Stack(
          children: [
            AssetWidget(
              asset: Asset(
                  type: AssetType.png, path: ImageResource.main_background),
              height: 1.sh,
              width: 1.sw,
              boxFit: BoxFit.fill,
            ),
            Column(children: [
              CommonHomeScreenHeaderWidget(
                  header: StringConstants.strSnakeBitePatient,
                  colorShape: lightColorPalette.primarySwatch.shade900),
              controller.networkController.connectionStatus.value == 0
                  ? const NoInternetConnectionScreen()
                  : Expanded(
                      child: Center(
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20.w),
                          child: Column(children: [
                            AssetWidget(
                              asset: Asset(
                                  type: AssetType.png,
                                  path: ImageResource.app_logo_color),
                              height: 100.h,
                              width: 164.w,
                            ),
                            _filterWidget(context, monthNames),
                            SizedBox(height: 10.h),
                            Align(
                              alignment: Alignment.centerRight,
                              child: ElevatedButton(
                                onPressed: () {
                                  final role = Prefs.read('user_role');

                                  if (role == "volunteer") {
                                    controller.exportPDF();
                                  } else {
                                    showPermissionDeniedDialog(context);
                                  }
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: colorGreen,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8.r),
                                  ),
                                ),
                                child: AppTextWidget(
                                  text: 'Export PDF',
                                  style: TextStyle(
                                    color: lightColorPalette
                                        .whiteColorPrimary.shade900,
                                    fontSize: 14.sp,
                                    fontFamily: CommonStrings.sfProFont,
                                  ),
                                ),
                              ),
                            ),
                            Expanded(child: _snakeBiteListWidget()),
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

    return Stack(
      children: widgets,
    );
  }

  Widget _filterWidget(BuildContext context, List<String> monthNames) {
    return ExpansionTile(
      title: AppTextWidget(
        text: 'Filters',
        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
              fontSize: 14.sp,
              color: colorGreen,
              fontWeight: FontWeight.w600,
              fontFamily: CommonStrings.sfProFont,
            ),
      ),
      initiallyExpanded: false,
      backgroundColor: const Color.fromARGB(255, 208, 208, 133),
      collapsedBackgroundColor: const Color.fromARGB(255, 208, 208, 133),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.r),
      ),
      collapsedShape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.r),
      ),
      children: [
        Container(
          padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 10.w),
          margin: EdgeInsets.only(bottom: 8.h),
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 208, 208, 133),
            borderRadius: BorderRadius.circular(8.r),
            boxShadow: [
              BoxShadow(
                offset: const Offset(0, 0),
                color:
                    lightColorPalette.primarySwatch.shade600.withOpacity(0.2),
                spreadRadius: 0.2,
                blurRadius: 5,
              ),
            ],
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: patientNameController,
                      decoration: InputDecoration(
                        labelText: 'Patient Name',
                        labelStyle: TextStyle(
                          color: colorGreen,
                          fontSize: 12.sp,
                        ),
                        fillColor: Colors.white,
                        filled: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        contentPadding: EdgeInsets.symmetric(
                            vertical: 8.h, horizontal: 10.w),
                      ),
                      style: TextStyle(
                        color: colorGreen,
                        fontSize: 12.sp,
                      ),
                      onChanged: (value) {
                        controller.filterPatientName.value = value;
                      },
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: TextField(
                      controller: snakeTypeController,
                      decoration: InputDecoration(
                        labelText: 'Snake Type',
                        labelStyle: TextStyle(
                          color: colorGreen,
                          fontSize: 12.sp,
                        ),
                        fillColor: Colors.white,
                        filled: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        contentPadding: EdgeInsets.symmetric(
                            vertical: 8.h, horizontal: 10.w),
                      ),
                      style: TextStyle(
                        color: colorGreen,
                        fontSize: 12.sp,
                      ),
                      onChanged: (value) {
                        controller.filterSnakeType.value = value;
                      },
                    ),
                  ),
                ],
              ).paddingOnly(bottom: 8.h),
              Obx(() {
                final isDateSelected = dateController.text.isNotEmpty ||
                    dischargeDateController.text.isNotEmpty;
                return Column(
                  children: [
                    TextField(
                      controller: dateController,
                      readOnly: true,
                      enabled: !(selectedMonth.value != null ||
                          selectedYear.value != null),
                      decoration: InputDecoration(
                        labelText: 'Admit Date',
                        labelStyle: TextStyle(
                          color: colorGreen,
                          fontSize: 12.sp,
                        ),
                        fillColor: Colors.white,
                        filled: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        contentPadding: EdgeInsets.symmetric(
                            vertical: 8.h, horizontal: 10.w),
                        suffixIcon: Icon(
                          Icons.calendar_today,
                          color: colorGreen,
                          size: 16.sp,
                        ),
                      ),
                      style: TextStyle(
                        color: colorGreen,
                        fontSize: 12.sp,
                      ),
                      onTap: () async {
                        if (selectedMonth.value != null ||
                            selectedYear.value != null) return;
                        DateTime? pickedDate = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime(2000),
                          lastDate: DateTime(2100),
                        );
                        if (pickedDate == null) return;

                        String formattedDate =
                            "${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')} 00:00:00";
                        dateController.text =
                            getLocalDateString(dateTime: formattedDate);
                        controller.filterAdmitDate.value = pickedDate;
                        selectedMonth.value = null;
                        selectedYear.value = null;
                        controller.filterMonth.value = null;
                        controller.filterYear.value = null;
                        controller.applyFilters();
                      },
                    ).paddingOnly(bottom: 8.h),
                    TextField(
                      controller: dischargeDateController,
                      readOnly: true,
                      enabled: !(selectedMonth.value != null ||
                          selectedYear.value != null),
                      decoration: InputDecoration(
                        labelText: 'Discharge Date',
                        labelStyle: TextStyle(
                          color: colorGreen,
                          fontSize: 12.sp,
                        ),
                        fillColor: Colors.white,
                        filled: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        contentPadding: EdgeInsets.symmetric(
                            vertical: 8.h, horizontal: 10.w),
                        suffixIcon: Icon(
                          Icons.calendar_today,
                          color: colorGreen,
                          size: 16.sp,
                        ),
                      ),
                      style: TextStyle(
                        color: colorGreen,
                        fontSize: 12.sp,
                      ),
                      onTap: () async {
                        if (selectedMonth.value != null ||
                            selectedYear.value != null) return;
                        DateTime? pickedDate = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime(2000),
                          lastDate: DateTime(2100),
                        );
                        if (pickedDate == null) return;

                        String formattedDate =
                            "${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')} 00:00:00";
                        dischargeDateController.text =
                            getLocalDateString(dateTime: formattedDate);
                        controller.filterDischargeDate.value = pickedDate;
                        selectedMonth.value = null;
                        selectedYear.value = null;
                        controller.filterMonth.value = null;
                        controller.filterYear.value = null;
                        controller.applyFilters();
                      },
                    ).paddingOnly(bottom: 8.h),
                    Row(
                      children: [
                        Expanded(
                          child: DropdownButtonFormField<int>(
                            value: selectedMonth.value,
                            decoration: InputDecoration(
                              labelText: 'Select Month',
                              labelStyle: TextStyle(
                                color: colorGreen,
                                fontSize: 12.sp,
                              ),
                              fillColor: Colors.white,
                              filled: true,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                            ),
                            dropdownColor:
                                lightColorPalette.whiteColorPrimary.shade900,
                            style: TextStyle(
                              color: colorGreen,
                              fontSize: 12.sp,
                            ),
                            iconEnabledColor: colorGreen,
                            items: List.generate(12, (index) {
                              return DropdownMenuItem(
                                value: index + 1,
                                child: Text(
                                  monthNames[index],
                                  style: TextStyle(
                                    color: colorGreen,
                                    fontSize: 12.sp,
                                  ),
                                ),
                              );
                            }),
                            onChanged: isDateSelected
                                ? null
                                : (value) {
                                    selectedMonth.value = value;
                                    if (value != null) {
                                      dateController.clear();
                                      dischargeDateController.clear();
                                      controller.filterAdmitDate.value = null;
                                      controller.filterDischargeDate.value =
                                          null;
                                    }
                                  },
                          ),
                        ),
                        SizedBox(width: 10.w),
                        Expanded(
                          child: DropdownButtonFormField<int>(
                            value: selectedYear.value,
                            decoration: InputDecoration(
                              labelText: 'Select Year',
                              labelStyle: TextStyle(
                                color: colorGreen,
                                fontSize: 12.sp,
                              ),
                              fillColor: Colors.white,
                              filled: true,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                            ),
                            dropdownColor:
                                lightColorPalette.whiteColorPrimary.shade900,
                            style: TextStyle(
                              color: colorGreen,
                              fontSize: 12.sp,
                            ),
                            iconEnabledColor: colorGreen,
                            items: controller.availableYears.map((year) {
                              return DropdownMenuItem(
                                value: year,
                                child: Text(
                                  year.toString(),
                                  style: TextStyle(
                                    color: colorGreen,
                                    fontSize: 12.sp,
                                  ),
                                ),
                              );
                            }).toList(),
                            onChanged: isDateSelected
                                ? null
                                : (value) {
                                    selectedYear.value = value;
                                    if (value != null &&
                                        selectedMonth.value != null) {
                                      dateController.clear();
                                      dischargeDateController.clear();
                                      controller.filterAdmitDate.value = null;
                                      controller.filterDischargeDate.value =
                                          null;
                                    }
                                  },
                          ),
                        ),
                      ],
                    ).paddingOnly(bottom: 8.h),
                  ],
                );
              }),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      if (selectedMonth.value != null &&
                          selectedYear.value != null) {
                        controller.applyFiltersWithMonthYear(
                          month: selectedMonth.value,
                          year: selectedYear.value,
                        );
                      } else if (controller.filterAdmitDate.value != null ||
                          controller.filterDischargeDate.value != null) {
                        controller.applyFilters();
                      } else {
                        controller.applyFilters();
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colorGreen,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      padding:
                          EdgeInsets.symmetric(vertical: 6.h, horizontal: 12.w),
                    ),
                    child: AppTextWidget(
                      text: 'Apply',
                      style: TextStyle(
                        color: lightColorPalette.whiteColorPrimary.shade900,
                        fontSize: 12.sp,
                        fontFamily: CommonStrings.sfProFont,
                      ),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      patientNameController.clear();
                      snakeTypeController.clear();
                      dateController.clear();
                      dischargeDateController.clear();
                      selectedMonth.value = null;
                      selectedYear.value = null;
                      controller.clearFilters();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colorGreen,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      padding:
                          EdgeInsets.symmetric(vertical: 6.h, horizontal: 12.w),
                    ),
                    child: AppTextWidget(
                      text: 'Clear',
                      style: TextStyle(
                        color: lightColorPalette.whiteColorPrimary.shade900,
                        fontSize: 12.sp,
                        fontFamily: CommonStrings.sfProFont,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    ).paddingOnly(bottom: 8.h);
  }

  _snakeBiteListWidget() {
    return (controller.showLoader.value)
        ? loadCardListShimmer(controller.showLoader.value)
        : (controller.filteredSnakeBiteList.isNotEmpty)
            ? RefreshIndicator(
                triggerMode: RefreshIndicatorTriggerMode.anywhere,
                onRefresh: () async {
                  controller.onRefresh();
                },
                child: ListView.builder(
                    padding: EdgeInsets.only(top: 13.h),
                    controller: controller.listController,
                    itemCount: controller.filteredSnakeBiteList.length,
                    physics: const AlwaysScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return _snakeListItemView(index: index);
                    }),
              )
            : RefreshIndicator(
                triggerMode: RefreshIndicatorTriggerMode.anywhere,
                onRefresh: () async {
                  controller.onRefresh();
                },
                child: ListView(
                  children: [
                    Align(
                        alignment: Alignment.center,
                        child: somethingWentWrongWidget(
                            text: StringConstants.strListNotAvailable.tr,
                            image: ImageResource.no_booking_found)),
                  ],
                ),
              );
  }

  Widget _snakeListItemView({required int index}) {
    var snakeBiteData = controller.filteredSnakeBiteList[index];

    return GestureDetector(
      onTap: () {
        Get.to(() => SnakeBiteDetailScreen(), arguments: {
          'snake_bite_data': snakeBiteData,
        });
      },
      child: Container(
        width: 1.sw,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          color: lightColorPalette.whiteColorPrimary.shade900,
          boxShadow: [
            BoxShadow(
              offset: const Offset(0, 0),
              color: lightColorPalette.primarySwatch.shade600,
              spreadRadius: 0.3,
              blurRadius: 7,
            ),
          ],
          border: Border.all(
            color: lightColorPalette.primarySwatch.shade600,
            width: 0.3,
          ),
        ),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: EdgeInsets.only(
                    left: 8.w,
                    top: 8.h,
                    right: 8.w,
                  ),
                  height: 24.r,
                  width: 24.r,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: colorGreen,
                    shape: BoxShape.circle,
                  ),
                  child: AppTextWidget(
                    text: '${index + 1}',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                      fontFamily: CommonStrings.sfProFont,
                    ),
                  ),
                ),
                Stack(
                  children: [
                    Container(
                      height: 92.h,
                      width: 89.w,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16.r),
                        border: Border.all(
                          color: Color.fromARGB(255, 89, 209, 91),
                          width: 1.2,
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16.r),
                        child: SizedBox(
                          height: 92.h,
                          width: 89.w,
                          child: AssetWidget(
                            asset: Asset(
                              type: AssetType.network,
                              path:
                                  "${EndPoints.BASE_IMAGE_URL}${_getFirstImage(snakeBiteData.patientImage)}",
                            ),
                            height: 92.h,
                            width: 89.w,
                          ),
                        ),
                      ),

                      // Positioned.fill(
                      //   child: Align(
                      //     alignment: Alignment.center,
                      //     child: AssetWidget(
                      //       asset: Asset(
                      //         type: AssetType.png,
                      //         path: ImageResource.faded_border,
                      //       ),
                      //       height: 75.h,
                      //       width: 79.w,
                      //     ),
                      //   ),
                      // ),
                    ),
                  ],
                ),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppTextWidget(
                        text: "${snakeBiteData.patientName}",
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(Get.context!)
                            .textTheme
                            .displayLarge!
                            .copyWith(
                              fontSize: 14.sp,
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                              fontFamily: CommonStrings.sfProFont,
                            ),
                        textAlign: TextAlign.start,
                      ).paddingOnly(bottom: 7.h),
                      AppTextWidget(
                        text:
                            "${snakeBiteData.snakeType.toString()} | ${snakeBiteData.snakeSpecies.toString()}" ??
                                "",
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(Get.context!)
                            .textTheme
                            .displayLarge!
                            .copyWith(
                              fontSize: 12.sp,
                              color: Colors.black,
                              fontWeight: FontWeight.w400,
                              fontFamily: CommonStrings.sfProFont,
                            ),
                        textAlign: TextAlign.start,
                      ).paddingOnly(bottom: 5.h),
                      AppTextWidget(
                        text:
                            "${snakeBiteData.hospitalName.toString()} :- ${snakeBiteData.patientStatus.toString()}",
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(Get.context!)
                            .textTheme
                            .displayLarge!
                            .copyWith(
                              fontSize: 14.sp,
                              color: Colors.black,
                              fontWeight: FontWeight.w400,
                              fontFamily: CommonStrings.sfProFont,
                            ),
                        textAlign: TextAlign.start,
                      ).paddingOnly(bottom: 7.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          AssetWidget(
                            asset: Asset(
                              type: AssetType.svg,
                              path: ImageResource.location,
                            ),
                            width: 9.w,
                            height: 11.h,
                          ).paddingOnly(right: 4.h),
                          Flexible(
                            child: AppTextWidget(
                              maxLines: 2,
                              text: snakeBiteData.patientAddress.toString(),
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(Get.context!)
                                  .textTheme
                                  .bodyLarge!
                                  .copyWith(
                                    fontSize: 12.sp,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w400,
                                    fontFamily: CommonStrings.sfProFont,
                                  ),
                              textAlign: TextAlign.start,
                            ),
                          ),
                        ],
                      ).paddingOnly(bottom: 7.h),
                    ],
                  ).paddingOnly(left: 24.w, right: 3.w),
                ),
              ],
            ).paddingOnly(left: 7.w, right: 16.w, top: 7.h, bottom: 7.h),
            Container(
              height: 70.h,
              width: 1.sw,
              decoration: BoxDecoration(
                color: lightColorPalette.whiteColorPrimary.shade900,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(16.r),
                  bottomRight: Radius.circular(16.r),
                ),
                boxShadow: [
                  BoxShadow(
                    offset: const Offset(0, 0),
                    color: lightColorPalette.primarySwatch.shade600,
                    spreadRadius: 1,
                  ),
                ],
                border: Border(
                  bottom: BorderSide(
                    color: lightColorPalette.primarySwatch.shade600,
                    width: 0.3,
                  ),
                  right: BorderSide(
                    color: lightColorPalette.primarySwatch.shade600,
                    width: 0.3,
                  ),
                  left: BorderSide(
                    color: lightColorPalette.primarySwatch.shade600,
                    width: 0.3,
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  commonDateWidget(
                    date: snakeBiteData.admitDate ?? "",
                    label: StringConstants.strAdmitDate,
                  ),
                  Icon(Icons.arrow_forward_ios, color: Colors.black)
                      .paddingOnly(left: 45.w, right: 45.w),
                  InkWell(
                    onTap: () {
                      if (snakeBiteData.dischargeDate == null ||
                          snakeBiteData.dischargeDate!.isEmpty) {
                        controller.onSelectDischargeDate(
                            admitDate: snakeBiteData.admitDate ?? "",
                            snakeId: snakeBiteData.id);
                      }
                    },
                    child: commonDateWidget(
                      date: snakeBiteData.dischargeDate ?? "",
                      label: StringConstants.strDischargeDate,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ).paddingOnly(left: 5.w, right: 5.w, bottom: 16.w);
  }

  commonDateWidget({required String date, required String label}) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        AppTextWidget(
          text: label,
          style: Theme.of(Get.context!).textTheme.displayLarge!.copyWith(
                fontSize: 12.sp,
                color: Colors.black,
                fontWeight: FontWeight.w400,
                fontFamily: CommonStrings.sfProFont,
              ),
          textAlign: TextAlign.center,
        ),
        SizedBox(
          height: 5.h,
        ),
        (date.isEmpty)
            ? AssetWidget(
                asset: Asset(path: ImageResource.edit, type: AssetType.svg),
              )
            : AppTextWidget(
                text: DateFormat('dd-MM-yyyy')
                    .format(DateFormat('yyyy-MM-dd').parse(date)),
                style: Theme.of(Get.context!).textTheme.displayLarge!.copyWith(
                      fontSize: 12.sp,
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                      fontFamily: CommonStrings.sfProFont,
                    ),
                textAlign: TextAlign.start,
              ),
      ],
    );
  }
}
