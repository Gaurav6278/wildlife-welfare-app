import 'package:wildlife_welfare/core/utils/string_extensions.dart';

class ResponseListModel {
  String? message;
  bool? status;
  int? code;
  List<DataList>? dataList;

  ResponseListModel({this.message, this.status, this.code, this.dataList});

  ResponseListModel.fromJson(Map<String, dynamic> json) {
    message = json['message'].toString().toStringConversion();
    status = json['status'];
    code = json['code'].toString().toIntConversion();
    if (json['data'] != null) {
      dataList = <DataList>[];
      json['data'].forEach((v) {
        dataList?.add(DataList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};

   // final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] =  message;
    data['status'] =  status;
    data['code'] =  code;
    if ( dataList != null) {
      data['data'] =  dataList?.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class DataList {
  int? id;
  String? animalName;
  String? reptileName;
  String? snakeSpeciesName;
  int? statusId;
  String? createdAt;
  String? updatedAt;

  DataList(
      {this.id,
        this.animalName,
        this.statusId,
        this.createdAt,
        this.updatedAt});

  DataList.fromJson(Map<String, dynamic> json) {
    id = json['id'].toString().toIntConversion();
    animalName = json['animal_name'].toString().toStringConversion();
    reptileName = json['reptile_name'].toString().toStringConversion();
    snakeSpeciesName = json['snake_species_name'].toString().toStringConversion();
    statusId = json['status_id'].toString().toIntConversion();
    createdAt = json['created_at'].toString().toStringConversion();
    updatedAt = json['updated_at'].toString().toStringConversion();
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};

   // final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] =  id;
    data['animal_name'] =  animalName;
    data['reptile_name'] =  reptileName;
    data['snake_species_name'] =  snakeSpeciesName;
    data['status_id'] =   statusId;
    data['created_at'] =  createdAt;
    data['updated_at'] =  updatedAt;
    return data;
  }
}
