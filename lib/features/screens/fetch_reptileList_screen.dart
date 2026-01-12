import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wildlife_welfare/core/common_ui/dialer_helper.dart';
import 'package:wildlife_welfare/core/common_ui/local_storage.dart';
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
import '../controller/fetch_reptileList_controller.dart';
import '../provider/animal_list_provider.dart';
import '../screens/forest_panchnama_screen.dart';
import '../screens/reptile_detail_screen.dart';

class FetchReptileListScreen extends GetView<FetchReptileListController> {
  FetchReptileListScreen({Key? key}) : super(key: key);
  final colorGreen = const Color(0xFF33825A);
  final FocusNode passwordNode = FocusNode();
  final TextEditingController callerNameController = TextEditingController();
  final TextEditingController snakeSpeciesController = TextEditingController();
  final TextEditingController dateController = TextEditingController();

  final RxnInt selectedMonth = RxnInt();
  final RxnInt selectedYear = RxnInt();

  @override
  Widget build(BuildContext context) {
    final bgGreen = Color(0xFF33825A); // RGB(51,130,90)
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
    return Scaffold(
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
            Column(
              children: [
                CommonHomeScreenHeaderWidget(
                  header: StringConstants.strReptileRescue,
                  colorShape: lightColorPalette.primarySwatch.shade900,
                ),
                controller.networkController.connectionStatus.value == 0
                    ? const NoInternetConnectionScreen()
                    : Expanded(
                        child: Center(
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20.w),
                            child: Column(
                              children: [
                                AssetWidget(
                                  asset: Asset(
                                      type: AssetType.png,
                                      path: ImageResource.app_logo_color),
                                  height: 100.h,
                                  width: 164.w,
                                ),
                                ExpansionTile(
                                  collapsedBackgroundColor:
                                      const Color.fromARGB(255, 208, 208, 133),
                                  backgroundColor:
                                      const Color.fromARGB(255, 208, 208, 133),
                                  iconColor: bgGreen,
                                  collapsedIconColor: bgGreen,
                                  textColor: bgGreen,
                                  collapsedTextColor: bgGreen,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8.r)),
                                  collapsedShape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8.r)),
                                  title: AppTextWidget(
                                    text: 'Filters',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyLarge!
                                        .copyWith(
                                          fontSize: 14.sp,
                                          color: bgGreen,
                                          fontWeight: FontWeight.w600,
                                          fontFamily: CommonStrings.sfProFont,
                                        ),
                                  ),
                                  children: [
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                          vertical: 8.h, horizontal: 10.w),
                                      margin: EdgeInsets.only(bottom: 8.h),
                                      decoration: BoxDecoration(
                                        color: const Color.fromARGB(
                                            255, 208, 208, 133),
                                        borderRadius:
                                            BorderRadius.circular(8.r),
                                      ),
                                      child: Column(
                                        children: [
                                          Row(
                                            children: [
                                              Expanded(
                                                child: TextField(
                                                  controller:
                                                      callerNameController,
                                                  decoration: InputDecoration(
                                                    labelText: 'Caller Name',
                                                    labelStyle: TextStyle(
                                                        color: bgGreen,
                                                        fontSize: 12.sp),
                                                    fillColor: Colors.white,
                                                    filled: true,
                                                    border: OutlineInputBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.r),
                                                      borderSide: BorderSide(
                                                          color: bgGreen),
                                                    ),
                                                    contentPadding:
                                                        EdgeInsets.symmetric(
                                                            vertical: 8.h,
                                                            horizontal: 10.w),
                                                  ),
                                                  style: TextStyle(
                                                      color: bgGreen,
                                                      fontSize: 12.sp),
                                                  onChanged: (value) {
                                                    controller.filterCallerName
                                                        .value = value;
                                                  },
                                                ),
                                              ),
                                              SizedBox(width: 10.w),
                                              Expanded(
                                                child: TextField(
                                                  controller:
                                                      snakeSpeciesController,
                                                  decoration: InputDecoration(
                                                    labelText: 'Snake Species',
                                                    labelStyle: TextStyle(
                                                        color: bgGreen,
                                                        fontSize: 12.sp),
                                                    fillColor: Colors.white,
                                                    filled: true,
                                                    border: OutlineInputBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.r),
                                                      borderSide: BorderSide(
                                                          color: bgGreen),
                                                    ),
                                                    contentPadding:
                                                        EdgeInsets.symmetric(
                                                            vertical: 8.h,
                                                            horizontal: 10.w),
                                                  ),
                                                  style: TextStyle(
                                                      color: bgGreen,
                                                      fontSize: 12.sp),
                                                  onChanged: (value) {
                                                    controller
                                                        .filterSnakeSpecies
                                                        .value = value;
                                                  },
                                                ),
                                              ),
                                            ],
                                          ).paddingOnly(bottom: 8.h),
                                          Obx(() {
                                            final isDateSelected =
                                                dateController.text.isNotEmpty;
                                            return Column(
                                              children: [
                                                TextField(
                                                  controller: dateController,
                                                  readOnly: true,
                                                  enabled:
                                                      !(selectedMonth.value !=
                                                              null ||
                                                          selectedYear.value !=
                                                              null),
                                                  decoration: InputDecoration(
                                                    labelText: 'Select Date',
                                                    labelStyle: TextStyle(
                                                        color: bgGreen,
                                                        fontSize: 12.sp),
                                                    fillColor: Colors.white,
                                                    filled: true,
                                                    border: OutlineInputBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.r),
                                                      borderSide: BorderSide(
                                                          color: bgGreen),
                                                    ),
                                                    contentPadding:
                                                        EdgeInsets.symmetric(
                                                            vertical: 8.h,
                                                            horizontal: 10.w),
                                                    suffixIcon: Icon(
                                                        Icons.calendar_today,
                                                        color: bgGreen,
                                                        size: 16.sp),
                                                  ),
                                                  style: TextStyle(
                                                      color: bgGreen,
                                                      fontSize: 12.sp),
                                                  onTap: () async {
                                                    if (selectedMonth.value !=
                                                            null ||
                                                        selectedYear.value !=
                                                            null) return;
                                                    DateTime? pickedDate =
                                                        await showDatePicker(
                                                      context: context,
                                                      initialDate:
                                                          DateTime.now(),
                                                      firstDate: DateTime(2000),
                                                      lastDate: DateTime(2100),
                                                    );
                                                    if (pickedDate == null)
                                                      return;

                                                    String formattedDate =
                                                        "${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')} 00:00:00";
                                                    dateController.text =
                                                        getLocalDateString(
                                                            dateTime:
                                                                formattedDate);
                                                    controller.filterUpdatedDate
                                                        .value = pickedDate;
                                                    selectedMonth.value = null;
                                                    selectedYear.value = null;
                                                    controller.filterMonth
                                                        .value = null;
                                                    controller.filterYear
                                                        .value = null;
                                                    controller.applyFilters();
                                                  },
                                                ).paddingOnly(bottom: 8.h),
                                                Row(
                                                  children: [
                                                    Expanded(
                                                      child:
                                                          DropdownButtonFormField<
                                                              int>(
                                                        value:
                                                            selectedMonth.value,
                                                        decoration:
                                                            InputDecoration(
                                                          labelText:
                                                              'Select Month',
                                                          labelStyle: TextStyle(
                                                              color: bgGreen,
                                                              fontSize: 12.sp),
                                                          fillColor:
                                                              Colors.white,
                                                          filled: true,
                                                          border:
                                                              OutlineInputBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8.r),
                                                            borderSide:
                                                                BorderSide(
                                                                    color:
                                                                        bgGreen),
                                                          ),
                                                        ),
                                                        dropdownColor:
                                                            Colors.white,
                                                        style: TextStyle(
                                                            color: bgGreen,
                                                            fontSize: 12.sp),
                                                        iconEnabledColor:
                                                            bgGreen,
                                                        items: List.generate(12,
                                                            (index) {
                                                          return DropdownMenuItem(
                                                            value: index + 1,
                                                            child: Text(
                                                              monthNames[index],
                                                              style: TextStyle(
                                                                  color:
                                                                      bgGreen,
                                                                  fontSize:
                                                                      12.sp),
                                                            ),
                                                          );
                                                        }),
                                                        onChanged:
                                                            isDateSelected
                                                                ? null
                                                                : (value) {
                                                                    selectedMonth
                                                                            .value =
                                                                        value;
                                                                    if (value !=
                                                                        null) {
                                                                      dateController
                                                                          .clear();
                                                                      controller
                                                                          .filterUpdatedDate
                                                                          .value = null;
                                                                    }
                                                                  },
                                                      ),
                                                    ),
                                                    SizedBox(width: 10.w),
                                                    Expanded(
                                                      child:
                                                          DropdownButtonFormField<
                                                              int>(
                                                        value:
                                                            selectedYear.value,
                                                        decoration:
                                                            InputDecoration(
                                                          labelText:
                                                              'Select Year',
                                                          labelStyle: TextStyle(
                                                              color: bgGreen,
                                                              fontSize: 12.sp),
                                                          fillColor:
                                                              Colors.white,
                                                          filled: true,
                                                          border:
                                                              OutlineInputBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8.r),
                                                            borderSide:
                                                                BorderSide(
                                                                    color:
                                                                        bgGreen),
                                                          ),
                                                        ),
                                                        dropdownColor:
                                                            Colors.white,
                                                        style: TextStyle(
                                                            color: bgGreen,
                                                            fontSize: 12.sp),
                                                        iconEnabledColor:
                                                            bgGreen,
                                                        items: controller
                                                            .availableYears
                                                            .map((year) {
                                                          return DropdownMenuItem(
                                                            value: year,
                                                            child: Text(
                                                                year.toString(),
                                                                style: TextStyle(
                                                                    color:
                                                                        bgGreen,
                                                                    fontSize:
                                                                        12.sp)),
                                                          );
                                                        }).toList(),
                                                        onChanged:
                                                            isDateSelected
                                                                ? null
                                                                : (value) {
                                                                    selectedYear
                                                                            .value =
                                                                        value;
                                                                    if (value !=
                                                                            null &&
                                                                        selectedMonth.value !=
                                                                            null) {
                                                                      dateController
                                                                          .clear();
                                                                      controller
                                                                          .filterUpdatedDate
                                                                          .value = null;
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
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                            children: [
                                              ElevatedButton(
                                                onPressed: () {
                                                  if (selectedMonth.value !=
                                                          null &&
                                                      selectedYear.value !=
                                                          null) {
                                                    controller
                                                        .applyFiltersWithMonthYear(
                                                      month:
                                                          selectedMonth.value,
                                                      year: selectedYear.value,
                                                    );
                                                  } else if (controller
                                                          .filterUpdatedDate
                                                          .value !=
                                                      null) {
                                                    controller.applyFilters();
                                                  } else {
                                                    controller.applyFilters();
                                                  }
                                                },
                                                style: ElevatedButton.styleFrom(
                                                  backgroundColor: bgGreen,
                                                  foregroundColor: Colors.white,
                                                  shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.r)),
                                                  padding: EdgeInsets.symmetric(
                                                      vertical: 6.h,
                                                      horizontal: 12.w),
                                                ),
                                                child: AppTextWidget(
                                                  text: 'Apply',
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 12.sp,
                                                    fontFamily:
                                                        CommonStrings.sfProFont,
                                                  ),
                                                ),
                                              ),
                                              ElevatedButton(
                                                onPressed: () {
                                                  callerNameController.clear();
                                                  snakeSpeciesController
                                                      .clear();
                                                  dateController.clear();
                                                  selectedMonth.value = null;
                                                  selectedYear.value = null;
                                                  controller.clearFilters();
                                                },
                                                style: ElevatedButton.styleFrom(
                                                  backgroundColor: bgGreen,
                                                  foregroundColor: Colors.white,
                                                  shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.r)),
                                                  padding: EdgeInsets.symmetric(
                                                      vertical: 6.h,
                                                      horizontal: 12.w),
                                                ),
                                                child: AppTextWidget(
                                                  text: 'Clear',
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 12.sp,
                                                    fontFamily:
                                                        CommonStrings.sfProFont,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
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
                                      backgroundColor: bgGreen,
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(8.r),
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
                                Expanded(child: _reptileListWidget()),
                              ],
                            ),
                          ),
                        ),
                      ),
              ],
            )
          ],
        );
      }),
    );
  }

  _reptileListWidget() {
    return (controller.showLoader.value)
        ? loadCardListShimmer(controller.showLoader.value)
        : (controller.filteredAnimalList.isNotEmpty)
            ? RefreshIndicator(
                triggerMode: RefreshIndicatorTriggerMode.anywhere,
                onRefresh: () async {
                  controller.onRefresh();
                },
                child: ListView.builder(
                    padding: EdgeInsets.only(top: 13.h),
                    controller: controller.listController,
                    itemCount: controller.filteredAnimalList.length,
                    physics: const AlwaysScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return _reptileItemView(index: index);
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
                          image: ImageResource.no_booking_found),
                    ),
                  ],
                ),
              );
  }

  Widget _reptileItemView({required int index}) {
    var reptileListData = controller.filteredAnimalList[index];

    return GestureDetector(
      onTap: () {
        Get.to(() => ReptileDetailScreen(),
            arguments: {'reptile_data': reptileListData});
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
        child: Row(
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
                                  "${EndPoints.BASE_IMAGE_URL}${reptileListData.reptileImage ?? ""}",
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
                      //           type: AssetType.png,
                      //           path: ImageResource.faded_border),
                      //       height: 75.h,
                      //       width: 79.w,
                      //     ),
                      //   ),
                      // ),
                    ),
                  ],
                ),
              ],
            ),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                    alignment: Alignment.centerRight,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16.r),
                        color: lightColorPalette.backgroundColor,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          AssetWidget(
                            asset: Asset(
                                type: AssetType.svg,
                                path: ImageResource.calender),
                            width: 9.w,
                            height: 11.h,
                          ).paddingOnly(right: 4.h),
                          AppTextWidget(
                            text: getLocalDateString(
                                dateTime: reptileListData.updatedAt ?? ""),
                            style: Theme.of(Get.context!)
                                .textTheme
                                .bodyLarge!
                                .copyWith(
                                  fontSize: 12.sp,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: CommonStrings.sfProFont,
                                ),
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.start,
                          ),
                        ],
                      ).paddingSymmetric(horizontal: 7.w, vertical: 5.h),
                    ),
                  ),
                  AppTextWidget(
                    text: "${reptileListData.callerName}",
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style:
                        Theme.of(Get.context!).textTheme.displayLarge!.copyWith(
                              fontSize: 14.sp,
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                              fontFamily: CommonStrings.sfProFont,
                            ),
                    textAlign: TextAlign.start,
                  ).paddingOnly(bottom: 5.h, right: 16.w),
                  AppTextWidget(
                    text:
                        "${reptileListData.rescuedReptileType.toString()} | ${reptileListData.reptileCondition.toString()}" ??
                            "",
                    overflow: TextOverflow.ellipsis,
                    style:
                        Theme.of(Get.context!).textTheme.displayLarge!.copyWith(
                              fontSize: 12.sp,
                              color: Colors.black,
                              fontWeight: FontWeight.w400,
                              fontFamily: CommonStrings.sfProFont,
                            ),
                    textAlign: TextAlign.start,
                  ).paddingOnly(bottom: 5.h, right: 16.w),
                  AppTextWidget(
                    text: "₹ ${reptileListData.charges.toString()}" ?? "",
                    overflow: TextOverflow.ellipsis,
                    style:
                        Theme.of(Get.context!).textTheme.displayLarge!.copyWith(
                              fontSize: 14.sp,
                              color: Colors.black,
                              fontWeight: FontWeight.w400,
                              fontFamily: CommonStrings.sfProFont,
                            ),
                    textAlign: TextAlign.start,
                  ).paddingOnly(bottom: 5.h, right: 16.w),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          Get.to(() => ForestPanchnamaScreen(), arguments: {
                            'panchnama_for': 'snake',
                            'snake_id': reptileListData.id,
                            'animal_id': null,
                          });
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF33825A),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8.r)),
                          padding: EdgeInsets.symmetric(
                              vertical: 6.h, horizontal: 12.w),
                        ),
                        child: AppTextWidget(
                          text: '+ Panchnama',
                          style: TextStyle(
                            color: lightColorPalette.whiteColorPrimary.shade900,
                            fontSize: 12.sp,
                            fontFamily: CommonStrings.sfProFont,
                          ),
                        ),
                      ),
                    ],
                  ).paddingOnly(top: 8.h, right: 5.h),
                ],
              ).paddingOnly(left: 20.w),
            ),
          ],
        ),
      )
          .paddingOnly(left: 7.w, bottom: 7.h)
          .paddingOnly(left: 5.w, right: 5.w, bottom: 16.w),
    );
  }
}
