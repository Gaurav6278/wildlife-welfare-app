import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
// import 'package:flutter_media_downloader/flutter_media_downloader.dart';
import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:url_launcher/url_launcher.dart';

import '../app/theme/app_color_palette.dart';
import '../utils/image_resources.dart';
import '../utils/localString.dart';
import '../utils/string_constants.dart';
import 'app_text_view.dart';
import 'asset.dart';
import 'common_image_widget.dart';
import 'package:permission_handler/permission_handler.dart';

class CommonStrings {
  static String sfProFont = "SfPro";
  static String abFont = "Abhaya Libre";
  static String abFontExtraBold = "Abhaya Libre ExtraBold";

  static const int transitionDuration = 320;
  static const int zeroDuration = 0;
  static const Transition transition = Transition.rightToLeft;
  static const Transition bottomToToptransition = Transition.rightToLeft;
  static String token = "";

  static const String pleaseChooseOption = "Please choose an option";
  static const String camera = "Camera";
  static const String gallery = "Gallery";
  static const String firebaseCollection = "users";
  static const String youhavecancelledthisbooking =
      "You have cancelled this booking";
  static const String adminHasCancelledthisbooking =
      "Admin has cancelled this booking";
  static const String driverHasCancelledthisbooking =
      "Driver has cancelled this booking";
  static const String waitingforConcierge = "Waiting for concierge's approval";
  static const String inProgress = "In Progress";
  static const String upComing = "Upcoming";
  static const String driverReached = "Driver Reached";
  static const String onTheWay = "Ongoing";
  static const String waitingForConfirmation = "Waiting for confirmation";

  static String cancelled = "Cancelled";
  static String completed = "Completed";
  static String firstClick = "first click";
}

bool validateStructure(String value) {
  String pattern =
      r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~%]).{8,}$';
  RegExp regExp = RegExp(pattern);
  return regExp.hasMatch(value.trim());
}

String getDurationString({required int minutes, required int hours}) {
  String result = "";

  if (minutes < 1) {
    result = "$hours${StringConstants.strhoursSymbol.tr}";
  } else if (hours < 1) {
    result = "$minutes${StringConstants.strmintSymbol.tr}";
  } else {
    result =
        "$hours${StringConstants.strhoursSymbol.tr} $minutes${StringConstants.strmintSymbol.tr}";
  }

  return result;
}

Future<void> showCommonAlertSingleButtonDialog(
    {required BuildContext context,
    required String title,
    required String subHeader,
    required Function() okPressed}) async {
  // Get.back(closeOverlays: true);
  if (Get.isDialogOpen == null || Get.isDialogOpen == false) {
    Get.dialog(CupertinoAlertDialog(
      title: Center(
        child: AppTextWidget(
          text: title,
          style: Theme.of(Get.context!).textTheme.bodyLarge!.copyWith(
              fontSize: 16.sp,
              color: lightColorPalette.blackColor,
              fontWeight: FontWeight.w600,
              fontFamily: CommonStrings.abFont),
          textAlign: TextAlign.center,
        ),
      ),
      content: AppTextWidget(
        text: subHeader,
        style: Theme.of(Get.context!).textTheme.bodyMedium!.copyWith(
            fontSize: 13.sp,
            color: lightColorPalette.blackColor,
            fontWeight: FontWeight.w500,
            fontFamily: CommonStrings.abFont),
        textAlign: TextAlign.center,
      ),
      actions: <CupertinoDialogAction>[
        CupertinoDialogAction(
          onPressed: okPressed,
          child: AppTextWidget(
            text: StringConstants.strOk.tr,
            style: Theme.of(Get.context!).textTheme.bodyLarge!.copyWith(
                fontSize: 17.sp,
                color: lightColorPalette.blackColor,
                fontWeight: FontWeight.w400,
                fontFamily: CommonStrings.abFont),
            textAlign: TextAlign.start,
          ),
        ),
      ],
    ));
  }
/*  showCupertinoModalPopup<void>(
    context: context,
    builder: (BuildContext context) => CupertinoAlertDialog(
      title: Center(
        child: AppTextWidget(
          text: title,
          style: Theme.of(Get.context!).textTheme.bodyText1!.copyWith(
              fontSize: 16.sp,
              color: lightColorPalette.primarySwatch.shade900,
              fontWeight: FontWeight.w600,
              fontFamily: CommonStrings.sfProFont),
          textAlign: TextAlign.center,
        ),
      ),
      content: AppTextWidget(
        text: subHeader,
        style: Theme.of(Get.context!).textTheme.bodyText2!.copyWith(
            fontSize: 13.sp,
            color: lightColorPalette.primarySwatch.shade700,
            fontWeight: FontWeight.w300,
            fontFamily: CommonStrings.sfProFont),
        textAlign: TextAlign.center,
      ),
      actions: <CupertinoDialogAction>[
        CupertinoDialogAction(
          onPressed: okPressed,
          child: AppTextWidget(
            text: "Ok",
            style: Theme.of(Get.context!).textTheme.bodyText1!.copyWith(
                fontSize: 17.sp,
                color: lightColorPalette.primarySwatch.shade800,
                fontWeight: FontWeight.w400,
                fontFamily: CommonStrings.sfProFont),
            textAlign: TextAlign.start,
          ),
        ),
      ],
    ),
  );*/
}

