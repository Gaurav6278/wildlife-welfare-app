import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/fixtures/routes.dart';
import '../../core/utils/string_constants.dart';
import '../model/district_model.dart';
import '../model/response_list_model.dart';
import '../model/state_model.dart';
import '../provider/reptile_entry_provider.dart';
import '../model/snake_species_list_model.dart';

class ReptileEntryController extends GetxController {
  final ReptileEntryProvider reptileEntryProvider;

  ReptileEntryController({required this.reptileEntryProvider});

  RxString speciesController = "".obs;
  RxBool speciesError = false.obs;
  TextEditingController speciesTextController = TextEditingController();
  RxBool speciesTextError = false.obs;

  RxList<SnakeSpeciesData> snakeSpeciesNames = <SnakeSpeciesData>[].obs;
  RxString selectedSnakeSpeciesName = "".obs;
  RxBool snakeSpeciesNameError = false.obs;
  RxBool isSnakeSpeciesOther = false.obs;
  TextEditingController snakeSpeciesOtherController = TextEditingController();

  RxList<DataList> reptileList = <DataList>[].obs;
  List<String> reptileName = [];
  RxBool showLoader = false.obs;

  RxBool nameError = false.obs;
  RxBool mobileNoError = false.obs;
  RxBool aadharNoError = false.obs;
  RxBool addressError = false.obs;
  RxBool typeError = false.obs;
  RxBool conditionError = false.obs;
  RxBool chargeError = false.obs;
  RxBool descriptionError = false.obs;
  RxBool animalImgError = false.obs;

  TextEditingController nameController = TextEditingController();
  TextEditingController mobileNoController = TextEditingController();
  TextEditingController aadharNoController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  RxString typeController = "".obs;
  RxString conditionController = "".obs;
  TextEditingController descriptionController = TextEditingController();
  TextEditingController chargeController = TextEditingController();

  Rx<File> imgController = File("").obs;

  FocusNode numberNode = FocusNode();

  // State & District dropdown
  RxList<StateModel> stateList = <StateModel>[].obs;
  RxList<DistrictModel> districtList = <DistrictModel>[].obs;

  RxString selectedState = "".obs;
  RxString selectedDistrict = "".obs;

  int? selectedStateId;

  @override
  void onInit() {
    getReptileList();
    fetchStates();
    super.onInit();
  }

  void getReptileList() async {
    showLoader.value = true;
    ResponseListModel? response =
        await reptileEntryProvider.getReptileListData().catchError((onError) {
      showLoader.value = false;
    });

    if (response != null && response.status == true) {
      reptileList.addAll(response.dataList ?? []);

      if (reptileList.isNotEmpty) {
        for (var element in reptileList) {
          reptileName.add(element.reptileName ?? '');
        }
      }
      showLoader.value = false;
      showLoader.refresh();
      reptileList.refresh();
    } else {
      showLoader.value = false;
      showLoader.refresh();
    }
  }

