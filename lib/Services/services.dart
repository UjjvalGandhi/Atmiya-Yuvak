import 'dart:convert';
import 'dart:developer';

import 'package:atmiyayuvak/Model/Alerts.dart';
import 'package:atmiyayuvak/Model/BirthDay.dart';
import 'package:atmiyayuvak/Model/Conditions.dart';
import 'package:atmiyayuvak/Model/DefaultMsg.dart';
import 'package:atmiyayuvak/Model/Edu.dart';
import 'package:atmiyayuvak/Model/KKTask.dart';
import 'package:atmiyayuvak/Model/LoginData.dart';
import 'package:atmiyayuvak/Model/MentorTeam.dart';
import 'package:atmiyayuvak/Model/Padharamani.dart';
import 'package:atmiyayuvak/Model/Remark.dart';
import 'package:atmiyayuvak/Model/Report.dart';
import 'package:atmiyayuvak/Model/Sabha.dart';
import 'package:atmiyayuvak/Model/Tasks.dart';
import 'package:atmiyayuvak/Model/Teams.dart';
import 'package:atmiyayuvak/Model/Yuvak.dart';
import 'package:atmiyayuvak/Model/YuvakType.dart';
import 'package:atmiyayuvak/Splash/splash_screen.dart';
import 'package:atmiyayuvak/global.dart';
import 'package:atmiyayuvak/preferences.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart' as http;

class Services {
  static Future<bool> login({BuildContext? context, String? email, String? password}) async {
    try {
      EasyLoading.show();
      var url = Uri.parse(Global.login);
      Map<String, String> payload = {
        "mobile": email.toString(),
        "password": password.toString(),
      };
      Map<String, String> headers = {'Content-type': 'application/json'};
      print(payload);
      var response = await http.post(url, headers: headers, body: jsonEncode(payload));
      print(response.body);
      LoginData loginData = LoginData.fromJson(jsonDecode(response.body));

      if (loginData.error == false) {
        await Preferences.setLoginData(loginData);
        await Preferences.getLoginData();
        await Services.getEduOptions();
        await Services.getTeamsOption();
        await Services.getConditons();
        await Services.getMentorTeams();

        await FirebaseMessaging.instance.subscribeToTopic('all');
        await FirebaseMessaging.instance.subscribeToTopic(Preferences.yid.toString());
        await FirebaseMessaging.instance.subscribeToTopic("t"+Preferences.tid.toString());
   if(Global.mTeam != null && Preferences.isMentor=="1"){

     await Preferences.setChangeTeam(
         kkId: Global.mTeam!.data![0].subKkId, kkLevel: "2", tid: Global.mTeam!.data![0].tid,mid: Global.mTeam!.data![0].mainKkId);
   }


        EasyLoading.dismiss();
        return true;
      } else {
        EasyLoading.showError("Invalid Mobile Number & Password.");
        return false;
      }
    } catch (e) {
      EasyLoading.dismiss();
      log("loginnn " + e.toString());

      return false;
    }
  }

  static Future<void> getMentorTeams() async {
    try {
      var url = Uri.parse(Global.getMentorTeams);
      Map<String, String> headers = {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${Preferences.token}",
      };

      await Preferences.getLoginData();
      Map<String, String> payload = {"kkid": Preferences.isOptionShow == "1"? Preferences.kkId.toString():Preferences.yid.toString()};
      print("payload " + payload.toString());
      var response = await http.post(url, headers: headers, body: jsonEncode(payload));
      print("sss " + response.body);
      MentorTeam data = MentorTeam.fromJson(jsonDecode(response.body));


      print("object ${data.data?.length}");
      if (data.error == false) {
        Global.mTeam = data;
      }
    } catch (e) {
      // EasyLoading.dismiss();
      log("sssssssssssssssssssssssss " + e.toString());
    }
  }

