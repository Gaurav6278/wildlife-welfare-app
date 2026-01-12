import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/fixtures/routes.dart';
import '../../core/network_utility/controller/network_controller.dart';
import '../../core/utils/string_constants.dart';
import '../model/response_list_model.dart';
import '../provider/animal_entry_provider.dart';
import '../model/state_model.dart';
import '../model/district_model.dart';

class AnimalEntryController extends GetxController {
  final AnimalEntryProvider animalEntryProvider;

  AnimalEntryController({required this.animalEntryProvider});

  RxList<DataList> animalList = <DataList>[].obs;
  List<String> animalName = [];
  var networkController = Get.put(NetworkController());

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
  RxBool isAnimalTypeOther = false.obs;
  TextEditingController animalTypeOtherController = TextEditingController();

  Rx<File> animalImgController = File("").obs;

  FocusNode numberNode = FocusNode();

  // State & District dropdown
  RxList<StateModel> stateList = <StateModel>[].obs;
  RxList<DistrictModel> districtList = <DistrictModel>[].obs;

  RxString selectedState = "".obs;
  RxString selectedDistrict = "".obs;

  int? selectedStateId;

  @override
  void onInit() {
    getAnimalList();
    fetchStates();
    super.onInit();
  }

  void getAnimalList() async {
    showLoader.value = true;
    ResponseListModel? response =
        await animalEntryProvider.getAnimalListData().catchError((onError) {
      showLoader.value = false;
    });

    if (response != null && response.status == true) {
      animalList.addAll(response.dataList ?? []);

      if (animalList.isNotEmpty) {
        for (var element in animalList) {
          animalName.add(element.animalName ?? '');
        }
      }
      showLoader.value = false;
      showLoader.refresh();
      animalList.refresh();
    } else {
      showLoader.value = false;
      showLoader.refresh();
    }
  }

  void insertAnimalEntry() async {
    if (nameController.text.isEmpty &&
        mobileNoController.text.isEmpty &&
        aadharNoController.text.isEmpty &&
        addressController.text.isEmpty &&
        typeController.value.isEmpty &&
        conditionController.value.isEmpty &&
        chargeController.text.isEmpty &&
        animalImgController.value.path.isEmpty) {
      nameError.value = true;
      mobileNoError.value = true;
      aadharNoError.value = true;
      addressError.value = true;
      typeError.value = true;
      conditionError.value = true;
      chargeError.value = true;
      animalImgError.value = true;
    } else {
      if (nameController.text.isEmpty) {
        nameError.value = true;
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
      } else if (typeController.value.isEmpty ||
          (isAnimalTypeOther.value && animalTypeOtherController.text.isEmpty)) {
        typeError.value = true;
      } else if (conditionController.value.isEmpty) {
        conditionError.value = true;
      } else if (chargeController.text.isEmpty ||
          !GetUtils.isNumericOnly(chargeController.text)) {
        chargeError.value = true;
      } else if (animalImgController.value.path.isEmpty ||
          !GetUtils.isImage(animalImgController.value.path)) {
        animalImgError.value = true;
      } else {
        if (conditionController.value == StringConstants.strInjured ||
            conditionController.value == StringConstants.strDead) {
          if (descriptionController.text.isEmpty) {
            descriptionError.value = true;
          } else {
            showLoader.value = true;

            String rescuedAnimalType = isAnimalTypeOther.value
                ? animalTypeOtherController.text.trim()
                : typeController.value.trim();

            var map = {
              'caller_name': nameController.text.trim(),
              'caller_number': mobileNoController.text.trim(),
              'caller_address': addressController.text.trim(),
              'caller_aadhar_number': aadharNoController.text.trim(),
              'state': selectedState.value,
              'district': selectedDistrict.value,
              'city': cityController.text.trim(),
              'rescued_animal_type': rescuedAnimalType,
              'animal_condition': conditionController.value.trim(),
              'animal_description': descriptionController.text.trim(),
              'charges': chargeController.text.trim()
            };

            Map<String, File?> file = {
              'animal_image': animalImgController.value
            };
            await animalEntryProvider
                .animalEntry(body: map, files: file)
                .then((response) {
              print(response);
              showLoader.value = false;
              showLoader.refresh();
              if (response?.status == true) {
                Get.offAllNamed(Routes.RequestSendScreen);
              }
            }).catchError((onError) {
              showLoader.value = false;
            });
          }
        } else {
          showLoader.value = true;

          String rescuedAnimalType = isAnimalTypeOther.value
              ? animalTypeOtherController.text.trim()
              : typeController.value.trim();

          var map = {
            'caller_name': nameController.text.trim(),
            'caller_number': mobileNoController.text.trim(),
            'caller_address': addressController.text.trim(),
            'caller_aadhar_number': aadharNoController.text.trim(),
            'state': selectedState.value,
            'district': selectedDistrict.value,
            'city': cityController.text.trim(),
            'rescued_animal_type': rescuedAnimalType,
            'animal_condition': conditionController.value.trim(),
            'animal_description': descriptionController.text.trim(),
            'charges': chargeController.text.trim()
          };

          Map<String, File?> file = {'animal_image': animalImgController.value};
          await animalEntryProvider
              .animalEntry(body: map, files: file)
              .then((response) {
            print(response);
            showLoader.value = false;
            showLoader.refresh();
            if (response?.status == true) {
              Get.offAllNamed(Routes.RequestSendScreen);
            }
          }).catchError((onError) {
            showLoader.value = false;
          });
        }
      }
    }
  }

  Future<void> fetchStates() async {
    final result = await animalEntryProvider.getStates();
    if (result.isEmpty) return;
    stateList.assignAll(result);
  }

  Future<void> fetchDistricts(int stateId) async {
    final result = await animalEntryProvider.getDistricts(stateId);
    if (result.isEmpty) return;
    districtList.assignAll(result);
  }
}

var itemAnimalType = [
  StringConstants.strDeer,
  StringConstants.strTiger,
  StringConstants.strPangolin,
  StringConstants.strPorcupine,
  StringConstants.strCivatCat,
  StringConstants.strEagle,
  StringConstants.strLocalAnimal,
];
var itemAnimalCondition = [
  StringConstants.strGood,
  StringConstants.strInjured,
  StringConstants.strDead
];
