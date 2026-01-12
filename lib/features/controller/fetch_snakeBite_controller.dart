import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'dart:io';
import 'dart:typed_data';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';

import '../../core/common_ui/date_picker_helper.dart';
import '../../core/network_utility/controller/network_controller.dart';
import '../../core/utils/string_constants.dart';
import '../model/animal_list_model_response.dart';
import '../provider/snake_bite_list_provider.dart';

class FetchSnakeBiteController extends GetxController {
  final SnakeBiteListProvider snakeBiteListProvider;

  FetchSnakeBiteController({required this.snakeBiteListProvider});

  RxBool showLoader = false.obs;
  RxList<AnimalDataList> snakeBiteList = <AnimalDataList>[].obs;
  RxList<AnimalDataList> filteredSnakeBiteList = <AnimalDataList>[].obs;
  ScrollController listController = ScrollController();
  RxInt start = 0.obs;
  RxBool loadMore = false.obs;
  final int length = 15;
  RxInt totalNumberOfRecord = 0.obs;
  RxString checkLogin = "".obs;
  var networkController = Get.put(NetworkController());

  // Filter variables
  RxString filterPatientName = "".obs;
  RxString filterSnakeType = "".obs;
  Rxn<DateTime> filterAdmitDate = Rxn<DateTime>();
  Rxn<DateTime> filterDischargeDate = Rxn<DateTime>();
  RxnInt filterMonth = RxnInt();
  RxnInt filterYear = RxnInt();

  List<int> get availableYears =>
      List.generate(21, (index) => DateTime.now().year - 15 + index);

  @override
  void onInit() {
    super.onInit();
    listController.addListener(pagination);
    fetchAnimalList();
    print("Internet connection is ${networkController.connectionStatus.value}");
  }

  void pagination() {
    if ((listController.position.pixels ==
        listController.position.maxScrollExtent)) {
      if (totalNumberOfRecord.value > start.value) {
        loadMore.value = true;
        start.value += length;
        print("start.value<<<<${start.value}");
        fetchAnimalList();
      }
    }
  }

  void onRefresh() async {
    fetchAnimalList(isFromRefresh: true);
  }

  void fetchAnimalList({bool isFromRefresh = false}) async {
    if (isFromRefresh) {
      start.value = 0;
      start.refresh();
    }

    if (loadMore.value == false) {
      showLoader.value = true;
      showLoader.refresh();
    }

    AnimalListModelResponse? response =
        await snakeBiteListProvider.fetchSnakeBiteList().catchError((onError) {
      showLoader.value = false;
      loadMore.value = false;
    });

    if (response != null && response.status == true) {
      if (isFromRefresh) {
        snakeBiteList.clear();
      }
      snakeBiteList.addAll(response.list ?? []);
      applyFilters();
      showLoader.value = false;
      loadMore.value = false;
      showLoader.refresh();
      snakeBiteList.refresh();
    } else {
      showLoader.value = false;
      loadMore.value = false;
    }
  }

  void applyFilters() {
    filteredSnakeBiteList.clear();
    filteredSnakeBiteList.addAll(snakeBiteList.where((snakeBite) {
      bool matchesName = filterPatientName.value.isEmpty ||
          (snakeBite.patientName ?? '')
              .toLowerCase()
              .contains(filterPatientName.value.toLowerCase());
      bool matchesSnakeType = filterSnakeType.value.isEmpty ||
          (snakeBite.snakeType ?? '')
              .toLowerCase()
              .contains(filterSnakeType.value.toLowerCase());
      bool matchesDate = filterAdmitDate.value == null ||
          (snakeBite.admitDate != null &&
              _parseDate(snakeBite.admitDate!).isAtSameMomentAs(DateTime(
                  filterAdmitDate.value!.year,
                  filterAdmitDate.value!.month,
                  filterAdmitDate.value!.day)));
      bool matchesDischargeDate = filterDischargeDate.value == null ||
          (snakeBite.dischargeDate != null &&
              _parseDate(snakeBite.dischargeDate!).isAtSameMomentAs(DateTime(
                  filterDischargeDate.value!.year,
                  filterDischargeDate.value!.month,
                  filterDischargeDate.value!.day)));
      bool matchesMonthYear = true;
      if (filterMonth.value != null && filterYear.value != null) {
        if (snakeBite.admitDate == null) return false;
        DateTime updated = _parseDate(snakeBite.admitDate!);
        matchesMonthYear = updated.month == filterMonth.value && updated.year == filterYear.value;
      } else if (filterMonth.value != null || filterYear.value != null) {
        matchesMonthYear = false;
      }

      if (filterAdmitDate.value != null || filterDischargeDate.value != null) {
        return matchesName && matchesSnakeType && matchesDate && matchesDischargeDate;
      } else if (filterMonth.value != null && filterYear.value != null) {
        return matchesName && matchesSnakeType && matchesMonthYear;
      } else {
        return matchesName && matchesSnakeType;
      }
    }).toList());
    print("Filtered list count: ${filteredSnakeBiteList.length}");
    filteredSnakeBiteList.refresh();
  }

