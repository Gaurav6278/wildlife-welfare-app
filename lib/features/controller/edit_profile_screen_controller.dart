import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:wildlife_welfare/features/model/login_response_model.dart';

import '../../core/common_ui/commonStrings.dart';
import '../../core/common_ui/date_picker_helper.dart';
import '../../core/common_ui/local_storage.dart';
import '../../core/functionality/commin_login_functionality.dart';
import '../../core/network_utility/controller/network_controller.dart';
import '../../core/utils/string_constants.dart';
import '../provider/profile_provider.dart';

class EditProfileScreenController extends GetxController {
  ProfileProvider profileProvider = ProfileProvider();

  EditProfileScreenController({required this.profileProvider});

  TextEditingController nameController = TextEditingController();
  var dateOfBirth = "".obs;
  TextEditingController addressController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  TextEditingController qualificationController = TextEditingController();
  TextEditingController genderController = TextEditingController();

  Rx<File> profileController = File("").obs;

  final FocusNode firstNode = FocusNode();
  final FocusNode lastNameNode = FocusNode();
  final FocusNode phoneNumberNode = FocusNode();

  RxString image = "".obs;
  Rx<File> pickupImage = File("").obs;

  RxBool showLoader = false.obs;
  bool isEdited = false;
  var networkController = Get.put(NetworkController());

  @override
  void onInit() {
    nameController.text = Prefs.read(Prefs.Name) ?? "";
    dateOfBirth.value = Prefs.read(Prefs.DOB) ?? "";
    addressController.text = Prefs.read(Prefs.Address) ?? "";
    cityController.text = Prefs.read(Prefs.City) ?? "";
    stateController.text = Prefs.read(Prefs.State) ?? "";
    qualificationController.text = Prefs.read(Prefs.Qualification) ?? "";
    genderController.text = Prefs.read(Prefs.Gender) ?? "";
    super.onInit();
  }

  editProfile({bool? forBooking, VoidCallback? onCallBack}) async {
    showLoader.value = true;
    isEdited = true;

    if (nameController.text.isEmpty) {
      errorAlertBox(
          response: StringConstants.editProfileName.tr,
          onPressed: () {
            Get.back();
          });
      showLoader.value = false;
    } else if (dateOfBirth.isEmpty) {
      errorAlertBox(
          response: StringConstants.editProfileDOB.tr,
          onPressed: () {
            Get.back();
          });
      showLoader.value = false;
    } else if (addressController.text.isEmpty) {
      errorAlertBox(
          response: StringConstants.editProfileAddress.tr,
          onPressed: () {
            Get.back();
          });
      showLoader.value = false;
    } else if (cityController.text.isEmpty) {
      errorAlertBox(
          response: StringConstants.editProfileCity.tr,
          onPressed: () {
            Get.back();
          });
      showLoader.value = false;
    } else if (stateController.text.isEmpty) {
      errorAlertBox(
          response: StringConstants.editProfileState.tr,
          onPressed: () {
            Get.back();
          });
      showLoader.value = false;
    } else if (qualificationController.text.isEmpty) {
      errorAlertBox(
          response: StringConstants.editProfileQualification.tr,
          onPressed: () {
            Get.back();
          });
      showLoader.value = false;
    } else if (genderController.text.isEmpty) {
      errorAlertBox(
          response: StringConstants.editProfileGender.tr,
          onPressed: () {
            Get.back();
          });
      showLoader.value = false;
    } else {
      var map = {
        'name': nameController.text.trim(),
        'dob': dateOfBirth.value.trim(),
        'address': addressController.text.trim(),
        'city': cityController.text.trim(),
        'state': stateController.text.trim(),
        'qualification': qualificationController.text.trim(),
        'gender': genderController.text.trim(),
      };

      Map<String, File?> file = {
        'profile_photo':
            pickupImage.value.path.isEmpty ? null : pickupImage.value,
      };

      await profileProvider
          .editProfile(body: map, files: file)
          .catchError((onError) {
        showLoader.value = false;
        print("onError>> ${onError.toString()}");
      }).then((profileData) async {
        showLoader.value = false;

        if (profileData?.code == 200) {
           Prefs.write(Prefs.Name, profileData?.data?.name ?? "");
          Prefs.write(Prefs.UserEmail, profileData?.data?.email.toString());
          Prefs.write(Prefs.UserPhone, profileData?.data?.phone ?? "");
          Prefs.write(Prefs.DOB, profileData?.data?.dob ?? "");
          Prefs.write(Prefs.City, profileData?.data?.city ?? "");
          Prefs.write(Prefs.Address, profileData?.data?.address ?? "");
          Prefs.write(Prefs.State, profileData?.data?.state ?? "");
          Prefs.write(
              Prefs.Qualification, profileData?.data?.qualification ?? "");
          Prefs.write(Prefs.Gender, profileData?.data?.gender ?? "");
          Prefs.write(
              Prefs.ProfilePhoto, profileData?.data?.profilePhoto ?? "");
          Prefs.write(Prefs.isVerified, profileData?.data?.verified ?? 0);
          Get.back(result: {"update_data": "update_data"});
        } else {
          showLoader.value = false;
        }
      });
    }
  }

  onSelectStartDate() async {
    FocusManager.instance.primaryFocus?.unfocus();

    var initialDate = DateTime.now();
    if (dateOfBirth.value != "") {
      initialDate =
          DateFormat(DateFormatConstants.dd_mm_yyyy).parse(dateOfBirth.value);
    }

    var selectedDate = await DateTimePickerHelper.selectDate(
        Get.context!, initialDate, DateTime.now(),
        firstDate: DateTime(1950));
    if (selectedDate != "") {
      dateOfBirth.value = selectedDate.toString();
      dateOfBirth.refresh();
    }
  }
}