showMyCameraGalleryDialog(
    {required BuildContext context,
    required Function() onPressedCamera,
    required Function() onPressedGallery,
    required Function() onPressedCancel}) {
  showCupertinoModalPopup(
    context: context,
    builder: (BuildContext context) => CupertinoActionSheet(
        title: AppTextWidget(
          text: StringConstants.selectPhoto.tr,
          style: Theme.of(Get.context!).textTheme.displayLarge!.copyWith(
              fontSize: 12.sp,
              color: Colors.black,
              fontWeight: FontWeight.w400,
              fontFamily: CommonStrings.sfProFont),
          textAlign: TextAlign.center,
        ),
        actions: <Widget>[
          CupertinoActionSheetAction(
            onPressed: onPressedCamera,
            child: AppTextWidget(
              text: StringConstants.strCamera,
              style: Theme.of(Get.context!).textTheme.displayLarge!.copyWith(
                  fontSize: 14.sp,
                  color: Colors.blue,
                  fontWeight: FontWeight.w600,
                  fontFamily: CommonStrings.sfProFont),
              textAlign: TextAlign.center,
            ),
          ),
          CupertinoActionSheetAction(
            onPressed: onPressedGallery,
            child: AppTextWidget(
              text: StringConstants.photoLibrary.tr,
              style: Theme.of(Get.context!).textTheme.displayLarge!.copyWith(
                  fontSize: 14.sp,
                  color: Colors.blue,
                  fontWeight: FontWeight.w600,
                  fontFamily: CommonStrings.sfProFont),
              textAlign: TextAlign.center,
            ),
          ),
        ],
        cancelButton: CupertinoActionSheetAction(
          isDefaultAction: true,
          onPressed: onPressedCancel,
          child: AppTextWidget(
            text: StringConstants.cancel.tr,
            style: Theme.of(Get.context!).textTheme.displayLarge!.copyWith(
                fontSize: 14.sp,
                color: Colors.blue,
                fontWeight: FontWeight.w600,
                fontFamily: CommonStrings.sfProFont),
            textAlign: TextAlign.center,
          ),
        )),
  );
}

getImage({required ImageSource source}) async {
  if ((source == ImageSource.camera && await checkForCameraPermissions()) ||
      (source == ImageSource.gallery || await checkForPhotosPermissions())) {
    final image =
        await ImagePicker().pickImage(source: source, imageQuality: 80);
    return image;
  }
}

Future<bool> checkForCameraPermissions() async {
  PermissionStatus permissionGranted = await Permission.camera.status;
  print("_permissionGranted : $permissionGranted ");

  if (permissionGranted == PermissionStatus.permanentlyDenied) {
    await goToSettingDialog();

    permissionGranted = await Permission.camera.status;
    print("After dialog _permissionGranted : $permissionGranted ");

    if (permissionGranted == PermissionStatus.granted) {
      return true;
    }

    return false;
  } else if (permissionGranted == PermissionStatus.granted) {
    return true;
  } else if (permissionGranted == PermissionStatus.denied) {
    permissionGranted = await Permission.camera.request();
    if (permissionGranted == PermissionStatus.granted) {
      return true;
    } else if (permissionGranted == PermissionStatus.permanentlyDenied) {
      await goToSettingDialog();

      permissionGranted = await Permission.camera.status;
      print("After dialog _permissionGranted : $permissionGranted ");

      if (permissionGranted == PermissionStatus.granted) {
        return true;
      }

      return false;
    }
  }

  return false;
}

