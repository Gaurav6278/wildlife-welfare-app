import 'dart:developer';
import 'dart:io';

import '../../core/network_utility/api_hitter.dart';
import '../../core/utils/app_end_points.dart';
import '../model/response_data_model.dart';

class ForestPanchnamaProvider {
  Future<ResponseDataModel?> forestPanchnama(
      {required Map<String, dynamic> body, Map<String, File?>? files}) async {
    try {
      var response = await ApiHitter.shared.multipartCommonApi(
          endpoint: EndPoints.PANCHNAMA_ENTRY,
          requestFields: body,
          files: files);
      return ResponseDataModel.fromJson(response);
    } catch (e) {
      log("Error>> ${e.toString()}");
    }
    return null;
  }
}