  void applyFiltersWithMonthYear({int? month, int? year}) {
    if (filterAdmitDate.value != null || filterDischargeDate.value != null) {
      filterMonth.value = null;
      filterYear.value = null;
    } else {
      filterMonth.value = month;
      filterYear.value = year;
    }
    applyFilters();
  }

  DateTime _parseDate(String dateString) {
    try {
      final parsedDate = DateFormat('yyyy-MM-dd').parse(dateString);
      return DateTime(parsedDate.year, parsedDate.month, parsedDate.day);
    } catch (e) {
      print("Error parsing date: $dateString, Error: $e");
      return DateTime(1970, 1, 1);
    }
  }

  void clearFilters() {
    filterPatientName.value = '';
    filterSnakeType.value = '';
    filterAdmitDate.value = null;
    filterDischargeDate.value = null;
    filterMonth.value = null;
    filterYear.value = null;
    filteredSnakeBiteList.assignAll(snakeBiteList);
    filteredSnakeBiteList.refresh();
  }

  void exportPDF() async {
    showLoader.value = true;
    Map<String, dynamic> filters = {};
    if (filterPatientName.value.isNotEmpty) {
      filters['patient_name'] = filterPatientName.value;
    }
    if (filterSnakeType.value.isNotEmpty) {
      filters['snake_type'] = filterSnakeType.value;
    }
    if (filterAdmitDate.value != null) {
      filters['admit_date'] = DateFormat('yyyy-MM-dd').format(filterAdmitDate.value!);
    } else if (filterMonth.value != null && filterYear.value != null) {
      filters['month'] = filterMonth.value.toString();
      filters['year'] = filterYear.value.toString();
    }
    if (filterDischargeDate.value != null) {
      filters['discharge_date'] = DateFormat('yyyy-MM-dd').format(filterDischargeDate.value!);
    }
    print("Exporting PDF with filters: $filters");

    Uint8List? pdfBytes = await snakeBiteListProvider.exportSnakeBitePDF(filters: filters);
    if (pdfBytes != null) {
      Directory tempDir = await getTemporaryDirectory();
      String filePath = '${tempDir.path}/snakebite_entries.pdf';
      File file = await File(filePath).writeAsBytes(pdfBytes);
      OpenFile.open(filePath);
    } else {
      Get.snackbar('Error', 'Failed to export PDF');
    }
    showLoader.value = false;
  }

  onSelectDischargeDate({required String admitDate, int? snakeId}) async {
    FocusManager.instance.primaryFocus?.unfocus();

    DateTime firstDate;
    try {
      firstDate = DateFormat('yyyy-MM-dd').parse(admitDate);
    } catch (e) {
      print("Error parsing admitDate: $admitDate, Error: $e");
      firstDate = DateTime.now();
    }

    DateTime initialDate = firstDate.isAfter(DateTime.now()) ? firstDate : DateTime.now();

    var selectedDate = await DateTimePickerHelper.selectDate(
        Get.context!, initialDate, DateTime(3000),
        firstDate: firstDate);

    if (selectedDate != null && selectedDate.isNotEmpty && snakeId != null) {
      String formattedDischargeDate;
      try {
        final parsedDate = DateFormat('dd-MM-yyyy').parse(selectedDate);
        formattedDischargeDate = DateFormat('yyyy-MM-dd').format(parsedDate);
      } catch (e) {
        print("Error parsing selectedDate: $selectedDate, Error: $e");
        Get.snackbar('Error', 'Invalid date format selected');
        return;
      }

      var map = {
        'discharge_date': formattedDischargeDate,
      };
      await snakeBiteListProvider
          .putDischargeDate(body: map, snake_id: snakeId)
          .catchError((onError) {
        showLoader.value = false;
        loadMore.value = false;
        Get.snackbar('Error', 'Failed to update discharge date');
      }).then((response) {
        if (response != null && response.status == true) {
          fetchAnimalList(isFromRefresh: true);
        } else {
          showLoader.value = false;
          Get.snackbar('Error', 'Failed to update discharge date');
        }
      });
    } else {
      if (selectedDate == null || selectedDate.isEmpty) {
        Get.snackbar('Error', 'No date selected');
      }
      if (snakeId == null) {
        Get.snackbar('Error', 'Invalid snake bite ID');
      }
    }
  }
}