Future<bool> checkForPhotosPermissions() async {
  PermissionStatus permissionGranted = Platform.isIOS
      ? await Permission.photos.status
      : await Permission.storage.status;

  print("_permissionGranted : $permissionGranted ");

  if (permissionGranted == PermissionStatus.permanentlyDenied ||
      permissionGranted == PermissionStatus.denied) {
    await goToSettingDialog();

    permissionGranted = Platform.isIOS
        ? await Permission.photos.status
        : await Permission.storage.status;
    print("After dialog _permissionGranted : $permissionGranted ");

    if (permissionGranted == PermissionStatus.granted ||
        permissionGranted == PermissionStatus.limited) {
      return true;
    }

    return false;
  } else if (permissionGranted == PermissionStatus.granted ||
      permissionGranted == PermissionStatus.limited) {
    return true;
  } else if (permissionGranted == PermissionStatus.denied) {
    permissionGranted = Platform.isIOS
        ? await Permission.photos.request()
        : await Permission.storage.request();
    if (permissionGranted == PermissionStatus.granted ||
        permissionGranted == PermissionStatus.limited) {
      return true;
    } else if (permissionGranted == PermissionStatus.permanentlyDenied) {
      await goToSettingDialog();

      permissionGranted = Platform.isIOS
          ? await Permission.photos.request()
          : await Permission.storage.request();
      print("After dialog _permissionGranted : $permissionGranted ");

      if (permissionGranted == PermissionStatus.granted ||
          permissionGranted == PermissionStatus.limited) {
        return true;
      }

      return false;
    }
  }

  return false;
}

Future<bool> checkForLocationPermissions() async {
  PermissionStatus permissionGranted = await Permission.location.status;
  print("_permissionGranted : $permissionGranted ");

  if (permissionGranted == PermissionStatus.permanentlyDenied) {
    await goToSettingDialog();

    permissionGranted = await Permission.location.status;
    print("After dialog _permissionGranted : $permissionGranted ");

    if (permissionGranted == PermissionStatus.granted) {
      return true;
    }

    return false;
  } else if (permissionGranted == PermissionStatus.granted) {
    return true;
  } else if (permissionGranted == PermissionStatus.denied) {
    permissionGranted = await Permission.location.request();
    if (permissionGranted == PermissionStatus.granted) {
      return true;
    } else if (permissionGranted == PermissionStatus.permanentlyDenied) {
      await goToSettingDialog();
      permissionGranted = await Permission.location.status;
      print("After dialog _permissionGranted : $permissionGranted ");

      if (permissionGranted == PermissionStatus.granted) {
        return true;
      }

      return false;
    }
  }

  return false;
}

goToSettingDialog() async {
  return await showCommonAlertDialog(
      context: Get.context!,
      title: StringConstants.permissionDenied.tr,
      subHeader: StringConstants.accessWasPreviouslyDenied.tr,
      yesTitle: StringConstants.openSettings.tr,
      noTitle: StringConstants.cancel.tr,
      onNoPressed: () {
        Get.back();
      },
      onYesPressed: () async {
        await openAppSettings();
        Get.back();
      });
}

Future showCommonAlertDialog(
    {required BuildContext context,
    required String title,
    required String subHeader,
    String? yesTitle,
    String? noTitle,
    required Function() onNoPressed,
    required Function() onYesPressed}) {
  if (Get.isDialogOpen == null || Get.isDialogOpen == false) {
    return Get.dialog(CupertinoAlertDialog(
      title: Center(
        child: AppTextWidget(
          text: title,
          style: Theme.of(Get.context!).textTheme.bodyLarge!.copyWith(
              fontSize: 16.sp,
              color: lightColorPalette.blackColor,
              fontWeight: FontWeight.w600,
              fontFamily: CommonStrings.sfProFont),
          textAlign: TextAlign.start,
        ),
      ),
      content: AppTextWidget(
        text: subHeader,
        overflow: TextOverflow.ellipsis,
        style: Theme.of(Get.context!).textTheme.bodyMedium!.copyWith(
            fontSize: 13.sp,
            color: lightColorPalette.blackColor,
            fontWeight: FontWeight.w300,
            fontFamily: CommonStrings.sfProFont),
        textAlign: TextAlign.center,
      ),
      actions: <CupertinoDialogAction>[
        CupertinoDialogAction(
          onPressed: onNoPressed,
          child: AppTextWidget(
            text: noTitle ??
                (title == StringConstants.setProfile.tr
                    ? StringConstants.cancel.tr
                    : StringConstants.no.tr),
            style: Theme.of(Get.context!).textTheme.bodyLarge!.copyWith(
                fontSize: 14.sp,
                color: lightColorPalette.blackColor,
                fontWeight: FontWeight.w400,
                fontFamily: CommonStrings.sfProFont),
            textAlign: TextAlign.start,
          ),
        ),
        CupertinoDialogAction(
            onPressed: onYesPressed,
            child: AppTextWidget(
              text: yesTitle ??
                  (title == StringConstants.setProfile.tr
                      ? StringConstants.setProfile.tr
                      : StringConstants.yes.tr),
              style: Theme.of(Get.context!).textTheme.bodyLarge!.copyWith(
                  fontSize: 14.sp,
                  color: lightColorPalette.blackColor,
                  fontWeight: FontWeight.w600,
                  fontFamily: CommonStrings.sfProFont),
              textAlign: TextAlign.start,
            )),
      ],
    ));
  } else {
    return Future(() => bool);
  }
}

