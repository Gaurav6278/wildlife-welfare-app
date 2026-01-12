import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../core/common_ui/date_picker_helper.dart';
import '../../core/fixtures/routes.dart';
import '../../core/utils/string_constants.dart';
import '../provider/forest_panchnama_provider.dart';
import 'package:wildlife_welfare/core/common_ui/local_storage.dart';

class ForestPanchnamaController extends GetxController {
  final ForestPanchnamaProvider forestPanchnamaProvider;

  // New parameters
  final String? panchnamaFor;
  final String? snakeId;
  final String? animalId;

  ForestPanchnamaController({
    required this.forestPanchnamaProvider,
    this.panchnamaFor,
    this.snakeId,
    this.animalId,
  });

  RxBool showLoader = false.obs;

  RxBool nameError = false.obs;
  RxBool departmentError = false.obs;
  RxBool officerError = false.obs;
  RxBool locationError = false.obs;
  RxBool dateError = false.obs;
  RxBool descriptionError = false.obs;
  RxBool imgError = false.obs;

  TextEditingController nameController = TextEditingController();
  TextEditingController departmentController = TextEditingController();
  TextEditingController officerController = TextEditingController();
  TextEditingController locationController = TextEditingController();
  RxString dateController = "".obs;
  TextEditingController descriptionController = TextEditingController();

  Rx<File> imgController = File("").obs;

  FocusNode numberNode = FocusNode();

  @override
  void onInit() {
    // Initialize nameController with authenticated user's name
    nameController.text = Prefs.read(Prefs.Name) ?? "";
    super.onInit();
  }

  void insertForestEntry() async {
    if (panchnamaFor == null ||
        (panchnamaFor != 'animal' && panchnamaFor != 'snake')) {
      Get.snackbar(
        'Warning',
        'For adding panchnama you have to add it from Animal Entry or Reptile Entry',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return;
    }

    if (nameController.text.isEmpty &&
        departmentController.text.isEmpty &&
        officerController.text.isEmpty &&
        locationController.text.isEmpty &&
        dateController.value.isEmpty &&
        descriptionController.text.isEmpty &&
        imgController.value.path.isEmpty) {
      nameError.value = true;
      departmentError.value = true;
      officerError.value = true;
      locationError.value = true;
      dateError.value = true;
      descriptionError.value = true;
      imgError.value = true;
    } else {
      if (nameController.text.isEmpty) {
        nameError.value = true;
      } else if (departmentController.text.isEmpty) {
        departmentError.value = true;
      } else if (officerController.text.isEmpty) {
        officerError.value = true;
      } else if (locationController.text.isEmpty) {
        locationError.value = true;
      } else if (dateController.value.isEmpty) {
        dateError.value = true;
      } else if (descriptionController.text.isEmpty) {
        descriptionError.value = true;
      } else if (imgController.value.path.isEmpty ||
          !GetUtils.isImage(imgController.value.path)) {
        imgError.value = true;
      } else {
        showLoader.value = true;

        var map = {
          'rescurer_name': nameController.text.trim(),
          'forest_department_name': departmentController.text.trim(),
          'date': dateController.value.trim(),
          'location': locationController.text.trim(),
          'staff_name': officerController.text.trim(),
          'description': descriptionController.text.trim(),
          'panchnama_for': panchnamaFor,
          'snake_id': snakeId,
          'animal_id': animalId,
        };

        Map<String, File?> file = {'panchnama_image': imgController.value};
        await forestPanchnamaProvider
            .forestPanchnama(body: map, files: file)
            .then((response) {
          showLoader.value = false;
          if (response?.status == true) {
            Get.offAllNamed(Routes.RequestSendScreen);
          }
        }).catchError((onError) {
          showLoader.value = false;
        });
      }
    }
  }

  onSelectStartDate() async {
    FocusManager.instance.primaryFocus?.unfocus();

    var initialDate = DateTime.now();
    if (dateController.value != "") {
      initialDate = DateFormat(DateFormatConstants.dd_mm_yyyy)
          .parse(dateController.value);
    }

    var selectedDate = await DateTimePickerHelper.selectDate(
        Get.context!, initialDate, DateTime(3000),
        firstDate: DateTime.now());
    if (selectedDate != "") {
      dateError.value = false;
      dateController.value = selectedDate.toString();
      dateController.refresh();
    }
  }
}
