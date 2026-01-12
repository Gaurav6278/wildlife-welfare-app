import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../core/common_ui/date_picker_helper.dart';
import '../../core/fixtures/routes.dart';
import '../../core/utils/string_constants.dart';
import '../model/district_model.dart';
import '../model/response_list_model.dart';
import '../model/state_model.dart';
import '../provider/snake_bite_provider.dart';

class SnakeBiteController extends GetxController {
  final SnakeBiteProvider snakeBiteProvider;

  SnakeBiteController({required this.snakeBiteProvider});

  RxList<DataList> snakeSpeciesList = <DataList>[].obs;
  List<String> snakeName = [];
  RxBool showLoader = false.obs;

  RxBool patientNameError = false.obs;
  RxBool mobileNoError = false.obs;
  RxBool aadharNoError = false.obs;
  RxBool addressError = false.obs;
  RxBool admitDateError = false.obs;
  RxBool dischargeDateError = false.obs;
  RxBool statusError = false.obs;
  RxBool typeError = false.obs;
  RxBool speciesError = false.obs;
  RxBool hospitalNameError = false.obs;
  RxBool descriptionError = false.obs;
  RxBool animalImgError = false.obs;

  TextEditingController patientNameController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController mobileNoController = TextEditingController();
  TextEditingController aadharNoController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  RxString admitDateController = "".obs;
  RxString dischargeDateController = "".obs;
  RxString statusController = "".obs;
  RxString typeController = "".obs;
  RxString speciesController = "".obs;
  TextEditingController hospitalNameController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  RxList<File> animalImgController = <File>[].obs;

  FocusNode numberNode = FocusNode();

  // State & District dropdown
  RxList<StateModel> stateList = <StateModel>[].obs;
  RxList<DistrictModel> districtList = <DistrictModel>[].obs;

  RxString selectedState = "".obs;
  RxString selectedDistrict = "".obs;

  int? selectedStateId;

  @override
  void onInit() {
    getSnakeSpeciesList();
    fetchStates();
    super.onInit();
  }

  void getSnakeSpeciesList() async {
    ResponseListModel? response =
        await snakeBiteProvider.getSnakeSpeciesListData().catchError((onError) {
      showLoader.value = false;
    });

    if (response != null && response.status == true) {
      snakeSpeciesList.addAll(response.dataList ?? []);

      if (snakeSpeciesList.isNotEmpty) {
        for (var element in snakeSpeciesList) {
          snakeName.add(element.snakeSpeciesName ?? '');
        }
      }
      showLoader.value = false;
      showLoader.refresh();
      snakeSpeciesList.refresh();
    } else {
      showLoader.value = false;
      showLoader.refresh();
    }
  }