  static Future<Yuvak> getYuvakByTeam({BuildContext? context, String? kk_level, String? tid, String? kk_id}) async {
    try {
      print(kk_id);
      //EasyLoading.show();
      var url = Uri.parse(Global.getYuvakByTeam);
      Map<String, String> headers = {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${Preferences.token}",
      };

      Map<String, String> payload = {
        "kk_level": kk_level.toString(),
        "kk_id": kk_id.toString(),
        "tid": tid.toString(),
      };

      print(payload);
      var response = await http.post(url, headers: headers, body: jsonEncode(payload));
      print("sss " + response.body);
      Yuvak data = Yuvak.fromJson(jsonDecode(response.body));
      // EasyLoading.dismiss();
      if (data.error == false) {
        return data;
      } else {
        return Yuvak(totalCount: 0, data: [], error: null, totalIrregular: 0, totalRegular: 0);
      }
    } catch (e) {
      // EasyLoading.dismiss();
      log("sssssssssssssssssssssssss " + e.toString());
      return Yuvak(totalCount: 0, data: [], error: null, totalIrregular: 0, totalRegular: 0);
    }
  }


  static Future<Yuvak> getYuvakByCategory({BuildContext? context, String? kk_level,required String type,required String kk_id}) async {
    try {

      //EasyLoading.show();
      var url = Uri.parse(Global.getYuvakByCategory);
      Map<String, String> headers = {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${Preferences.token}",
      };

      Map<String, String> payload = {
        "kk_level": kk_level.toString(),
        "kk_id": kk_id.toString(),
        "type":type.toString()
      };

      print(payload);
      var response = await http.post(url, headers: headers, body: jsonEncode(payload));
      print("sss " + response.body);
      Yuvak data = Yuvak.fromJson(jsonDecode(response.body));
      // EasyLoading.dismiss();
      if (data.error == false) {
        return data;
      } else {
        return Yuvak(totalCount: 0, data: [], error: null, totalIrregular: 0, totalRegular: 0);
      }
    } catch (e) {
      // EasyLoading.dismiss();
      log("sssssssssssssssssssssssss " + e.toString());
      return Yuvak(totalCount: 0, data: [], error: null, totalIrregular: 0, totalRegular: 0);
    }
  }
  static Future<void> getEduOptions({BuildContext? context, String? gid}) async {
    // try {
    var url = Uri.parse(Global.getEduOptions);
    Map<String, String> headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer ${Preferences.token}",
    };
    var response = await http.post(url, headers: headers);
    print(">>>>Education ${response.body}");
    Global.edu = Edu.fromJson(jsonDecode(response.body));
    // } catch (e) {
    //   // EasyLoading.dismiss();
    //   log(e.toString());
    // }
  }static Future<void> getYuvakDept({BuildContext? context}) async {
    // try {
    var url = Uri.parse(Global.getYuvakDept);
    Map<String, String> headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer ${Preferences.token}",
    };
    var response = await http.post(url, headers: headers);
    print(">>>>Yuvak Type ${response.body}");
    Global.yuvakType = YuvakType.fromJson(jsonDecode(response.body));
    // } catch (e) {
    //   // EasyLoading.dismiss();
    //   log(e.toString());
    // }
  }

  static Future<void> getTeamsOption({BuildContext? context, String? gid}) async {
    try {
      var url = Uri.parse(Global.getTeamsOption);
      Map<String, String> headers = {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${Preferences.token}",
      };
      var response = await http.post(url, headers: headers);
      print("ssssssssssssssssss  " + response.body);
      Global.teams = Teams.fromJson(jsonDecode(response.body));
    } catch (e) {
      // EasyLoading.dismiss();
      log(e.toString());
    }
  }

  static Future<http.StreamedResponse> addYuvak({
    BuildContext? context,
    bool? isImg,
    String? image,
    String? selectedEdu,
    String? seid,
    String? name,
    String? fname,
    String? sname,
    String? dob,
    String? phone,
    String? address,
    String? city,
    String? pincode,
    String? state,
    String? country,
    String? remark,
    String? eduremark,
    String? date,
    String? tid,
    String? kkId,
    String? kkLevel,
    String? eyear,
    String? edesc,
    String? edumark,
    String? yuvakType,
  }) async {
    try {
      EasyLoading.show();
      var url = Uri.parse(Global.addYuvak);
      var request = await http.MultipartRequest('POST', url);
      if (isImg.toString() == "true") {
        var img = await http.MultipartFile.fromPath("image", image!);

        request.files.add(img);
      }

      Map<String, String> headers = {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${Preferences.token}",
      };
      request.headers.addAll(headers);

      request.fields["isImage"] = isImg.toString();
      request.fields["name"] = name.toString();
      request.fields["fname"] = fname.toString();
      request.fields["surname"] = sname.toString();
      request.fields["dob"] = dob.toString();
      request.fields["mobile"] = phone.toString();
      request.fields["tid"] = tid.toString();
      request.fields["kk_level"] = (int.parse(kkLevel.toString()) + 1).toString();
      request.fields["kk_id"] = kkId.toString();
      request.fields["eid"] = selectedEdu.toString();
      request.fields["seid"] = seid.toString();
      request.fields["address"] = address.toString();
      request.fields["city"] = city.toString();
      request.fields["state"] = state.toString();
      request.fields["pincode"] = pincode.toString();
      request.fields["country"] = country.toString();
      request.fields["emark"] = edumark.toString();
      request.fields["edesc"] = edesc.toString();
      request.fields["eyear"] = eyear.toString();
      request.fields["yuvakType"] = yuvakType.toString();
      print(request.fields);

      http.StreamedResponse res = await request.send();
      EasyLoading.dismiss();
      return res;
    } catch (e) {
      http.StreamedResponse? res;
      log(e.toString());
      EasyLoading.dismiss();
      return res!;
    }
  }

  static Future<http.StreamedResponse> updateYuvak({
    BuildContext? context,
    bool? isImg,
    String? image,
    String? selectedEdu,
    String? name,
    String? fname,
    String? sname,
    String? dob,
    String? phone,
    String? address,
    String? city,
    String? pincode,
    String? state,
    String? country,
    String? remark,
    String? eduremark,
    String? date,
    String? tid,
    String? kkId,
    String? aid,
    String? yid,
    String? eyear,
    String? edesc,
    String? edumark,
    String? kkLevel,
    String? yuvakType,
    String? newMobile,
    String? seid,
    String? newMobileNumber,
  }) async {
    try {
      EasyLoading.show();
      var url = Uri.parse(Global.updateYuvak);
      var request = await http.MultipartRequest('POST', url);
      if (isImg.toString() == "true") {
        var img = await http.MultipartFile.fromPath("image", image!);

        request.files.add(img);
      }

      Map<String, String> headers = {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${Preferences.token}",
      };
      request.headers.addAll(headers);

      request.fields["isImage"] = isImg.toString();
      request.fields["name"] = name.toString();

      request.fields["fname"] = fname.toString();
      request.fields["surname"] = sname.toString();
      request.fields["dob"] = dob.toString();
      request.fields["mobile"] = phone.toString();
      request.fields["tid"] = tid.toString();
      request.fields["kk_level"] = (int.parse(kkLevel.toString()) + 1).toString();
      request.fields["kk_id"] = kkId.toString();
      request.fields["eid"] = selectedEdu.toString();
      request.fields["address"] = address.toString();
      request.fields["city"] = city.toString();
      request.fields["state"] = state.toString();
      request.fields["pincode"] = pincode.toString();
      request.fields["seid"] = seid.toString();
      request.fields["country"] = country.toString();
      request.fields["aid"] = aid.toString();
      request.fields["yid"] = yid.toString();
      request.fields["emark"] = edumark.toString();
      request.fields["edesc"] = edesc.toString();
      request.fields["eyear"] = eyear.toString();
      request.fields["yuvakType"] = yuvakType.toString();

      request.fields["newMobileNumber"] = newMobileNumber.toString();

      print(request.fields);

      http.StreamedResponse res = await request.send();
      EasyLoading.dismiss();
      return res;
    } catch (e) {
      http.StreamedResponse? res;
      log(e.toString());
      EasyLoading.dismiss();
      return res!;
    }
  }

  static Future<void> addNewRemark(
      {BuildContext? context, String? remark, String? yid, String? sid, String? taskid, String? remarkType}) async {
    try {
      EasyLoading.show();
      var url = Uri.parse(Global.addRemarks);
      Map<String, String> headers = {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${Preferences.token}",
      };

      Map<String, String> payload = {
        "remark": remark.toString(),
        "yid": yid.toString(),
        "rel": remarkType.toString(),
        "sid": sid.toString(),
        "taskid": taskid.toString(),
      };
      var response = await http.post(url, headers: headers, body: jsonEncode(payload));
      print(response.body);
      EasyLoading.dismiss();
    } catch (e) {
      EasyLoading.dismiss();
      log(e.toString());
    }
  }

  static Future<void> updateRemark({BuildContext? context, String? remark, String? rid, String? remarkType}) async {
    try {
      print("sssssssssssssssss");
      EasyLoading.show();
      var url = Uri.parse(Global.updateRemarks);
      Map<String, String> headers = {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${Preferences.token}",
      };

      Map<String, String> payload = {
        "remark": remark.toString(),
        "rid": rid.toString(),
        "rel": remarkType.toString(),
      };

      var response = await http.post(url, headers: headers, body: jsonEncode(payload));
      print(response.body);
      EasyLoading.dismiss();
    } catch (e) {
      EasyLoading.dismiss();
      log(e.toString());
    }
  }

  static Future<Remark> getRemarkByYuvak({BuildContext? context, String? yid}) async {
    try {
      var url = Uri.parse(Global.getRemarkByYuvak);
      Map<String, String> headers = {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${Preferences.token}",
      };

      Map<String, String> payload = {
        "yid": yid.toString(),
      };
      var response = await http.post(url, headers: headers, body: jsonEncode(payload));
      print(response.body);

      Remark remark = Remark.fromJson(jsonDecode(response.body));

      if (remark.error == false) {
        return remark;
      } else {
        return Remark();
      }
    } catch (e) {
      log(e.toString());
      return Remark();
    }
  }

  static Future<Yuvak> getOnlyKK({BuildContext? context, String? yid}) async {
    try {
      //EasyLoading.show();
      var url = Uri.parse(Global.getOnlyKK);
      Map<String, String> headers = {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${Preferences.token}",
      };
      print({"kk_tid": Preferences.tid.toString(), "kk_level": Preferences.kkLevel.toString()});
      var response = await http.post(url,
          headers: headers,
          body: json.encode({
            "kk_tid": Preferences.tid.toString(),
            "kk_level": Preferences.kkLevel.toString(),
          }));

      Yuvak data = Yuvak.fromJson(jsonDecode(response.body));

      if (data.error == false) {
        return data;
      } else {
        return Yuvak();
      }
    } catch (e) {
      // EasyLoading.dismiss();
      log(e.toString());
      return Yuvak();
    }
  }

  static Future<void> changeTeam({BuildContext? context, String? old_kk, String? new_kk}) async {
    try {
      EasyLoading.show();
      var url = Uri.parse(Global.changeTeam);
      Map<String, String> headers = {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${Preferences.token}",
      };

      Map<String, String> payload = {
        "old_kk": old_kk.toString(),
        "new_kk": new_kk.toString(),
      };

      print(payload);
      var response = await http.post(url, headers: headers, body: jsonEncode(payload));

      EasyLoading.dismiss();

      print(response.body);

      if (jsonDecode(response.body)['error'] == false) {
        Navigator.pushReplacement(
            context!,
            CupertinoPageRoute(
              builder: (context) => SplashScreen(),
            ));
      } else {
        EasyLoading.showError("Contact to admin.");
      }
    } catch (e) {
      EasyLoading.dismiss();
      log(e.toString());
    }
  }

  static Future<void> updateLocation(String? yid, String? longitude, String? latitude) async {
    try {
      EasyLoading.show();
      var url = Uri.parse(Global.updateLongLate);
      Map<String, String> headers = {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${Preferences.token}",
      };

      Map<String, String> payload = {
        "yid": yid.toString(),
        "longi": longitude.toString(),
        "lat": latitude.toString(),
      };
      var response = await http.post(url, headers: headers, body: jsonEncode(payload));
      print(response.body);
      EasyLoading.dismiss();
      EasyLoading.showSuccess("Location Updated.");
    } catch (e) {
      EasyLoading.dismiss();
      log(e.toString());
    }
  }

  static Future<bool> changePassword({BuildContext? context, String? yid, String? password}) async {
    try {
      EasyLoading.show();
      var url = Uri.parse(Global.changePassword);
      Map<String, String> headers = {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${Preferences.token}",
      };

      Map<String, String> payload = {
        "yid": yid.toString(),
        "password": password.toString(),
      };
      var response = await http.post(url, headers: headers, body: jsonEncode(payload));
      print(response.body);

      EasyLoading.dismiss();
      if (jsonDecode(response.body)['error'] == false) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      EasyLoading.dismiss();
      log(e.toString());
      return false;
    }
  }

  static Future<bool> updateLogin({BuildContext? context, String? yid, String? status}) async {
    try {
      EasyLoading.show();
      var url = Uri.parse(Global.updateLogin);
      Map<String, String> headers = {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${Preferences.token}",
      };

      Map<String, String> payload = {
        "yid": yid.toString(),
        "status": status.toString(),
      };
      var response = await http.post(url, headers: headers, body: jsonEncode(payload));
      print(response.body);

      EasyLoading.dismiss();
      if (jsonDecode(response.body)['error'] == false) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      EasyLoading.dismiss();
      log(e.toString());
      return false;
    }
  }

  static Future<bool> createSabha(
      {BuildContext? context, String? kk_id, String? title, String? date, String? time, String? isSabha}) async {
    try {
      EasyLoading.show();
      var url = Uri.parse(Global.addSabha);

      Map<String, String> headers = {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${Preferences.token}",
      };

      Map<String, String> payload = {
        "date": date.toString(),
        "kk_id": kk_id.toString(),
        "title": title.toString(),
        "time": time.toString(),
        "isSabha": isSabha.toString(),
      };

      var response = await http.post(url, headers: headers, body: jsonEncode(payload));

      if (isSabha.toString() == "1") {
        var sabhaNoti = Uri.parse(Global.sendSabhaNotification);
        Map<String, String> notiPayload = {
          "kk_id": kk_id.toString(),
          "title": title.toString(),
        };
        http.post(sabhaNoti, headers: headers, body: jsonEncode(notiPayload));
      }

      print(response.body);

      EasyLoading.dismiss();
      if (jsonDecode(response.body)['error'] == false) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      EasyLoading.dismiss();
      log(e.toString());
      return false;
    }
  }

  static Future<bool> updateSabha(
      {BuildContext? context, String? sid, String? title, String? date, String? time, String? isSabha}) async {
    try {
      EasyLoading.show();
      var url = Uri.parse(Global.updateSabha);
      Map<String, String> headers = {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${Preferences.token}",
      };

      Map<String, String> payload = {
        "date": date.toString(),
        "sid": sid.toString(),
        "title": title.toString(),
        "time": time.toString(),
        "isSabha": isSabha.toString(),
      };
      var response = await http.post(url, headers: headers, body: jsonEncode(payload));
      print(response.body);

      EasyLoading.dismiss();
      if (jsonDecode(response.body)['error'] == false) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      EasyLoading.dismiss();
      log(e.toString());
      return false;
    }
  }

  static Future<Sabha> getSabhaByKK({BuildContext? context, String? kkId}) async {
    try {
      //EasyLoading.show();
      var url = Uri.parse(Global.getSabhaByKK);
      Map<String, String> headers = {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${Preferences.token}",
      };
      Map<String, String> payload = {
        "kk_id": kkId.toString(),
      };
      var response = await http.post(url, headers: headers, body: jsonEncode(payload));

      log(response.body);
      Sabha data = Sabha.fromJson(jsonDecode(response.body));

      if (data.error == false) {
        return data;
      } else {
        return Sabha();
      }
    } catch (e) {
      // EasyLoading.dismiss();
      log(e.toString());
      return Sabha();
    }
  }

  static Future<Yuvak> getSearchYuvak({BuildContext? context, required String query, required String type}) async {
    try {
      // EasyLoading.show();
      await Preferences.getLoginData();
      var url = Uri.parse(Global.getSearchYuvak);
      Map<String, String> headers = {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${Preferences.token}",
      };
      Map<String, String> payload = {
        "kk_level": Preferences.kkLevel.toString(),
        "tid": Preferences.tid.toString(),
        "query": query,
        "type": type,
      };

      print(payload);
      var response = await http.post(url, headers: headers, body: jsonEncode(payload));

      log(response.body);
      Yuvak data = Yuvak.fromJson(jsonDecode(response.body));

      if (data.error == false) {
        // EasyLoading.dismiss();
        return data;
      } else {
        // EasyLoading.dismiss();
        return Yuvak();
      }
    } catch (e) {
      // EasyLoading.dismiss();
      log(e.toString());
      return Yuvak();
    }
  }

  static Future<Yuvak> getAttYuvak({BuildContext? context, String? kk_level, String? tid, String? sid, String? kk_id}) async {
    //  try {
    print(kk_id);
    //EasyLoading.show();
    var url = Uri.parse(Global.getAttYuvak);
    Map<String, String> headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer ${Preferences.token}",
    };

    Map<String, String> payload = {
      "kk_level": kk_level.toString(),
      "kk_id": kk_id.toString(),
      "tid": tid.toString(),
      "sid": sid.toString(),
    };

    print(payload);
    var response = await http.post(url, headers: headers, body: jsonEncode(payload));
    log(response.body);
    Yuvak data = Yuvak.fromJson(jsonDecode(response.body));
    // EasyLoading.dismiss();
    if (data.error == false) {
      return data;
    } else {
      return Yuvak(data: [], error: null, totalRegular: 0, totalIrregular: 0, totalCount: 0);
    }
    // } catch (e) {
    //   // EasyLoading.dismiss();
    //   log(e.toString());
    //   return Yuvak(
    //       data: [],
    //       error: null,
    //       totalRegular: 0,
    //       totalIrregular: 0,
    //       totalCount: 0);
    // }
  }

  static Future<void> updateAtt({BuildContext? context, String? sid, String? yid, String? status}) async {
    try {
      print("sssssssssssssssss");
      EasyLoading.show();
      var url = Uri.parse(Global.updateAtt);
      Map<String, String> headers = {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${Preferences.token}",
      };

      Map<String, String> payload = {
        "sid": sid.toString(),
        "yid": yid.toString(),
        "status": status.toString(),
      };
      var response = await http.post(url, headers: headers, body: jsonEncode(payload));
      print(response.body);
      EasyLoading.dismiss();
    } catch (e) {
      EasyLoading.dismiss();
      log(e.toString());
    }
  }

  static Future<Alerts> getAltersByKK({
    BuildContext? context,
    String? kk_id,
  }) async {
    try {
      print(kk_id);
      //EasyLoading.show();
      var url = Uri.parse(Global.getAltersByKK);
      Map<String, String> headers = {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${Preferences.token}",
      };

      Map<String, String> payload = {
        "kk_id": kk_id.toString(),
      };

      print(payload);
      var response = await http.post(url, headers: headers, body: jsonEncode(payload));
      // log("aaaaaaaaaaa"+response.body);
      Alerts data = Alerts.fromJson(jsonDecode(response.body));

      if (data.error == false) {
        return data;
      } else {
        return Alerts();
      }
    } catch (e) {
      log(e.toString());
      return Alerts();
    }
  }

  static Future<BirthDay> getUpcomingBday({
    BuildContext? context,
    String? kk_id,
    String? kk_level,
    String? tid,
  }) async {
    try {
      print(kk_id);
      //EasyLoading.show();
      var url = Uri.parse(Global.getUpcomingBday);
      Map<String, String> headers = {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${Preferences.token}",
      };

      Map<String, String> payload = {
        "kk_id": kk_id.toString(),
        "kk_level": kk_level.toString(),
        "tid": tid.toString(),
      };

      //  print(payload);
      var response = await http.post(url, headers: headers, body: jsonEncode(payload));
      print("Birth " + response.body);
      BirthDay data = BirthDay.fromJson(jsonDecode(response.body));

      if (data.error == false) {
        return data;
      } else {
        return BirthDay();
      }
    } catch (e) {
      log(e.toString());
      return BirthDay();
    }
  }

  static Future<Conditions> getConditons() async {
    try {
      //EasyLoading.show();
      var url = Uri.parse(Global.getConditons);
      Map<String, String> headers = {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${Preferences.token}",
      };
      var response = await http.post(url, headers: headers);
      print(response.body);
      Conditions data = Conditions.fromJson(jsonDecode(response.body));
      Global.conditions = data;
      if (data.error == false) {
        return data;
      } else {
        return Conditions();
      }
    } catch (e) {
      log(e.toString());
      return Conditions();
    }
  }

  static Future<void> sendAllNotification({BuildContext? context, String? title, String? body, String? topic}) async {
    try {
      EasyLoading.show();
      var url = Uri.parse(Global.sendAllNotification);
      Map<String, String> headers = {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${Preferences.token}",
      };

      Map<String, String> payload = {
        "title": title.toString(),
        "subtitle": body.toString(),
        "topic": topic.toString(),
      };

      var response = await http.post(url, headers: headers, body: jsonEncode(payload));
      print(response.body);
      EasyLoading.showSuccess("Message sent successfully.");

      EasyLoading.dismiss();
    } catch (e) {
      EasyLoading.dismiss();
      log(e.toString());
    }
  }

  static Future<bool> addNewTaskByYuvak({BuildContext? context, String? yid, String? lastDate, String? title}) async {
    try {
      EasyLoading.show();
      var url = Uri.parse(Global.addNewTaskByYuvak);
      Map<String, String> headers = {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${Preferences.token}",
      };

      Map<String, String> payload = {
        "yid": yid.toString(),
        "lastdate": lastDate.toString(),
        "title": title.toString(),
      };
      var response = await http.post(url, headers: headers, body: jsonEncode(payload));
      print(response.body);

      EasyLoading.dismiss();
      if (jsonDecode(response.body)['error'] == false) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      EasyLoading.dismiss();
      log(e.toString());
      return false;
    }
  }

  static Future<bool> updateTaskByYuvak(
      {BuildContext? context, String? taskid, String? lastDate, String? title, String? isComp}) async {
    try {
      EasyLoading.show();
      var url = Uri.parse(Global.updateTaskByYuvak);
      Map<String, String> headers = {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${Preferences.token}",
      };

      Map<String, String> payload = {
        "taskid": taskid.toString(),
        "lastdate": lastDate.toString(),
        "title": title.toString(),
        "isComp": isComp.toString(),
      };
      print(payload.toString());
      var response = await http.post(url, headers: headers, body: jsonEncode(payload));
      print(response.body);

      EasyLoading.dismiss();
      if (jsonDecode(response.body)['error'] == false) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      EasyLoading.dismiss();
      log(e.toString());
      return false;
    }
  }

  static Future<Tasks> getAllTaskByYuvak({BuildContext? context, String? yid}) async {
    //  try {
    //  EasyLoading.show();
    var url = Uri.parse(Global.getAllTaskByYuvak);
    Map<String, String> headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer ${Preferences.token}",
    };

    Map<String, String> payload = {
      "yid": yid.toString(),
    };

    var response = await http.post(url, headers: headers, body: jsonEncode(payload));
    // print(response.body);

    Tasks data = Tasks.fromJson(jsonDecode(response.body));
    if (data.error == false) {
      return data;
    } else {
      return Tasks();
    }
    // } catch (e) {
    //   //EasyLoading.dismiss();
    //   log(e.toString());
    //   return Tasks();
    // }
  }

  static Future<KKTask> getAllTaskByKK({BuildContext? context, String? kk_id, String? kk_level, String? tid}) async {
    //   try {
    //  EasyLoading.show();
    var url = Uri.parse(Global.getAllTaskByKK);
    Map<String, String> headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer ${Preferences.token}",
    };

    Map<String, String> payload = {
      "kk_id": kk_id.toString(),
      "kk_level": kk_level.toString(),
      "tid": tid.toString(),
    };

    var response = await http.post(url, headers: headers, body: jsonEncode(payload));
    print(response.body);

    KKTask data = KKTask.fromJson(jsonDecode(response.body));
    if (data.error == false) {
      return data;
    } else {
      return KKTask();
    }
    // } catch (e) {
    //   //EasyLoading.dismiss();
    //   log(e.toString());
    //   return KKTask();
    // }
  }

  static Future<Report> yuvakXlReport({BuildContext? context, String? kk_id, String? kk_level, String? tid}) async {
    try {
      EasyLoading.show();
      var url = Uri.parse(Global.yuvakXlReport);
      Map<String, String> headers = {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${Preferences.token}",
      };

      Map<String, String> payload = {
        "kk_id": kk_id.toString(),
        "kk_level": kk_level.toString(),
        "tid": tid.toString(),
      };

      var response = await http.post(url, headers: headers, body: jsonEncode(payload));
      print(response.body);

      Report data = Report.fromJson(jsonDecode(response.body));
      if (data.error == false) {
        EasyLoading.dismiss();
        return data;
      } else {
        EasyLoading.dismiss();
        return Report();
      }
    } catch (e) {
      EasyLoading.dismiss();
      log(e.toString());
      return Report();
    }
  }

  static Future<bool> sendBdayNotificationToKK({
    BuildContext? context,
    String? new_kk_id,
    String? nid,
    String? yid,
  }) async {
    try {
      //  EasyLoading.show();
      var url = Uri.parse(Global.sendBdayNotificationToKK);
      Map<String, String> headers = {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${Preferences.token}",
      };

      Map<String, String> payload = {
        "new_kk_id": new_kk_id.toString(),
        "nid": nid.toString(),
        "yid": yid.toString(),
      };

      var response = await http.post(url, headers: headers, body: jsonEncode(payload));
      print(response.body);

      KKTask data = KKTask.fromJson(jsonDecode(response.body));
      if (data.error == false) {
        EasyLoading.showSuccess("Successfully forwarded.");
        return true;
      } else {
        return false;
      }
    } catch (e) {
      //EasyLoading.dismiss();
      log(e.toString());
      return false;
    }
  }

  static Future<DefaultMsg> getDefaultMsg() async {
    // try {

    //EasyLoading.show();
    var url = Uri.parse(Global.defaultMsg);
    Map<String, String> headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer ${Preferences.token}",
    };

    Map<String, String> payload = {
      "kk_id": Preferences.yid.toString(),
    };

    print(payload);
    var response = await http.post(url, headers: headers, body: jsonEncode(payload));
    print(response.body);
    DefaultMsg data = DefaultMsg.fromJson(jsonDecode(response.body));

    if (data.error == false) {
      return data;
    } else {
      return DefaultMsg();
    }
    // } catch (e) {
    //   log(e.toString());
    //   return DefaultMsg();
    // }
  }

  static Future<void> insertDefaultMsg({
    BuildContext? context,
    String? msg,
    String? type,
  }) async {
    try {
      EasyLoading.show();
      var url = Uri.parse(Global.insertDefaultMsg);
      Map<String, String> headers = {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${Preferences.token}",
      };

      Map<String, String> payload = {
        "kk_id": Preferences.yid.toString(),
        "type": type.toString(),
        "msg": msg.toString(),
      };

      print(payload);
      var response = await http.post(url, headers: headers, body: jsonEncode(payload));

      if (jsonDecode(response.body)['error'] == false) {
        EasyLoading.showSuccess("Successfully saved messages.");
      } else {
        EasyLoading.showSuccess("Unable to save your messages.");
      }
    } catch (e) {
      log(e.toString());
    }
  }

  static Future<Padharamani> getPresentYuvak({
    BuildContext? context,
    String? sid,
  }) async {
    // try {
    //  EasyLoading.show();
    var url = Uri.parse(Global.getPresentYuvak);
    Map<String, String> headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer ${Preferences.token}",
    };

    Map<String, String> payload = {
      "sid": sid.toString(),
      "yid": Preferences.yid.toString(),
    };
    print(payload);

    var response = await http.post(url, headers: headers, body: jsonEncode(payload));
    print(response.body);

    Padharamani data = Padharamani.fromJson(jsonDecode(response.body));
    return data;
    // } catch (e) {
    //
    //   //EasyLoading.dismiss();
    //   log(e.toString());
    //   return Padharamani();
    //
    // }
  }

  static Future<Report> yuvakXlPadhramniReport(
      {BuildContext? context, String? kk_id, String? sid, String? kk_level, String? tid}) async {
    try {
      EasyLoading.show();
      var url = Uri.parse(Global.yuvakXlPadhramniReport);
      Map<String, String> headers = {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${Preferences.token}",
      };

      Map<String, String> payload = {
        "sid": sid.toString(),
        "kk_id": kk_id.toString(),
        "kk_level": kk_level.toString(),
        "tid": tid.toString(),
      };

      var response = await http.post(url, headers: headers, body: jsonEncode(payload));
      print(response.body);

      Report data = Report.fromJson(jsonDecode(response.body));
      if (data.error == false) {
        EasyLoading.dismiss();
        return data;
      } else {
        EasyLoading.dismiss();
        return Report();
      }
    } catch (e) {
      EasyLoading.dismiss();
      log(e.toString());
      return Report();
    }
  }


  static Future<void> deleteYuvak(
      {BuildContext? context, String? yid,String? isDelete}) async {
    try {
      EasyLoading.show();
      var url = Uri.parse(Global.deleteYuvak);
      Map<String, String> headers = {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${Preferences.token}",
      };

      Map<String, String> payload = {
        "yid": yid.toString(),
        "isDelete": isDelete.toString()
      };
      print(payload);
      var response = await http.post(url, headers: headers, body: jsonEncode(payload));
      print("delete Yuvak "+response.body);

      EasyLoading.dismiss();
      if (jsonDecode(response.body)['error'] == false) {
        EasyLoading.showSuccess("Yuvak Deleted");
      } else {
        EasyLoading.showSuccess("Yuvak Not Deleted");
      }
    } catch (e) {
      EasyLoading.dismiss();
      log(e.toString());

    }
  }
}
