import 'dart:developer';
import 'dart:io';

import '../../core/network_utility/api_hitter.dart';
import '../../core/utils/app_end_points.dart';
import '../model/response_data_model.dart';
import '../model/response_list_model.dart';

import '../model/state_model.dart';
import '../model/district_model.dart';

class RoadKillsProvider {
  Future<ResponseDataModel?> roadKillsEntry(
      {required Map<String, dynamic> body, Map<String, File?>? files}) async {
    try {
      var response = await ApiHitter.shared.multipartCommonApi(
          endpoint: EndPoints.ROAD_KILLS_ENTRY,
          requestFields: body,
          files: files);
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

  Future<ResponseListModel?> getAnimalListData() async {
    try {
      var response = await ApiHitter.shared.getApi(
          endPoint: EndPoints.ANIMAL_LIST,
          isShowNoInternetConnectionpPopUp: true);
      return ResponseListModel.fromJson(response.body);
    } catch (e) {
      log("Error>> ${e.toString()}");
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

      final Map<String, dynamic> res = response.body;
      final List list = res['data'] ?? [];

      return list.map((e) => StateModel.fromJson(e)).toList();
    } catch (e) {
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

      final Map<String, dynamic> res = response.body;
      final List list = res['data'] ?? [];

      return list.map((e) => DistrictModel.fromJson(e)).toList();
    } catch (e) {
      return [];
    }
  }
}
