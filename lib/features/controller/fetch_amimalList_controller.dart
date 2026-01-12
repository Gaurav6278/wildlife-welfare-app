import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'dart:io';
import 'dart:typed_data';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import '../../core/network_utility/controller/network_controller.dart';
import '../model/animal_list_model_response.dart';
import '../provider/animal_list_provider.dart';

class FetchAnimalListController extends GetxController {
  final AnimalListProvider animalListingProvider;
  FetchAnimalListController({required this.animalListingProvider});
  RxBool showLoader = false.obs;
  RxList<AnimalDataList> animalList = <AnimalDataList>[].obs;
  RxList<AnimalDataList> filteredAnimalList = <AnimalDataList>[].obs;
  ScrollController listController = ScrollController();
  RxInt start = 0.obs;
  RxBool loadMore = false.obs;
  final int length = 15;
  RxInt totalNumberOfRecord = 0.obs;
  RxString checkLogin = "".obs;
  var networkController = Get.put(NetworkController());

  // Filter variables
  RxString filterCallerName = "".obs;
  RxString filterAnimalSpecies = "".obs;
  Rxn<DateTime> filterUpdatedDate = Rxn<DateTime>();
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
        await animalListingProvider.fetchAnimalList().catchError((onError) {
      showLoader.value = false;
      loadMore.value = false;
    });
    if (response != null && response.status == true) {
      if (isFromRefresh) {
        animalList.clear();
      }
      animalList.addAll(response.list ?? []);
      applyFilters(); // call to apply filtering
      showLoader.value = false;
      loadMore.value = false;
      showLoader.refresh();
      animalList.refresh();
    } else {
      showLoader.value = false;
      loadMore.value = false;
    }
  }

  void applyFilters() {
    filteredAnimalList.clear();
    filteredAnimalList.addAll(animalList.where((animal) {
      bool matchesName = filterCallerName.value.isEmpty ||
          (animal.callerName ?? '')
              .toLowerCase()
              .contains(filterCallerName.value.toLowerCase());
      bool matchesSpecies = filterAnimalSpecies.value.isEmpty ||
          (animal.rescuedAnimalType ?? '')
              .toLowerCase()
              .contains(filterAnimalSpecies.value.toLowerCase());
      bool matchesDate = filterUpdatedDate.value == null ||
          (animal.updatedAt != null &&
              _parseDate(animal.updatedAt!).isAtSameMomentAs(DateTime(
                  filterUpdatedDate.value!.year,
                  filterUpdatedDate.value!.month,
                  filterUpdatedDate.value!.day)));

      bool matchesMonthYear = true;
      if (filterMonth.value != null && filterYear.value != null) {
        if (animal.updatedAt == null) return false;
        DateTime updated = _parseDate(animal.updatedAt!);
        matchesMonthYear = updated.month == filterMonth.value &&
            updated.year == filterYear.value;
      } else if (filterMonth.value != null || filterYear.value != null) {
        matchesMonthYear = false; // If only one is selected, ignore
      }

      // Only one of date or month/year should be used
      if (filterUpdatedDate.value != null) {
        return matchesName && matchesSpecies && matchesDate;
      } else if (filterMonth.value != null && filterYear.value != null) {
        return matchesName && matchesSpecies && matchesMonthYear;
      } else {
        return matchesName && matchesSpecies;
      }
    }).toList());

    filteredAnimalList.refresh();
  }

  void applyFiltersWithMonthYear({int? month, int? year}) {
    // If date is selected, ignore month/year
    if (filterUpdatedDate.value != null) {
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
      final parsedDate = DateTime.parse(dateString);
      return DateTime(parsedDate.year, parsedDate.month, parsedDate.day);
    } catch (e) {
      return DateTime(1970, 1, 1);
    }
  }

  void clearFilters() {
    filterCallerName.value = '';
    filterAnimalSpecies.value = '';
    filterUpdatedDate.value = null;
    filterMonth.value = null;
    filterYear.value = null;
    filteredAnimalList.assignAll(animalList);
    filteredAnimalList.refresh();
  }

  void exportPDF() async {
    showLoader.value = true;
    Map<String, dynamic> filters = {};

    if (filterCallerName.value.isNotEmpty) {
      filters['caller_name'] = filterCallerName.value;
    }
    if (filterAnimalSpecies.value.isNotEmpty) {
      filters['animal_species'] = filterAnimalSpecies.value;
    }
    if (filterUpdatedDate.value != null) {
      filters['updated_at'] =
          "${filterUpdatedDate.value!.year}-${filterUpdatedDate.value!.month.toString().padLeft(2, '0')}-${filterUpdatedDate.value!.day.toString().padLeft(2, '0')}";
    } else if (filterMonth.value != null && filterYear.value != null) {
      filters['month'] = filterMonth.value.toString(); // force String
      filters['year'] = filterYear.value.toString();
    }
    Uint8List? pdfBytes =
        await animalListingProvider.exportAnimalPDF(filters: filters);
    if (pdfBytes != null) {
      Directory tempDir = await getTemporaryDirectory();
      String filePath = '${tempDir.path}/animal_rescue_entries.pdf';
      File file = await File(filePath).writeAsBytes(pdfBytes);
      OpenFile.open(filePath);
    } else {
      Get.snackbar('Error', 'Failed to export PDF');
    }
    showLoader.value = false;
  }
}
