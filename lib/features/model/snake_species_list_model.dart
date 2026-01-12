class SnakeSpeciesData {
  final int id;
  final String snakeSpeciesName;

  SnakeSpeciesData({required this.id, required this.snakeSpeciesName});

  factory SnakeSpeciesData.fromJson(Map<String, dynamic> json) {
    return SnakeSpeciesData(
      id: json['id'],
      snakeSpeciesName: json['snake_species_name'],
    );
  }
}

class SnakeSpeciesListModel {
  final bool status;
  final List<SnakeSpeciesData> data;

  SnakeSpeciesListModel({required this.status, required this.data});

  factory SnakeSpeciesListModel.fromJson(Map<String, dynamic> json) {
    var list = json['data'] as List? ?? [];
    List<SnakeSpeciesData> dataList =
        list.map((e) => SnakeSpeciesData.fromJson(e)).toList();
    return SnakeSpeciesListModel(
      status: json['status'],
      data: dataList,
    );
  }
}
