import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wildlife_welfare/core/common_ui/local_storage.dart';

import '../../core/fixtures/routes.dart';
import '../../core/utils/string_constants.dart';
import '../model/response_list_model.dart';
import '../provider/road_kills_provider.dart';

import '../model/state_model.dart';
import '../model/district_model.dart';

class RoadKillsController extends GetxController {
  final RoadKillsProvider roadKillsProvider;

  RoadKillsController({required this.roadKillsProvider});

  RxList<DataList> reptileList = <DataList>[].obs;
  RxString reptileTypeController = "".obs;
  RxBool reptileError = false.obs;
  List<String> reptileName = [];

  RxString speciesController = "".obs;
  RxBool speciesError = false.obs;

  RxList<DataList> animalList = <DataList>[].obs;
  RxString animalTypeController = "".obs;
  RxBool animalError = false.obs;
  List<String> animalName = [];

  RxBool showLoader = false.obs;

  RxBool nameError = false.obs;
  RxBool typeError = false.obs;
  RxBool descriptionError = false.obs;
  RxBool imgError = false.obs;

  TextEditingController nameController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  RxString typeController = "".obs;
  TextEditingController descriptionController = TextEditingController();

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
    nameController.text = Prefs.read(Prefs.Name) ?? "";
    getAnimalList();
    getReptileList();
    fetchStates();
    super.onInit();
  }

  void getAnimalList() async {
    showLoader.value = true;
    ResponseListModel? response =
        await roadKillsProvider.getAnimalListData().catchError((onError) {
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

  void getReptileList() async {
    ResponseListModel? response =
        await roadKillsProvider.getReptileListData().catchError((onError) {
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

  void insertRoadKillsEntry() async {
    if (nameController.text.isEmpty &&
        typeController.value.isEmpty &&
        descriptionController.text.isEmpty &&
        imgController.value.path.isEmpty) {
      nameError.value = true;
      typeError.value = true;
      descriptionError.value = true;
      imgError.value = true;
    } else {
      if (nameController.text.isEmpty) {
        nameError.value = true;
      } else if (typeController.value.isEmpty) {
        typeError.value = true;
      } else if (typeController.value == StringConstants.strAnimal &&
          animalTypeController.value.isEmpty) {
        animalError.value = true;
      } else if (typeController.value == StringConstants.strReptile &&
          reptileTypeController.value.isEmpty) {
        reptileError.value = true;
      } else if (typeController.value == StringConstants.strReptile &&
          reptileTypeController.value == "Snakes" &&
          speciesController.value.isEmpty) {
        speciesError.value = true;
      } else if (descriptionController.text.isEmpty) {
        descriptionError.value = true;
      } else if (imgController.value.path.isEmpty ||
          !GetUtils.isImage(imgController.value.path)) {
        imgError.value = true;
      } else {
        showLoader.value = true;

        // Retrieve user_id from local storage
        String? userId =
            await Prefs.read(Prefs.UserId); // Adjust key as per your storage

        // Add user_id to the request payload
        var map = {
          'user_id': userId ?? '', // Send empty string if userId is null
          'rescuer_name': nameController.text.trim(),
          'state': selectedState.value.isEmpty ? null : selectedState.value,
          'district':
              selectedDistrict.value.isEmpty ? null : selectedDistrict.value,

          'city':
              cityController.text.isEmpty ? null : cityController.text.trim(),
          'rescued_type': typeController.value.trim(),
          'rescued_animal': typeController.value == StringConstants.strAnimal
              ? animalTypeController.value
              : reptileTypeController.value,
          'rescued_species':
              (typeController.value == StringConstants.strReptile &&
                      reptileTypeController.value == "Snakes")
                  ? speciesController.value
                  : '',
          'description': descriptionController.text.trim(),
        };

        Map<String, File?> file = {'image': imgController.value};
        await roadKillsProvider
            .roadKillsEntry(body: map, files: file)
            .then((response) {
          showLoader.value = false;
          showLoader.refresh();
          if (response?.status == true) {
            nameController.clear();
            selectedState.value = "";
            selectedDistrict.value = "";
            selectedStateId = null;
            districtList.clear();
            cityController.clear();
            typeController.value = "";
            animalTypeController.value = "";
            reptileTypeController.value = "";
            speciesController.value = "";
            descriptionController.clear();
            imgController.value = File("");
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

  Future<void> fetchStates() async {
    final result = await roadKillsProvider.getStates();
    if (result.isEmpty) return;
    stateList.assignAll(result);
  }

  Future<void> fetchDistricts(int stateId) async {
    final result = await roadKillsProvider.getDistricts(stateId);
    if (result.isEmpty) return;
    districtList.assignAll(result);
  }
}

var itemType = [StringConstants.strAnimal, StringConstants.strReptile];