  void insertReptileEntry() async {
    // Basic check if all fields are empty to mark all errors
    if (nameController.text.isEmpty &&
        mobileNoController.text.isEmpty &&
        aadharNoController.text.isEmpty &&
        addressController.text.isEmpty &&
        typeController.value.isEmpty &&
        conditionController.value.isEmpty &&
        chargeController.text.isEmpty &&
        imgController.value.path.isEmpty) {
      nameError.value = true;
      mobileNoError.value = true;
      aadharNoError.value = true;
      addressError.value = true;
      typeError.value = true;
      conditionError.value = true;
      chargeError.value = true;
      animalImgError.value = true;
      if (conditionController.value == StringConstants.strInjured ||
          conditionController.value == StringConstants.strDead) {
        descriptionError.value = true;
      }
      if (typeController.value == "Snakes") {
        speciesError.value = true;
        snakeSpeciesNameError.value = true;
      } else if (typeController.value.isNotEmpty) {
        speciesTextError.value = true;
      }
      return;
    }

    // Field specific validations
    if (nameController.text.isEmpty) {
      nameError.value = true;
      return;
    }
    if (mobileNoController.text.isEmpty ||
        !GetUtils.isPhoneNumber(mobileNoController.text) ||
        mobileNoController.text.length != 10) {
      mobileNoError.value = true;
      return;
    }
    if (aadharNoController.text.isEmpty ||
        !GetUtils.isNumericOnly(aadharNoController.text) ||
        aadharNoController.text.length != 12) {
      aadharNoError.value = true;
      return;
    }
    if (addressController.text.isEmpty) {
      addressError.value = true;
      return;
    }
    if (typeController.value.isEmpty) {
      typeError.value = true;
      return;
    }
    if (conditionController.value.isEmpty) {
      conditionError.value = true;
      return;
    }
    if (chargeController.text.isEmpty ||
        !GetUtils.isNumericOnly(chargeController.text)) {
      chargeError.value = true;
      return;
    }
    if (imgController.value.path.isEmpty ||
        !GetUtils.isImage(imgController.value.path)) {
      animalImgError.value = true;
      return;
    }

    // Snake specific validations
    if (typeController.value == "Snakes") {
      if (speciesController.value.isEmpty) {
        speciesError.value = true;
        return;
      }
      if (selectedSnakeSpeciesName.value.isEmpty) {
        snakeSpeciesNameError.value = true;
        return;
      }
      if (isSnakeSpeciesOther.value &&
          snakeSpeciesOtherController.text.trim().isEmpty) {
        snakeSpeciesNameError.value = true;
        return;
      }
    } else if (typeController.value.isNotEmpty &&
        speciesTextController.text.isEmpty) {
      speciesTextError.value = true;
      return;
    }

    // If injured or dead, description is required
    if (conditionController.value == StringConstants.strInjured ||
        conditionController.value == StringConstants.strDead) {
      if (descriptionController.text.isEmpty) {
        descriptionError.value = true;
        return;
      }
    }

    // Prepare submission payload map
    showLoader.value = true;
    var map = {
      'caller_name': nameController.text.trim(),
      'caller_number': mobileNoController.text.trim(),
      'caller_address': addressController.text.trim(),
      'caller_aadhar_number': aadharNoController.text.trim(),
      'state': selectedState.value.isEmpty ? null : selectedState.value,
      'district':
          selectedDistrict.value.isEmpty ? null : selectedDistrict.value,
      'city': cityController.text.isEmpty ? null : cityController.text.trim(),
      'rescued_reptile_type': typeController.value.trim(),
      'rescued_reptile_species': typeController.value == "Snakes"
          ? speciesController.value
          : speciesTextController.text.trim(),
      'snake_species_name': typeController.value == "Snakes"
          ? (isSnakeSpeciesOther.value
              ? snakeSpeciesOtherController.text.trim()
              : selectedSnakeSpeciesName.value.trim())
          : "",
      'reptile_condition': conditionController.value.trim(),
      'reptile_description': descriptionController.text.trim(),
      'charges': chargeController.text.trim(),
    };

    Map<String, File?> file = {'reptile_image': imgController.value};

    // Call provider to send data
    await reptileEntryProvider
        .reptileEntry(body: map, files: file)
        .then((response) {
      showLoader.value = false;
      showLoader.refresh();
      if (response?.status == true) {
        // Clear all fields on success
        nameController.clear();
        mobileNoController.clear();
        aadharNoController.clear();
        addressController.clear();
        selectedState.value = "";
        selectedDistrict.value = "";
        selectedStateId = null;
        districtList.clear();
        cityController.clear();
        typeController.value = "";
        speciesController.value = "";
        speciesTextController.clear();
        selectedSnakeSpeciesName.value = "";
        snakeSpeciesOtherController.clear();
        isSnakeSpeciesOther.value = false;
        conditionController.value = "";
        descriptionController.clear();
        chargeController.clear();
        imgController.value = File("");
        Get.offAllNamed(Routes.RequestSendScreen);
      }
    }).catchError((onError) {
      showLoader.value = false;
    });
  }

  void fetchAndSetSnakeSpeciesNameList(String species) async {
    showLoader.value = true;
    final result = await reptileEntryProvider.fetchSnakeSpeciesList(species);
    showLoader.value = false;
    if (result != null && result.status && result.data.isNotEmpty) {
      snakeSpeciesNames.assignAll(result.data);
      selectedSnakeSpeciesName.value = "";
      isSnakeSpeciesOther.value = false;
      snakeSpeciesOtherController.clear();
    } else {
      snakeSpeciesNames.clear();
    }
  }

  Future<void> fetchStates() async {
    final result = await reptileEntryProvider.getStates();
    if (result.isEmpty) return;
    stateList.assignAll(result);
  }

  Future<void> fetchDistricts(int stateId) async {
    final result = await reptileEntryProvider.getDistricts(stateId);
    if (result.isEmpty) return;
    districtList.assignAll(result);
  }
}
