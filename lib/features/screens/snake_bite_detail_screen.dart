import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../core/app/theme/app_color_palette.dart';
import '../../core/common_ui/app_text_view.dart';
import '../../core/common_ui/asset.dart';
import '../../core/common_ui/common_header.dart';
import '../../core/common_ui/common_image_widget.dart';
import '../../core/utils/app_end_points.dart';
import '../../core/utils/image_resources.dart';
import '../../core/utils/string_constants.dart';
import '../model/animal_list_model_response.dart';
import '../../core/common_ui/commonStrings.dart';

class SnakeBiteDetailScreen extends StatelessWidget {
  const SnakeBiteDetailScreen({Key? key}) : super(key: key);

  static const Color bgGreen = Color(0xFF33825A);

  // Helper to parse JSON string to List<String>
  List<String> parseImageList(dynamic imageData) {
    if (imageData == null) return [];
    try {
      final List<dynamic> decoded = jsonDecode(imageData.toString());
      return decoded.map((e) => e.toString().replaceAll('\\/', '/')).toList();
    } catch (e) {
      final cleaned = imageData
          .toString()
          .replaceAll('[', '')
          .replaceAll(']', '')
          .replaceAll('\\/', '/');
      if (cleaned.trim().isEmpty) return [];
      return cleaned.split(',').map((s) => s.trim()).toList();
    }
  }