  void insertSnakeBiteEntry() async {
    if (patientNameController.text.isEmpty &&
        mobileNoController.text.isEmpty &&
        aadharNoController.text.isEmpty &&
        addressController.text.isEmpty &&
        admitDateController.value.isEmpty &&
        statusController.value.isEmpty &&
        typeController.value.isEmpty &&
        speciesController.value.isEmpty &&
        hospitalNameController.text.isEmpty &&
        descriptionController.text.isEmpty &&
        animalImgController.isEmpty) {
      patientNameError.value = true;
      mobileNoError.value = true;
      aadharNoError.value = true;
      addressError.value = true;
      admitDateError.value = true;
      statusError.value = true;
      typeError.value = true;
      speciesError.value = true;
      hospitalNameError.value = true;
      descriptionError.value = true;
      animalImgError.value = true;
    } else {
      if (patientNameController.text.isEmpty) {
        patientNameError.value = true;
      } else if (mobileNoController.text.isEmpty ||
          !GetUtils.isPhoneNumber(mobileNoController.text) ||
          mobileNoController.text.length != 10) {
        mobileNoError.value = true;
      } else if (aadharNoController.text.isEmpty ||
          !GetUtils.isNumericOnly(aadharNoController.text) ||
          aadharNoController.text.length != 12) {
        aadharNoError.value = true;
      } else if (addressController.text.isEmpty) {
        addressError.value = true;
      } else if (admitDateController.value.isEmpty) {
        admitDateError.value = true;
      } else if (statusController.value.isEmpty) {
        statusError.value = true;
      } else if (typeController.value.isEmpty) {
        typeError.value = true;
      } else if (speciesController.value.isEmpty) {
        speciesError.value = true;
      } else if (hospitalNameController.text.isEmpty) {
        hospitalNameError.value = true;
      } else if (descriptionController.text.isEmpty) {
        descriptionError.value = true;
      } else if (animalImgController.isEmpty ||
          !animalImgController.every((file) => GetUtils.isImage(file.path))) {
        animalImgError.value = true;
      } else {
        showLoader.value = true;

        // Format the admit_date to YYYY-MM-DD for MySQL compatibility
        String formattedAdmitDate = admitDateController.value;
        if (admitDateController.value.isNotEmpty) {
          final DateTime parsedDate =
              DateFormat(DateFormatConstants.dd_mm_yyyy1)
                  .parse(admitDateController.value);
          formattedAdmitDate = DateFormat('yyyy-MM-dd').format(parsedDate);
        }

        var map = {
          'patient_name': patientNameController.text.trim(),
          'state': selectedState.value.isEmpty ? null : selectedState.value,
          'district':
              selectedDistrict.value.isEmpty ? null : selectedDistrict.value,
          'city':
              cityController.text.isEmpty ? null : cityController.text.trim(),
          'patient_number': mobileNoController.text.trim(),
          'patient_aadhar': aadharNoController.text.trim(),
          'patient_address': addressController.text.trim(),
          'admit_date': formattedAdmitDate,
          'patient_status': statusController.value.trim(),
          'snake_type': typeController.value.trim(),
          'snake_species': speciesController.value.trim(),
          'hospital_name': hospitalNameController.text.trim(),
          'description': descriptionController.text.trim()
        };

        Map<String, File?> file = {
          for (int i = 0; i < animalImgController.length; i++)
            'patient_image[$i]': animalImgController[i]
        };
        await snakeBiteProvider
            .snakeBite(body: map, files: file)
            .then((response) {
          showLoader.value = false;
          showLoader.refresh();
          if (response?.status == true) {
            patientNameController.clear();
            selectedState.value = "";
            selectedDistrict.value = "";
            selectedStateId = null;
            districtList.clear();

            cityController.clear();
            mobileNoController.clear();
            aadharNoController.clear();
            addressController.clear();
            admitDateController.value = "";
            statusController.value = "";
            typeController.value = "";
            speciesController.value = "";
            hospitalNameController.clear();
            descriptionController.clear();
            animalImgController.clear();
            Get.offAllNamed(Routes.RequestSendScreen);
          } else {
            showLoader.value = false;
          }
        }).catchError((onError) {
          showLoader.value = false;
        });
      }
    }
  }

  onSelectAdmitDate() async {
    FocusManager.instance.primaryFocus?.unfocus();

    var initialDate = DateTime.now();
    if (admitDateController.value != "") {
      initialDate = DateFormat(DateFormatConstants.dd_mm_yyyy1)
          .parse(admitDateController.value);
    }

    var selectedDate = await DateTimePickerHelper.selectDate(
        Get.context!, initialDate, DateTime(3000),
        firstDate: DateTime.now());
    if (selectedDate != "") {
      admitDateError.value = false;
      admitDateController.value = selectedDate.toString();
      admitDateController.refresh();
    }
  }

  Future<void> fetchStates() async {
    final result = await snakeBiteProvider.getStates();
    if (result.isEmpty) return;
    stateList.assignAll(result);
  }

  Future<void> fetchDistricts(int stateId) async {
    final result = await snakeBiteProvider.getDistricts(stateId);
    if (result.isEmpty) return;
    districtList.assignAll(result);
  }
}

var itemReptileSpecies = [
  StringConstants.strVenomous,
  StringConstants.strNonVenomous,
  StringConstants.strSemiVenomous,
];
var itemPatientCondition = [
  StringConstants.strUnderTreatment,
  StringConstants.strDead
];
