import 'package:atmiyayuvak/Model/Edu.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_phone_direct_caller/flutter_phone_direct_caller.dart';
import 'package:url_launcher/url_launcher.dart';

import 'Model/Conditions.dart';
import 'Model/MentorTeam.dart';
import 'Model/Teams.dart';
import 'Model/YuvakType.dart';

class Global {
  //Theme
  static const Color white = const Color(0xfffbfbfb);
  static const Color themeColor = Colors.blueAccent;
  static const Color light = Color(0xff009ffd);
  static const Color dark = Color(0xff2a2a72);
  static Color shadowColor = Color(0xff009ffd).withOpacity(0.3);

  static ShapeBorder cardBorder =
      RoundedRectangleBorder(borderRadius: BorderRadius.circular(15));
  static double elevation = 3;

  //Assets
  static const assets = "assets/";
  static const noImage = "${assets}noimage.png";
  static const wp = "${assets}wp.png";
  static const avd = "${assets}avd.png";
  static const nodata = "${assets}nodata.json";

  // Error Messages
  static const req = "Required";
  static const dateFormat = "yyyy-MM-dd";
  static const viewDateFormat = "dd-MM-yyyy";

  //DropDown
  static Edu? edu;
  static YuvakType? yuvakType;
  static Teams teams = Teams(error: true, data: []);
  static Conditions? conditions;
  static MentorTeam? mTeam;

  //String
  static const appName = "Atmiya Yuvak";
  static const sabha = "Sabha";
  static const att = "Yuvak Attendance";
  static const task = "Task";

  //API
  static const baseUrl = "https://paramitsolution.com/avdyuvak/v1/";
  static const imgUrl = "https://paramitsolution.com/avdyuvak/profiles/";
  static const login = baseUrl + "login";
  static const changePassword = baseUrl + "changePassword";
  static const getYuvakByTeam = baseUrl + "getYuvakByTeam";
  static const getYuvakByCategory = baseUrl + "getYuvakByCategory";
  static const getEduOptions = baseUrl + "getEduOptions";
  static const getYuvakDept = baseUrl + "getYuvakCategoryOptions";
  static const getTeamsOption = baseUrl + "getTeamsOption";
  static const addYuvak = baseUrl + "addYuvak";
  static const updateYuvak = baseUrl + "updateYuvak";
  static const addRemarks = baseUrl + "addRemarks";
  static const updateRemarks = baseUrl + "updateRemarks";
  static const getRemarkByYuvak = baseUrl + "getRemarkByYuvak";
  static const getOnlyKK = baseUrl + "getOnlyKK";
  static const changeTeam = baseUrl + "changeTeam";
  static const updateLongLate = baseUrl + "updateLongLate";
  static const addSabha = baseUrl + "addSabha";
  static const updateSabha = baseUrl + "updateSabha";
  static const deleteYuvak = baseUrl + "deleteYuvak";
  static const getSabhaByKK = baseUrl + "getSabhaByKK";
  static const getSearchYuvak = baseUrl + "getSearchYuvak";
  static const getAttYuvak = baseUrl + "getAttYuvak";
  static const updateAtt = baseUrl + "updateAtt";
  static const getAltersByKK = baseUrl + "getAltersByKK";
  static const getUpcomingBday = baseUrl + "getUpcomingBday";
  static const getConditons = baseUrl + "getConditons";
  static const sendAllNotification = baseUrl + "sendAllNotification";
  static const addNewTaskByYuvak = baseUrl + "addNewTaskByYuvak";
  static const updateTaskByYuvak = baseUrl + "updateTaskByYuvak";
  static const getAllTaskByYuvak = baseUrl + "getAllTaskByYuvak";
  static const getAllTaskByKK = baseUrl + "getAllTaskByKK";
  static const updateLogin = baseUrl + "updateLogin";
  static const yuvakXlReport = baseUrl + "yuvakXlReport";
  static const getMentorTeams = baseUrl + "getMentorTeams";
  static const yuvakXlPadhramniReport = baseUrl + "yuvakXlPadhramniReport";
  static const sendSabhaNotification = baseUrl + "sendSabhaNotification";
  static const sendBdayNotificationToKK = baseUrl +
      "sendBda"
          "yNotificationToKK";
  static const getPresentYuvak = baseUrl + "getPresentYuvak";
  static const defaultMsg = baseUrl + "defaultMsg";
  static const insertDefaultMsg = baseUrl + "insertDefaultMsg";
}

InputDecoration inputDecoration({String? labelText}) {
  return InputDecoration(
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: Color.fromRGBO(25, 118, 218, 1)),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: Color.fromRGBO(25, 118, 218, 1)),
    ),
    contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
    labelText: labelText,
    labelStyle: const TextStyle(
      color: Colors.blueGrey,
    ),
  );
}

Future<void> launchInBrowser(String url) async {
  if (!await launchUrl(
    Uri.parse(url),
    mode: LaunchMode.externalApplication,
  )) {
    EasyLoading.showError("Could not launch $url");
    throw 'Could not launch $url';
  }
}

Future<void> callNumber(String number) async {
  bool? res = await FlutterPhoneDirectCaller.callNumber(number);
  if (!res!) {
    EasyLoading.showError("Could not launch $number");
    throw 'Could not launch $number';
  }
}

String? validateMobile(String value) {
// Indian Mobile number are of 10 digit only
  if (value.length != 10)
    return 'Mobile Number must be of 10 digit';
  else
    return null;
}