  // Widget to build native swipe slider for images
  Widget buildImageSlider(BuildContext context, List<String> imageList) {
    if (imageList.isEmpty) {
      return SizedBox(
        height: 200.h,
        width: 200.w,
        child: const Center(child: Text('No Image')),
      );
    }

    final PageController pageController = PageController();

    // SINGLE IMAGE - NO ARROWS
    if (imageList.length == 1) {
      return GestureDetector(
        onTap: () {
          _openImageViewer(
            context,
            "${EndPoints.BASE_IMAGE_URL}${imageList.first}",
          );
        },
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16.r),
          child: AssetWidget(
            asset: Asset(
              type: AssetType.network,
              path: "${EndPoints.BASE_IMAGE_URL}${imageList.first}",
            ),
            height: 200.h,
            width: 200.w,
            boxFit: BoxFit.cover,
          ),
        ),
      );
    }

    // MULTIPLE IMAGES WITH OUTSIDE ARROWS
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // LEFT ARROW
        Icon(
          Icons.chevron_left,
          size: 36.sp,
          color: Colors.grey.shade700,
        ),

        SizedBox(width: 6.w),

        // IMAGE SLIDER
        SizedBox(
          height: 200.h,
          width: 200.w,
          child: PageView.builder(
            controller: pageController,
            itemCount: imageList.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  _openImageViewer(
                    context,
                    "${EndPoints.BASE_IMAGE_URL}${imageList[index]}",
                  );
                },
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16.r),
                  child: AssetWidget(
                    asset: Asset(
                      type: AssetType.network,
                      path: "${EndPoints.BASE_IMAGE_URL}${imageList[index]}",
                    ),
                    height: 200.h,
                    width: 200.w,
                    boxFit: BoxFit.cover,
                  ),
                ),
              );
            },
          ),
        ),

        SizedBox(width: 6.w),

        //RIGHT ARROW
        Icon(
          Icons.chevron_right,
          size: 36.sp,
          color: Colors.grey.shade700,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final AnimalDataList snakeBiteData = Get.arguments['snake_bite_data'];
    final List<String> imageList = parseImageList(snakeBiteData.patientImage);
    int index = 1;

    return Scaffold(
      body: Stack(
        children: [
          AssetWidget(
            asset:
                Asset(type: AssetType.png, path: ImageResource.main_background),
            height: 1.sh,
            width: 1.sw,
            boxFit: BoxFit.fill,
          ),
          Column(
            children: [
              CommonHomeScreenHeaderWidget(
                header: StringConstants.strSnakeBiteDetails,
                colorShape: lightColorPalette.primarySwatch.shade900,
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: buildImageSlider(context, imageList),
                        ),
                        SizedBox(height: 20.h),
                        Container(
                          padding: EdgeInsets.all(16.w),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16.r),
                            color: lightColorPalette.whiteColorPrimary.shade900,
                            boxShadow: [
                              BoxShadow(
                                offset: const Offset(0, 0),
                                color: lightColorPalette.primarySwatch.shade600
                                    .withOpacity(0.2),
                                spreadRadius: 0.2,
                                blurRadius: 5,
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildDetailRow(
                                context,
                                label: 'Patient Name',
                                index++,
                                value: snakeBiteData.patientName ?? 'N/A',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                index++,
                                label: 'Patient Number',
                                value: snakeBiteData.patientNumber ?? 'N/A',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                index++,
                                label: 'Patient Aadhar',
                                value: snakeBiteData.patientAadhar ?? 'N/A',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                index++,
                                label: 'Patient Address',
                                value: snakeBiteData.patientAddress ?? 'N/A',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                index++,
                                label: 'Snake Type',
                                value: snakeBiteData.snakeType ?? 'N/A',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                index++,
                                label: 'Snake Species',
                                value: snakeBiteData.snakeSpecies ?? 'N/A',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                index++,
                                label: 'Hospital Name',
                                value: snakeBiteData.hospitalName ?? 'N/A',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                index++,
                                label: 'Patient Status',
                                value: snakeBiteData.patientStatus ?? 'N/A',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                index++,
                                label: 'Patient Address',
                                value: snakeBiteData.patientAddress ?? 'N/A',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                index++,
                                label: 'Description',
                                value: snakeBiteData.description ?? 'N/A',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                index++,
                                label: 'Admit Date',
                                value: snakeBiteData.admitDate != null
                                    ? DateFormat('dd MMM yyyy').format(
                                        DateFormat('yyyy-MM-dd')
                                            .parse(snakeBiteData.admitDate!))
                                    : 'N/A',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                index++,
                                label: 'Discharge Date',
                                value: snakeBiteData.dischargeDate != null &&
                                        snakeBiteData.dischargeDate!.isNotEmpty
                                    ? DateFormat('dd MMM yyyy').format(
                                        DateFormat('yyyy-MM-dd').parse(
                                            snakeBiteData.dischargeDate!))
                                    : 'N/A',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                label: 'State',
                                index++,
                                value: snakeBiteData.state ?? 'N/A',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                label: 'District',
                                index++,
                                value: snakeBiteData.district ?? 'N/A',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                index++,
                                label: 'City',
                                value: snakeBiteData.city ?? 'N/A',
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 20.h),
                        Center(
                          child: ElevatedButton(
                            onPressed: () => Get.back(),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: bgGreen,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                              padding: EdgeInsets.symmetric(
                                  vertical: 10.h, horizontal: 20.w),
                            ),
                            child: AppTextWidget(
                              text: 'Back',
                              style: TextStyle(
                                color: lightColorPalette
                                    .whiteColorPrimary.shade900,
                                fontSize: 14.sp,
                                fontFamily: CommonStrings.sfProFont,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(
    BuildContext context,
    int index, {
    required String label,
    required String value,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Number
        SizedBox(
          width: 29.w,
          child: AppTextWidget(
            text: '$index.',
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: bgGreen,
                  fontFamily: CommonStrings.sfProFont,
                ),
          ),
        ),

        // Label
        SizedBox(
          width: 130.w,
          child: AppTextWidget(
            text: label,
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                  fontSize: 14.sp,
                  color: bgGreen,
                  fontWeight: FontWeight.w600,
                  fontFamily: CommonStrings.sfProFont,
                ),
          ),
        ),

        // Colon
        SizedBox(
          width: 30.w,
          child: AppTextWidget(
            text: ":",
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
          ),
        ),

        // Value
        Expanded(
          child: AppTextWidget(
            text: value,
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                  fontSize: 14.sp,
                  color: Colors.black,
                  fontWeight: FontWeight.w400,
                  fontFamily: CommonStrings.sfProFont,
                ),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    ).paddingSymmetric(vertical: 8.h);
  }

  Widget _buildDivider() {
    return Divider(
      color: lightColorPalette.primarySwatch.shade600.withOpacity(0.2),
      thickness: 0.5,
    );
  }
}

void _openImageViewer(BuildContext context, String imageUrl) {
  Get.dialog(
    Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Center(
            child: InteractiveViewer(
              minScale: 1,
              maxScale: 4,
              child: SizedBox(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height,
                child: Image.network(
                  imageUrl,
                  fit: BoxFit.contain,
                ),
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
