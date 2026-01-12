import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'dart:io';
import 'dart:typed_data';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';

import '../../core/network_utility/controller/network_controller.dart';
import '../../core/utils/string_constants.dart';
import '../model/animal_list_model_response.dart';
import '../provider/forest_panchnama_list_provider.dart';

class FetchForestPanchnamaController extends GetxController {
  final FetchForestPanchnamaProvider forestPanchnamaProvider;

  FetchForestPanchnamaController({required this.forestPanchnamaProvider});

  RxBool showLoader = false.obs;
  RxList<AnimalDataList> snakeBiteList = <AnimalDataList>[].obs;
  RxList<AnimalDataList> filteredPanchnamaList = <AnimalDataList>[].obs;
  ScrollController listController = ScrollController();
  RxInt start = 0.obs;
  RxBool loadMore = false.obs;
  final int length = 15;
  RxInt totalNumberOfRecord = 0.obs;
  RxString checkLogin = "".obs;
  var networkController = Get.put(NetworkController());

  // Filter variables
  RxString filterRescurerName = "".obs;
  RxString filterForestDepartmentName = "".obs;
  Rxn<DateTime> filterDate = Rxn<DateTime>();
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
        await forestPanchnamaProvider.fetchPanchnamaList().catchError((onError) {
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
    filteredPanchnamaList.clear();
    filteredPanchnamaList.addAll(snakeBiteList.where((panchnama) {
      bool matchesRescurerName = filterRescurerName.value.isEmpty ||
          (panchnama.rescurerName ?? '')
              .toLowerCase()
              .contains(filterRescurerName.value.toLowerCase());
      bool matchesForestDepartmentName = filterForestDepartmentName.value.isEmpty ||
          (panchnama.forestDepartmentName ?? '')
              .toLowerCase()
              .contains(filterForestDepartmentName.value.toLowerCase());
      bool matchesDate = filterDate.value == null ||
          (panchnama.date != null &&
              _parseDate(panchnama.date!).isAtSameMomentAs(DateTime(
                  filterDate.value!.year,
                  filterDate.value!.month,
                  filterDate.value!.day)));
      bool matchesMonthYear = true;
      if (filterMonth.value != null && filterYear.value != null) {
        if (panchnama.date == null) return false;
        DateTime updated = _parseDate(panchnama.date!);
        matchesMonthYear = updated.month == filterMonth.value && updated.year == filterYear.value;
      } else if (filterMonth.value != null || filterYear.value != null) {
        matchesMonthYear = false;
      }

      if (filterDate.value != null) {
        return matchesRescurerName && matchesForestDepartmentName && matchesDate;
      } else if (filterMonth.value != null && filterYear.value != null) {
        return matchesRescurerName && matchesForestDepartmentName && matchesMonthYear;
      } else {
        return matchesRescurerName && matchesForestDepartmentName;
      }
    }).toList());
    print("Filtered list count: ${filteredPanchnamaList.length}");
    filteredPanchnamaList.refresh();
  }

  void applyFiltersWithMonthYear({int? month, int? year}) {
    if (filterDate.value != null) {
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
    filterRescurerName.value = '';
    filterForestDepartmentName.value = '';
    filterDate.value = null;
    filterMonth.value = null;
    filterYear.value = null;
    filteredPanchnamaList.assignAll(snakeBiteList);
    filteredPanchnamaList.refresh();
  }

  void exportPDF() async {
    showLoader.value = true;
    Map<String, dynamic> filters = {};
    if (filterRescurerName.value.isNotEmpty) {
      filters['rescurer_name'] = filterRescurerName.value;
    }
    if (filterForestDepartmentName.value.isNotEmpty) {
      filters['forest_department_name'] = filterForestDepartmentName.value;
    }
    if (filterDate.value != null) {
      filters['date'] = DateFormat('yyyy-MM-dd').format(filterDate.value!);
    } else if (filterMonth.value != null && filterYear.value != null) {
      filters['month'] = filterMonth.value.toString();
      filters['year'] = filterYear.value.toString();
    }
    print("Exporting PDF with filters: $filters");

    Uint8List? pdfBytes = await forestPanchnamaProvider.exportPanchnamaPDF(filters: filters);
    if (pdfBytes != null) {
      Directory tempDir = await getTemporaryDirectory();
      String filePath = '${tempDir.path}/panchnama_entries.pdf';
      File file = await File(filePath).writeAsBytes(pdfBytes);
      OpenFile.open(filePath);
    } else {
      Get.snackbar('Error', 'Failed to export PDF');
    }
    showLoader.value = false;
  }
}