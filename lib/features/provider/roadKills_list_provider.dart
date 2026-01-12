import 'dart:developer';
import 'dart:typed_data';
import '../../core/network_utility/api_hitter.dart';
import '../../core/utils/app_end_points.dart';
import '../model/animal_list_model_response.dart';

class RoadKillsListProvider {
  Future<AnimalListModelResponse?> fetchRoadKillsList() async {
    try {
      var response = await ApiHitter.shared
          .getApi(endPoint: EndPoints.FETCH_ROAD_KILLS_LIST);
      return AnimalListModelResponse.fromJson(response.body);
    } catch (e) {
      log("Error>> ${e.toString()}");
    }
    return null;
  }

  Future<Uint8List?> exportRoadKillsPDF({Map<String, dynamic> filters = const {}}) async {
    try {
      var response = await ApiHitter.shared.getBinaryApi(
        endPoint: EndPoints.FETCH_ROAD_KILLS_PDF,
        queryParams: filters,
      );
      if (response != null && response.statusCode == 200) {
        return response.bodyBytes;
      } else {
        log("Error: ${response?.body ?? 'No response'}");
        return null;
      }
    } catch (e) {
      log("Error>> ${e.toString()}");
      return null;
    }
  }
}