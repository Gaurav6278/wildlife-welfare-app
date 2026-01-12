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

class RoadKillsDetailScreen extends StatelessWidget {
  const RoadKillsDetailScreen({Key? key}) : super(key: key);
  final bgGreen = const Color(0xFF33825A);
  @override
  Widget build(BuildContext context) {
    // Retrieve the road kill data passed via arguments
    final AnimalDataList roadKillsData = Get.arguments['road_kills_data'];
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
                header: StringConstants.strRoadKillDetails,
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
                        // Road Kill Image
                        Center(
                          child: GestureDetector(
                            onTap: () {
                              _openImageViewer(
                                context,
                                "${EndPoints.BASE_IMAGE_URL}${roadKillsData.image ?? ""}",
                              );
                            },
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(16.r),
                              child: AssetWidget(
                                asset: Asset(
                                  type: AssetType.network,
                                  path:
                                      "${EndPoints.BASE_IMAGE_URL}${roadKillsData.image ?? ""}",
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
                                label: 'Rescuer Name',
                                value: roadKillsData.rescuerName ?? 'N/A',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                index++,
                                label: 'Rescued Type',
                                value: roadKillsData.rescuedType ?? 'N/A',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                index++,
                                label: 'Rescued Animal/Reptile',
                                value: roadKillsData.rescuedAnimal ?? 'N/A',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                index++,
                                label: 'Rescued Snake',
                                value: roadKillsData.rescuedSpecies ?? 'N/A',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                index++,
                                label: 'Description',
                                value: roadKillsData.description ?? 'N/A',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                index++,
                                label: 'Entry Date',
                                value: roadKillsData.updatedAt != null
                                    ? DateFormat('dd MMM yyyy').format(
                                        DateTime.parse(
                                            roadKillsData.updatedAt!))
                                    : 'N/A',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                index++,
                                label: 'State',
                                value: roadKillsData.state ?? 'N/A',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                index++,
                                label: 'District',
                                value: roadKillsData.district ?? 'N/A',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                index++,
                                label: 'City',
                                value: roadKillsData.city ?? 'N/A',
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
