import 'package:shared_preferences/shared_preferences.dart';

import 'Model/LoginData.dart';
import 'package:atmiyayuvak/Model/Yuvak.dart';
class Preferences {
  static SharedPreferences? _preferences;


  static String? yid;
  static String? name;
  static String? fname;
  static String? surname;
  static String? dob;
  static String? mobile;
  static String? aid;
  static String? fid;
  static String? mid;
  static String? tid;
  static String? kkId;
  static String? kkLevel;
  static String? isLogin;
  static String? eid;
  static String? token;
  static String? isOptionShow;
  static String? img;
  static String? isMentor;
  static String? type;
  static Data? data;

  static Future init() async {  _preferences = await SharedPreferences.getInstance();
  }


  static Future<void> setLoginData(LoginData data) async {
    await _preferences!.setString("yid", data.yid.toString());
    await _preferences!.setString("name", data.name.toString());
    await _preferences!.setString("fname", data.fname.toString());
    await _preferences!.setString("surname", data.surname.toString());
    await _preferences!.setString("dob", data.dob.toString());
    await _preferences!.setString("mobile", data.mobile.toString());
    await _preferences!.setString("aid", data.aid.toString());
    await _preferences!.setString("fid", data.fid.toString());
    await _preferences!.setString("mid", data.mid.toString());
    await _preferences!.setString("tid", data.tid.toString());
    await _preferences!.setString("kkId", data.kkId.toString());
    await _preferences!.setString("kkLevel", data.kkLevel.toString());
    await _preferences!.setString("isLogin", data.isLogin.toString());
    await _preferences!.setString("eid", data.eid.toString());
    await _preferences!.setString("token", data.token.toString());
    await _preferences!.setString("img", data.img.toString());
    await _preferences!.setString("isMentor", data.isMentor.toString());
    await _preferences!.setString("type", data.type.toString());
  }

  static Future<void> setChangeTeam({mid,kkId,tid,kkLevel}) async {
    await _preferences!.setString("yid", kkId.toString());
    await _preferences!.setString("kkId", mid.toString());

    await _preferences!.setString("tid", tid.toString());
    await _preferences!.setString("kkLevel", kkLevel.toString());
    await _preferences!.setString("isOptionShow", "1");
    await getLoginData();
  }

  static Future<void> getLoginData() async {
    yid = await _preferences!.getString("yid");
    name = await _preferences!.getString("name");
    fname =  await _preferences!.getString("fname");
    surname = await _preferences!.getString("surname");
    dob = await _preferences!.getString("dob");
    mobile = await _preferences!.getString("mobile");
    aid = await _preferences!.getString("aid");
    fid = await _preferences!.getString("fid");
    mid =await _preferences!.getString("mid");
    tid=await _preferences!.getString("tid");
    kkId = await _preferences!.getString("kkId");
    kkLevel = await _preferences!.getString("kkLevel");
    isLogin = await _preferences!.getString("isLogin");
    eid = await _preferences!.getString("eid");
    token = await _preferences!.getString("token");
    img = await _preferences!.getString("img");
    isMentor = await _preferences!.getString("isMentor");
    isOptionShow = await _preferences!.getString("isOptionShow");
    type = await _preferences!.getString("type");


  }


  static Future<void> setLogout() async {
await setChangeTeam(mid: "",tid: "",kkLevel: "",kkId: "");
    await _preferences!.setString("token", "0");
    await _preferences!.setString("isOptionShow", "0");

  }
}
