import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../utils/string_constants.dart';

class DateTimePickerHelper {
  static Future<String?> selectDate(BuildContext context,
      DateTime? selectedDate, DateTime? lastDate,
      {DateTime? firstDate}) async {
    final DateTime? selected = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: firstDate ?? DateTime.now(),
      initialEntryMode: DatePickerEntryMode.calendarOnly,
      lastDate: lastDate ?? DateTime(3000),
    );
    if (selected != null) {
      var inputFormat = DateFormat('dd-MM-yyyy');
      return inputFormat.format(selected);
    } else {
      /*var inputFormat = DateFormat('dd/MM/yyyy');
      return inputFormat.format(firstDate ?? DateTime.now());*/
      return "";
    }
  }

  static Future<String?> selectTime(BuildContext context,
      TimeOfDay? timeOfDay) async {
    final TimeOfDay? selectedTimeOfDay = await showTimePicker(
        context: context,
        initialTime: timeOfDay ?? TimeOfDay.now(),
        initialEntryMode: TimePickerEntryMode.dial,
        builder: (context, child) {
          return MediaQuery(
            data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
            child: child ?? Container(),
          );
        });

    print("selectedTimeOfDay : $selectedTimeOfDay");
    print("selectedTimeOfDay : $timeOfDay");
    if (selectedTimeOfDay != null) {
      String minutes = selectedTimeOfDay.minute.toString();
      if (minutes.length == 1) {
        minutes = "0$minutes";
      }
      String hour = selectedTimeOfDay.hour.toString();
      if (hour.length == 1) {
        hour = "0$hour";
      }
      return "$hour : $minutes";
    } else {
      /*String minutes = timeOfDay!.minute.toString();
      if (minutes.length == 1) {
        minutes = "0$minutes";
      }
      String hour = timeOfDay.hour.toString();
      if (hour.length == 1) {
        hour = "0$hour";
      }
      return "$hour : $minutes";*/
      return "";
    }
  }
}

/*String changeDateToSpecificFormat(
    String oldFormat, String date, String dateFormat) {
  var inputDate = DateFormat(oldFormat).parse(date); // <-- dd/MM 24H format
  var outputDate = DateFormat(dateFormat).format(inputDate);
  return outputDate;
}*/

String convertStringToDate(String? date) {
  // var format = date.toString().replaceAll("T", "");
  // var newFormat = format.toString().replaceAll("Z", "");
  // DateTime dateTime = DateTime.parse(newFormat);
  // print("dateTime<<<<<<<<<<${dateTime}");
  String formattedDate = DateFormat('HH:mm')
      .format(DateTime.fromMillisecondsSinceEpoch(int.parse(date ?? "")));
  return formattedDate;
}

getLocalTimeFromTimestamp(String? timestamp) {
  if (timestamp != null && timestamp != "") {
    String formattedDate = DateFormat('HH:mm').format(
        DateTime.fromMillisecondsSinceEpoch(int.parse(timestamp ?? "")));
    return formattedDate;
  }
  return "";
}

String getDateFromTimeStamp({required String date}) {
  if (date != "") {
    String formattedDate = DateFormat('dd/MM/yyyy')
        .format(DateTime.fromMillisecondsSinceEpoch(int.parse(date)));
    return formattedDate;
  }
  return "";
}

/*String dateFormat(String? date) {
  print("date <<<<< ${date}");
  if (date != null) {
    var inputFormat = DateFormat('dd/MM/yyyy');
    return inputFormat.format(DateTime.parse(date));
  } else {
    return " ";
  }
}*/

isTodayFromTimestamp({required String date}) {
  if (date != "") {
    var givenDate = DateTime.fromMillisecondsSinceEpoch(int.parse(date));
    final now = DateTime.now();
    return now.day == givenDate.day &&
        now.month == givenDate.month &&
        now.year == givenDate.year;
  }
  return false;
}

/*
String getFormattedTime(String? date) {
  print("date <<<<< ${date}");
  if (date != null) {
    var inputFormat = DateFormat('HH:mm a');
    return inputFormat.format(DateTime.parse(date));
  } else {
    return " ";
  }
}
*/

String getFormattedTimeWithoutAMPM(String? date) {
  print("date <<<<< $date");
  if (date != null) {
    var inputFormat = DateFormat('HH:mm');
    return inputFormat.format(DateTime.parse(date));
  } else {
    return " ";
  }
}