void successAlertBox(
    {required response,
    required Function() onPressed,
    required BuildContext context}) {
  if (Get.isDialogOpen == null || Get.isDialogOpen == false) {
    Get.dialog(
      CupertinoAlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          // Ensure the column takes the minimum vertical space
          children: [
            AssetWidget(
                asset:
                    Asset(path: ImageResource.roundCheck, type: AssetType.png)),
            SizedBox(
              height: 10.w,
            ),
            AppTextWidget(
              text: StringConstants.strCongratulations.tr,
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                  fontSize: 14.sp,
                  color: lightColorPalette.primarySwatch.shade900,
                  fontWeight: FontWeight.w600,
                  fontFamily: CommonStrings.sfProFont),
              textAlign: TextAlign.start,
            ),
            AppTextWidget(
              text: response ?? "",
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                  fontSize: 12.sp,
                  color: lightColorPalette.primarySwatch.shade700,
                  fontWeight: FontWeight.w400,
                  fontFamily: CommonStrings.sfProFont),
              textAlign: TextAlign.start,
            ),
          ],
        ),
        actions: <CupertinoDialogAction>[
          CupertinoDialogAction(
            onPressed: () {
              onPressed();
            },
            child: Text(StringConstants.strOk.tr,
                style: lightTextTheme.titleSmall?.copyWith(
                    fontSize: 17,
                    color: lightColorPalette.primarySwatch.shade900)),
          ),
        ],
      ),
    );
  }
}

void errorAlertBox({required response, required Function() onPressed}) {
  if (Get.isDialogOpen == null || Get.isDialogOpen == false) {
    Get.dialog(
      CupertinoAlertDialog(
        title: Text(StringConstants.alert.tr,
                style: lightTextTheme.displaySmall?.copyWith(
                    fontSize: 16.sp,
                    color: lightColorPalette.additionalSwatch1.shade800))
            .paddingOnly(bottom: 10.h),
        content: Text(response ?? StringConstants.somethingWentWrong.tr,
            style: lightTextTheme.labelMedium?.copyWith(
                fontWeight: FontWeight.w300,
                fontSize: 13.sp,
                color: lightColorPalette.additionalSwatch1.shade800)),
        actions: <CupertinoDialogAction>[
          CupertinoDialogAction(
            onPressed: () {
              onPressed();
            },
            child: Text(StringConstants.strOk.tr,
                style: lightTextTheme.titleSmall?.copyWith(
                    fontSize: 17,
                    color: lightColorPalette.additionalSwatch1.shade800)),
          ),
        ],
      ),
    );
  }
}

Future<void> launchInBrowser(String url) async {
  final Uri uri = Uri.parse(url);

  if (!await launchUrl(
    uri,
    mode: LaunchMode.externalApplication,
  )) {
    throw Exception('Could not launch $url');
  }
}

// final _flutterMediaDownloader = MediaDownload();
Future<void> downloadAndView(String url) async {
  if (url.isEmpty) {
    Get.snackbar(
      StringConstants.strWarning.tr,
      StringConstants.strDocumentDownloadingFailed.tr,
    );
    return;
  }

  final extension = url.split('.').last.toLowerCase();

  // Open unsupported files in browser
  if (!(extension == 'pdf' ||
      extension == 'jpg' ||
      extension == 'jpeg' ||
      extension == 'png')) {
    await launchInBrowser(url);
    return;
  }

  try {
    final dir = Platform.isAndroid
        ? await getExternalStorageDirectory()
        : await getApplicationDocumentsDirectory();

    if (dir == null) {
      throw Exception('Storage not available');
    }

    final filePath =
        '${dir.path}/${DateTime.now().millisecondsSinceEpoch}.$extension';

    await Dio().download(url, filePath);

    await launchUrl(
      Uri.file(filePath),
      mode: LaunchMode.externalApplication,
    );
  } catch (e) {
    Get.snackbar(
      StringConstants.strWarning.tr,
      StringConstants.strDocumentDownloadingFailed.tr,
    );
  }
}

// Future<void> downloadAndView(String url) async {
//   if (url.isNotEmpty) {
//     var extension = url.split(".").last.toLowerCase();
//     print("extension $extension");
//     if (extension == 'pdf' ||
//         extension == 'jpg' ||
//         extension == 'jpeg' ||
//         extension == 'png') {
//       _flutterMediaDownloader.downloadMedia(Get.context!, url);
//     } else {
//       launchInBrowser(url);
//     }
//   } else {
//     Get.snackbar(StringConstants.strWarning.tr,
//         StringConstants.strDocumentDownloadingFailed.tr);
//   }
// }
