import 'package:wildlife_welfare/core/utils/string_extensions.dart';

class AnimalListModelResponse {
  String? message;
  int? code;
  bool? status;
  List<AnimalDataList>? list;

  AnimalListModelResponse({this.message, this.code, this.status, this.list});

  AnimalListModelResponse.fromJson(Map<String, dynamic> json) {
    message = json['message'].toString().toStringConversion();
    status = json['status'];
    code = json['code'].toString().toIntConversion();

    if (json['data'] != null) {
      list = <AnimalDataList>[];
      json['data'].forEach((v) {
        list?.add(AnimalDataList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['code'] = message;
    data['code'] = code;
    data['status'] = status;

    if (list != null) {
      data['data'] = list!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class AnimalDataList {
  int? id;
  int? userId;
  String? callerName;
  String? callerNumber;
  String? callerAddress;
  String? state;
  String? district;
  String? city;
  String? callerAadharNumber;

  //animal fields
  String? rescuedAnimalType;
  String? animalCondition;
  String? animalDescription;
  String? animalImage;

  //reptile fields
  String? rescuedReptileType;
  String? rescuedReptileSpecies;
  String? snakeSpeciesName;
  String? snake;
  String? venom;
  String? reptileCondition;
  String? reptileDescription;
  String? reptileImage;

  //road kills
  String? rescuerName;
  String? rescuedType;
  String? rescuedAnimal;
  String? rescuedSpecies;
  String? description;
  String? image;

  //snake Bite
  String? patientName;
  String? patientNumber;
  String? patientAadhar;
  String? patientAddress;
  String? admitDate;
  String? dischargeDate;
  String? patientStatus;
  String? snakeType;
  String? snakeSpecies;
  String? hospitalName;
  String? patientImage;

  //forest panchnama
  String? rescurerName;
  String? forestDepartmentName;
  String? date;
  String? location;
  String? staffName;
  String? panchnamaImage;

  String? charges;
  String? ipAddress;
  String? latitude;
  String? longitude;
  String? createdAt;
  String? updatedAt;

  AnimalDataList(
      {this.id,
      this.userId,
      this.callerName,
      this.callerNumber,
      this.callerAddress,
      this.state,
      this.district,
      this.city,
      this.callerAadharNumber,
      this.rescuedAnimalType,
      this.animalCondition,
      this.animalDescription,
      this.animalImage,
      this.rescuedReptileType,
      this.snakeSpeciesName,
      this.rescuedReptileSpecies,
      this.snake,
      this.venom,
      this.reptileCondition,
      this.reptileDescription,
      this.charges,
      this.reptileImage,
      this.rescuerName,
      this.rescuedType,
      this.rescuedAnimal,
      this.rescuedSpecies,
      this.description,
      this.image,
      this.patientName,
      this.patientNumber,
      this.patientAadhar,
      this.patientAddress,
      this.admitDate,
      this.dischargeDate,
      this.patientStatus,
      this.snakeType,
      this.snakeSpecies,
      this.hospitalName,
      this.patientImage,
      this.rescurerName,
      this.forestDepartmentName,
      this.date,
      this.location,
      this.staffName,
      this.panchnamaImage,
      this.ipAddress,
      this.latitude,
      this.longitude,
      this.createdAt,
      this.updatedAt});

  AnimalDataList.fromJson(Map<String, dynamic> json) {
    id = json['id'].toString().toIntConversion();
    userId = json['user_id'].toString().toIntConversion();
    callerName = json['caller_name'].toString().toStringConversion();
    callerNumber = json['caller_number'].toString().toStringConversion();
    callerAddress = json['caller_address'].toString().toStringConversion();
    state = json['state'].toString().toStringConversion();
    district = json['district'].toString().toStringConversion();
    city = json['city'].toString().toStringConversion();
    callerAadharNumber =
        json['caller_aadhar_number'].toString().toStringConversion();

    rescuedAnimalType =
        json['rescued_animal_type'].toString().toStringConversion();
    animalDescription =
        json['animal_description'].toString().toStringConversion();
    animalCondition = json['animal_condition'].toString().toStringConversion();
    animalImage = json['animal_image'].toString().toStringConversion();

    rescuedReptileType =
        json['rescued_reptile_type'].toString().toStringConversion();
    rescuedReptileSpecies =
        json['rescued_reptile_species'].toString().toStringConversion();
    snakeSpeciesName =
        json['snake_species_name'].toString().toStringConversion();
    snake = json['snake'].toString().toStringConversion();
    venom = json['venom'].toString().toStringConversion();
    reptileCondition =
        json['reptile_condition'].toString().toStringConversion();
    reptileDescription =
        json['reptile_description'].toString().toStringConversion();

    rescuerName = json['rescuer_name'].toString().toStringConversion();
    rescuedType = json['rescued_type'].toString().toStringConversion();
    rescuedAnimal = json['rescued_animal'].toString().toStringConversion();
    rescuedSpecies = json['rescued_species'].toString().toStringConversion();
    description = json['description'].toString().toStringConversion();
    image = json['image'].toString().toStringConversion();

    patientName = json['patient_name'].toString().toStringConversion();
    patientNumber = json['patient_number'].toString().toStringConversion();
    patientAadhar = json['patient_aadhar'].toString().toStringConversion();
    patientAddress = json['patient_address'].toString().toStringConversion();
    admitDate = json['admit_date'].toString().toStringConversion();
    dischargeDate = json['discharge_date'].toString().toStringConversion();
    patientStatus = json['patient_status'].toString().toStringConversion();
    snakeType = json['snake_type'].toString().toStringConversion();
    snakeSpecies = json['snake_species'].toString().toStringConversion();
    hospitalName = json['hospital_name'].toString().toStringConversion();
    patientImage = json['patient_image'].toString().toStringConversion();

    charges = json['charges'].toString().toStringConversion();
    reptileImage = json['reptile_image'].toString().toStringConversion();

    rescurerName = json['rescurer_name'].toString().toStringConversion();
    forestDepartmentName =
        json['forest_department_name'].toString().toStringConversion();
    date = json['date'].toString().toStringConversion();
    location = json['location'].toString().toStringConversion();
    staffName = json['staff_name'].toString().toStringConversion();
    panchnamaImage = json['panchnama_image'].toString().toStringConversion();

    ipAddress = json['ip_address'].toString().toStringConversion();
    latitude = json['latitude'].toString().toStringConversion();
    longitude = json['longitude'].toString().toStringConversion();
    createdAt = json['created_at'].toString().toStringConversion();
    updatedAt = json['updated_at'].toString().toStringConversion();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['caller_name'] = callerName;
    data['caller_number'] = callerNumber;
    data['caller_address'] = callerAddress;
    data['state'] = state;
    data['district'] = district;
    data['city'] = city;
    data['caller_aadhar_number'] = callerAadharNumber;

    data['rescued_animal_type'] = rescuedAnimalType;
    data['animal_description'] = animalDescription;
    data['animal_condition'] = animalCondition;
    data['animal_image'] = animalImage;

    data['rescued_reptile_type'] = rescuedReptileType;
    data['rescued_reptile_species'] = rescuedReptileSpecies;
    data['snake_species_name'] = snakeSpeciesName;
    data['snake'] = snake;
    data['venom'] = venom;
    data['reptile_condition'] = reptileCondition;
    data['reptile_description'] = reptileDescription;

    data['rescuer_name'] = rescuerName;
    data['rescued_type'] = rescuedType;
    data['rescued_animal'] = rescuedAnimal;
    data['rescued_species'] = rescuedSpecies;
    data['description'] = description;
    data['image'] = image;

    data['patient_name'] = patientName;
    data['patient_number'] = patientNumber;
    data['patient_aadhar'] = patientAadhar;
    data['patient_address'] = patientAddress;
    data['admit_date'] = admitDate;
    data['discharge_date'] = dischargeDate;
    data['patient_status'] = patientStatus;
    data['snake_type'] = snakeType;
    data['snake_species'] = snakeSpecies;
    data['hospital_name'] = hospitalName;
    data['patient_image'] = patientImage;

    data['rescurer_name'] = rescurerName;
    data['forest_department_name'] = forestDepartmentName;
    data['date'] = date;
    data['location'] = location;
    data['staff_name'] = staffName;
    data['panchnama_image'] = panchnamaImage;

    data['charges'] = charges;
    data['reptile_image'] = reptileImage;
    data['ip_address'] = ipAddress;
    data['latitude'] = latitude;
    data['longitude'] = longitude;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
