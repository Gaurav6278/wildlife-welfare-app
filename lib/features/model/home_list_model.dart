
import '../../core/utils/string_constants.dart';

class HomeListModel {
   String title;
  String type;

  HomeListModel({required this.title, required this.type});
}

List<HomeListModel> categoryList = [
  HomeListModel(
       title: StringConstants.strNewAnimalRescueEntry,
      type: AppModules.animal),
  HomeListModel(
       title: StringConstants.strNewReptileRescueEntry,
      type: AppModules.reptile),
  HomeListModel(
       title: StringConstants.strRoadKillsDetails,
      type: AppModules.kills),
  HomeListModel(
       title: StringConstants.strSnakeBitePatientDetails,
      type: AppModules.patient),
  HomeListModel(
       title: StringConstants.strForestPanchnama,
      type: AppModules.panchnama),
  HomeListModel(
       title: StringConstants.strSnakeBiteFirstAid,
      type: AppModules.aid)
];