// timeFormaterWithAmPm(String serverTime){
//
//   // var time=DateFormat("hh:mm").format(DateTime.now());
//   return  DateFormat("hh:mm a").format(DateTime.parse(serverTime));
// }
//  timeFormater(String serverTime){
// var date="2022-10-10 ${serverTime}";
//   return  DateFormat("hh:mm").format(DateTime.parse(date));
// }
//
// listTimeFormater(String serverTime){
//   var date="2022-10-10 ${serverTime}";
//   return  DateFormat("hh:mm a").format(DateTime.parse(date));
// }
//
// dateFormater(String date){
//   return  DateFormat("dd-MM-yyyy").format(DateTime.parse(date));
// }

getFormattedDate({required String newformat,
  required String serverTimeFormat,
  required String rawDate}) {
  DateFormat fomatter = DateFormat(serverTimeFormat);
  DateFormat myFomatter = DateFormat(newformat);
  print("tempDate>> $rawDate");
  DateTime tempDate = fomatter.parse(rawDate);

  String formatted = myFomatter.format(tempDate);

  return formatted;
}

getUtcDateString({String givenFormat = "dd/MM/yyyy",
  required String date,
  String time = ""}) {
  if (date != "") {
    DateFormat formatterDate = DateFormat(givenFormat);
    DateFormat formatterTime = DateFormat("HH:mm");
    var formattedDate = formatterDate.parse(date.removeAllWhitespace);
    DateTime formattedTime;

    if (time != "") {
      formattedTime = formatterTime.parse(time.removeAllWhitespace);
    } else {
      formattedTime = DateTime.now();
    }

    var resultedDate = DateTime(formattedDate.year, formattedDate.month,
        formattedDate.day, formattedTime.hour, formattedTime.minute, 0);
    var utcDateTime = resultedDate.toIso8601String();
    return utcDateTime;
  }

  return "";
}

differenceInDate({required String start_date, required String end_date}) {
  if (start_date == "" && end_date == "") {
    return "";
  }
  var startDate = DateTime.parse(start_date);
  var endDate = DateTime.parse(end_date);
  Duration difference = endDate.difference(startDate);

  int timeInMinutes = difference.inMinutes;
  var days = timeInMinutes / 24 / 60;
  var hours = timeInMinutes / 60 % 24;
  var minutes = timeInMinutes % 60;
  print("differenceInDate ${days}d ${hours}h");
  if (days >= 1) {
    return "${days.toInt()}d ${hours.toInt()}${StringConstants.strhoursSymbol
        .tr}";
  } else {
    return "${hours.toInt()}${StringConstants.strhoursSymbol.tr}";
  }
}

String getDateInFormate({required String date, required String formate}) {
/*  final MaterialLocalizations localizations = MaterialLocalizations.of(context);
  DateTime giveDateTime =
      localizations.parseCompactDate(date) ?? DateTime.now();
  print("value of date is ${DateFormat(formate).format(giveDateTime)}");*/
  if (date.isEmpty) {
    return "";
  }
  var inputFormat = DateFormat('dd/MM/yyyy');

  var date1 = inputFormat.parse(date);

  var outputFormat = DateFormat('yyyy-MM-dd');
  var date2 = outputFormat.format(date1);

  return date2;
}

getLocalDateTimeStringWithH({required String dateTime}) {
  var giveDateTime = DateTime.parse(dateTime);
  var localDateTime = giveDateTime.toLocal();
  var localDate = DateFormat("dd/MM/yyyy").format(localDateTime);
  var localTime =
  getTimeWithHNotation(time: getFormattedTimeWithoutAMPM("$localDateTime"));
  return "$localDate  $localTime";
}

getLocalDateString({required String dateTime}) {
  if (dateTime != "" && dateTime != "null") {
    var giveDateTime = DateTime.parse(dateTime);
    var localDateTime = giveDateTime.toLocal();
    var localDate = DateFormat("dd/MM/yyyy").format(localDateTime);
    return localDate;
  }

  return "";
}
getLocalDateString1({required String dateTime}) {
  if (dateTime != "" && dateTime != "null") {
    var giveDateTime = DateTime.parse(dateTime);
    var localDateTime = giveDateTime.toLocal();
    var localDate = DateFormat("dd-MM-yyyy").format(localDateTime);
    return localDate;
  }

  return "";
}

