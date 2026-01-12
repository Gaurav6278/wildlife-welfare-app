import 'dart:developer';
import 'dart:typed_data';

import '../../core/network_utility/api_hitter.dart';
import '../../core/utils/app_end_points.dart';
import '../model/animal_list_model_response.dart';
import '../model/response_data_model.dart';

class SnakeBiteListProvider {
  Future<AnimalListModelResponse?> fetchSnakeBiteList() async {
    try {
      var response = await ApiHitter.shared
          .getApi(endPoint: EndPoints.FETCH_SNAKE_BITE_LIST);
      return AnimalListModelResponse.fromJson(response.body);
    } catch (e) {
      log("Error>> ${e.toString()}");
    }
    return null;
  }

  Future<Uint8List?> exportSnakeBitePDF({Map<String, dynamic> filters = const {}}) async {
    try {
      var response = await ApiHitter.shared.getBinaryApi(
        endPoint: EndPoints.FETCH_SNAKE_BITE_PDF,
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

  Future<ResponseDataModel?> putDischargeDate(
      {required Map<String, dynamic> body, required int? snake_id}) async {
    try {
      var response = await ApiHitter.shared.postApi(
        endPoint: "${EndPoints.ADD_DISCHARGE_DATE}$snake_id",
        body: body,
      );
      return ResponseDataModel.fromJson(response.body);
    } catch (e) {
      log("Error>> ${e.toString()}");
    }
    return null;
  }
}