import 'dart:developer';
import 'dart:io';

import '../../core/network_utility/api_hitter.dart';
import '../../core/utils/app_end_points.dart';
import '../model/district_model.dart';
import '../model/response_list_model.dart';
import '../model/response_data_model.dart';
import '../model/snake_species_list_model.dart';
import '../model/state_model.dart';

class ReptileEntryProvider {
  Future<ResponseDataModel?> reptileEntry(
      {required Map<String, dynamic> body, Map<String, File?>? files}) async {
    try {
      var response = await ApiHitter.shared.multipartCommonApi(
          endpoint: EndPoints.REPTILE_ENTRY, requestFields: body, files: files);
      return ResponseDataModel.fromJson(response);
    } catch (e) {
      log("Error>> ${e.toString()}");
    }
    return null;
  }

  Future<ResponseListModel?> getReptileListData() async {
    try {
      var response = await ApiHitter.shared.getApi(
          endPoint: EndPoints.REPTILE_LIST,
          isShowNoInternetConnectionpPopUp: true);
      return ResponseListModel.fromJson(response.body);
    } catch (e) {
      log("Error>> ${e.toString()}");
    }
    return null;
  }

  Future<SnakeSpeciesListModel?> fetchSnakeSpeciesList(String species) async {
    try {
      var response = await ApiHitter.shared.getApi(
        endPoint:
            'snakeSpecies-list/$species', // or use EndPoints if you have an entry
      );
      return SnakeSpeciesListModel.fromJson(response.body);
    } catch (e) {
      log("Error in fetching snake species: ${e.toString()}");
    }
    return null;
  }

  Future<List<StateModel>> getStates() async {
    try {
      final response = await ApiHitter.shared.getApiRaw(
        endPoint: EndPoints.STATES,
        isShowNoInternetConnectionpPopUp: true,
      );

      if (response == null || response.body == null) return [];

      final res = response.body;
      if ((res['status'] != true) && (res['success'] != true)) return [];

      final List list = res['data'] ?? [];
      return list.map((e) => StateModel.fromJson(e)).toList();
    } catch (_) {
      return [];
    }
  }

  Future<List<DistrictModel>> getDistricts(int stateId) async {
    try {
      final response = await ApiHitter.shared.getApiRaw(
        endPoint: "${EndPoints.STATES}/$stateId/districts",
        isShowNoInternetConnectionpPopUp: true,
      );

      if (response == null || response.body == null) return [];

      final List list = response.body['data'] ?? [];
      return list.map((e) => DistrictModel.fromJson(e)).toList();
    } catch (_) {
      return [];
    }
  }
}
