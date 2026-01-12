import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../core/app/theme/app_color_palette.dart';
import '../../core/common_ui/app_text_view.dart';
import '../../core/common_ui/asset.dart';
import '../../core/common_ui/common_header.dart';
import '../../core/common_ui/common_image_widget.dart';
import '../../core/utils/app_end_points.dart';
import '../../core/utils/image_resources.dart';
import '../../core/utils/string_constants.dart';
import '../model/animal_list_model_response.dart';
import 'package:intl/intl.dart';
import '../../core/common_ui/commonStrings.dart';

class ReptileDetailScreen extends StatelessWidget {
  const ReptileDetailScreen({Key? key}) : super(key: key);
  final colorGreen = const Color(0xFF33825A);
  @override
  Widget build(BuildContext context) {
    // Retrieve the reptile data passed via arguments
    final AnimalDataList reptileData = Get.arguments['reptile_data'];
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
                header: StringConstants.strReptileDetails,
                colorShape: Color.fromARGB(255, 223, 233, 131),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Reptile Image
                        Center(
                          child: GestureDetector(
                            onTap: () {
                              _openImageViewer(
                                context,
                                "${EndPoints.BASE_IMAGE_URL}${reptileData.reptileImage ?? ""}",
                              );
                            },
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(16.r),
                              child: AssetWidget(
                                asset: Asset(
                                  type: AssetType.network,
                                  path:
                                      "${EndPoints.BASE_IMAGE_URL}${reptileData.reptileImage ?? ""}",
                                ),
                                height: 200.h,
                                width: 200.w,
                                boxFit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 20.h),
                        // Details Card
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
                                index++,
                                label: 'Caller Name',
                                value: reptileData.callerName ?? 'N/A',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                index++,
                                label: 'Caller Number',
                                value: reptileData.callerNumber ?? 'N/A',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                index++,
                                label: 'Caller Address',
                                value: reptileData.callerAddress ?? 'N/A',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                index++,
                                label: 'Caller Aadhar',
                                value: reptileData.callerAadharNumber ?? 'N/A',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                index++,
                                label: 'Rescued Reptile Species',
                                value: reptileData.rescuedReptileType ?? 'N/A',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                index++,
                                label: 'Rescued Reptile Type',
                                value: reptileData.rescuedReptileType ?? 'N/A',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                index++,
                                label: 'Rescued Reptile Species',
                                value:
                                    reptileData.rescuedReptileSpecies ?? 'N/A',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                index++,
                                label: 'Snake Species Name',
                                value: reptileData.snakeSpeciesName ?? 'N/A',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                index++,
                                label: 'Reptile Condition',
                                value: reptileData.reptileCondition ?? 'N/A',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                index++,
                                label: 'Reptile Description',
                                value: reptileData.reptileDescription ?? 'N/A',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                index++,
                                label: 'Charges',
                                value:
                                    '₹ ${reptileData.charges?.toString() ?? 'N/A'}',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                index++,
                                label: 'Entry Date',
                                value: reptileData.updatedAt != null
                                    ? DateFormat('dd MMM yyyy').format(
                                        DateTime.parse(reptileData.updatedAt!))
                                    : 'N/A',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                index++,
                                label: 'State',
                                value: reptileData.state ?? 'N/A',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                index++,
                                label: 'District',
                                value: reptileData.district ?? 'N/A',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                index++,
                                label: 'City',
                                value: reptileData.city ?? 'N/A',
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 20.h),
                        // Back Button
                        Center(
                          child: ElevatedButton(
                            onPressed: () => Get.back(),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF33825A),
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
                  color: colorGreen,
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
                  color: colorGreen,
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
