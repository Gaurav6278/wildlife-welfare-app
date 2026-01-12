import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../core/app/theme/app_color_palette.dart';
import '../../core/common_ui/app_text_view.dart';
import '../../core/common_ui/asset.dart';
import '../../core/common_ui/commonStrings.dart';
import '../../core/common_ui/common_header.dart';
import '../../core/common_ui/common_image_widget.dart';
import '../../core/utils/app_end_points.dart';
import '../../core/utils/image_resources.dart';
import '../../core/utils/string_constants.dart';
import '../model/animal_list_model_response.dart';
import 'package:intl/intl.dart';

class AnimalDetailScreen extends StatelessWidget {
  const AnimalDetailScreen({Key? key}) : super(key: key);
  final bgGreen = const Color(0xFF33825A);
  @override
  Widget build(BuildContext context) {
    // Retrieve the animal data passed via arguments
    final AnimalDataList animalData = Get.arguments['animal_data'];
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
                header: StringConstants.strAnimalDetails,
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
                        // Animal Image
                        Center(
                          child: GestureDetector(
                            onTap: () {
                              _openImageViewer(
                                context,
                                "${EndPoints.BASE_IMAGE_URL}${animalData.animalImage ?? ""}",
                              );
                            },
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(16.r),
                              child: AssetWidget(
                                asset: Asset(
                                  type: AssetType.network,
                                  path:
                                      "${EndPoints.BASE_IMAGE_URL}${animalData.animalImage ?? ""}",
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
                                value: animalData.callerName ?? 'N/A',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                index++,
                                label: 'Caller Number',
                                value: animalData.callerNumber ?? 'N/A',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                index++,
                                label: 'Caller Address',
                                value: animalData.callerAddress ?? 'N/A',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                index++,
                                label: 'Caller Aadhar',
                                value: animalData.callerAadharNumber ?? 'N/A',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                index++,
                                label: 'Animal Species',
                                value: animalData.rescuedAnimalType ?? 'N/A',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                index++,
                                label: 'Animal Condition',
                                value: animalData.animalCondition ?? 'N/A',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                index++,
                                label: 'Animal Description',
                                value: animalData.animalDescription ?? 'N/A',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                index++,
                                label: 'Charges',
                                value:
                                    '₹ ${animalData.charges?.toString() ?? 'N/A'}',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                index++,
                                label: 'Entry Date',
                                value: animalData.updatedAt != null
                                    ? DateFormat('dd MMM yyyy').format(
                                        DateTime.parse(animalData.updatedAt!))
                                    : 'N/A',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                index++,
                                label: 'State',
                                value: animalData.state ?? 'N/A',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                index++,
                                label: 'District',
                                value: animalData.district ?? 'N/A',
                              ),
                              _buildDivider(),
                              _buildDetailRow(
                                context,
                                index++,
                                label: 'City',
                                value: animalData.city ?? 'N/A',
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

  Widget _buildDetailRow(BuildContext context, int index,
      {required String label, required String value}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Index
        SizedBox(
          width: 28.w,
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
          width: 20.w,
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