getFormattedDateTime({required String newformat,
  required String serverTimeFormat,
  required String rawDate}) {
  DateFormat fomatter = DateFormat(serverTimeFormat);
  DateTime tempDate = fomatter.parse(rawDate);

  //String formatted = myFomatter.format(tempDate);

  return tempDate;
}

int daysBetween(DateTime from, DateTime to) {
  from = DateTime(from.year, from.month, from.day);
  to = DateTime(to.year, to.month, to.day);
  return (to
      .difference(from)
      .inHours / 24).round();
}

getTimeWithHNotation({required String time}) {
  var selectedTime = time.replaceAll(" ", "");
  var timeArr = selectedTime.split(":");

  var timeString = "";
  if (timeArr.isNotEmpty) {
    timeString = "${timeArr[0]}h";
  }
  if (timeArr.length > 1) {
    timeString += " ${timeArr[1]}m";
  }

  return timeString;
}

/*String getDateTimeFromServerDate({required String dateTime}){

  var date = dateFormat(dateTime);
  var time = getTimeWithHNotation(time: getFormattedTimeWithoutAMPM(dateTime));

  return "${date}  ${time}";
}*/

isTimeGreaterThanCurrent(
    {required String selectedDate, required String selectedTime}) {
  if (selectedDate != "") {
    var time = selectedTime.trim();
    DateTime carDate = DateFormat('dd/MM/yyyy').parse(selectedDate);
    DateTime carTime = DateFormat('HH:mm').parse(time);

    var formattedDate = DateTime(
        carDate.year, carDate.month, carDate.day, carTime.hour, carTime.minute);
    var currentDate = DateTime.now();
    var currentFormattedDate = DateTime(currentDate.year, currentDate.month,
        currentDate.day, currentDate.hour, currentDate.minute, 0);
    if (formattedDate.isAfter(currentFormattedDate)) {
      return true;
    }
    return false;
  }

  return false;
}

isStartDateGreaterThanEndDate({required String selectedStartDate,
  required String selectedStartTime,
  required String selectedEndDate,
  required String selectedEndTime}) {
  print(" end date =====$selectedEndTime $selectedEndDate");

  if (selectedStartDate != "" && selectedEndDate != "") {
    var startTime = selectedStartTime.trim();
    DateTime carDate = DateFormat('dd/MM/yyyy').parse(selectedStartDate);
    DateTime carTime = DateFormat('HH : mm').parse(startTime);
    var formattedDate = DateTime(
        carDate.year, carDate.month, carDate.day, carTime.hour, carTime.minute);

    var endTime = selectedEndTime.trim();
    DateTime endDate = DateFormat('dd/MM/yyyy').parse(selectedEndDate);
    DateTime endTimeHour = DateFormat('HH : mm').parse(endTime);
    var endFormattedDate = DateTime(endDate.year, endDate.month, endDate.day,
        endTimeHour.hour, endTimeHour.minute);
    if (endFormattedDate.isAfter(formattedDate)) {
      return true;
    }
    return false;
  }
  return false;
}

isTimeOneHourLater(
    {required String selectedDate, required String selectedTime}) {
  if (selectedDate != "") {
    var time = selectedTime.removeAllWhitespace;

    DateTime carDate = DateFormat('dd/MM/yyyy').parse(selectedDate);
    DateTime carTime = DateFormat('HH:mm').parse(time);

    var formattedDate = DateTime(
        carDate.year, carDate.month, carDate.day, carTime.hour, carTime.minute);
    var currentDate = DateTime.now();
    print("helicopterFormattedDate : $formattedDate");
    var currentFormattedDate = DateTime(currentDate.year, currentDate.month,
        currentDate.day, currentDate.hour, currentDate.minute, 0);
    print("currentFormattedDate : $currentFormattedDate");

    var difference = formattedDate.difference(currentFormattedDate);
    print("difference : ${difference.inMinutes}");

    if (formattedDate.isAfter(currentFormattedDate) &&
        difference.inMinutes > 60) {
      print("yes");
      return true;
    }
    return false;
  }

  return false;
}

TimeOfDay parseTimeOfDay(String t) {
  if (t == "") {
    return TimeOfDay.now();
  }
  DateTime dateTime = DateFormat("HH:mm").parse(t);
  return TimeOfDay(hour: dateTime.hour, minute: dateTime.minute);
}
