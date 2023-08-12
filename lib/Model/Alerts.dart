class Alerts {
  bool? error;
  List<Data>? data;
  List<Alters>? alters;

  Alerts({this.error, this.data, this.alters});

  Alerts.fromJson(Map<String, dynamic> json) {
    error = json['error'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    if (json['alters'] != null) {
      alters = <Alters>[];
      json['alters'].forEach((v) {
        alters!.add(new Alters.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['error'] = this.error;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    if (this.alters != null) {
      data['alters'] = this.alters!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? nid;
  int? yid;
  int? kkId;
  int? isDeleted;
  int? isForward;
  String? cdt;
  int? isRandom;
  String? name;
  String? fname;
  String? surname;
  String? dob;
  String? mobile;
  int? aid;
  int? fid;
  int? mid;
  int? tid;
  int? kkLevel;
  int? isLogin;
  int? eid;
  String? password;
  String? img;
  String? longi;
  String? lat;
  int? gid;
  String? tname;
  Kk? kk;

  Data(
      {this.nid,
        this.yid,
        this.kkId,
        this.isDeleted,
        this.isForward,
        this.cdt,
        this.isRandom,
        this.name,
        this.fname,
        this.surname,
        this.dob,
        this.mobile,
        this.aid,
        this.fid,
        this.mid,
        this.tid,
        this.kkLevel,
        this.isLogin,
        this.eid,
        this.password,
        this.img,
        this.longi,
        this.lat,
        this.gid,
        this.tname,
        this.kk});

  Data.fromJson(Map<String, dynamic> json) {
    nid = int.parse(json['nid'].toString());
    yid = int.parse(json['yid'].toString());
    kkId = int.parse(json['kk_id'].toString());
    isDeleted = int.parse(json['isDeleted'].toString());
    isForward = int.parse(json['isForward'].toString());
    cdt = json['cdt'];
    isRandom = int.parse(json['isRandom'].toString());
    name = json['name'];
    fname = json['fname'];
    surname = json['surname'];
    dob =json['dob'];
    mobile =json['mobile'];
    aid = int.parse(json['aid'].toString());
    fid = int.parse(json['fid'].toString());
    mid = int.parse(json['mid'].toString());
    tid = int.parse(json['tid'].toString());
    kkLevel = int.parse(json['kk_level'].toString());
    isLogin = int.parse(json['isLogin'].toString());
    eid = int.parse(json['eid'].toString());
    password =json['password'];
    img = json['img'];
    longi = json['longi'];
    lat = json['lat'];
    gid = int.parse(json['gid'].toString());
    tname = json['tname'];
    kk = json['kk'] != null ? new Kk.fromJson(json['kk']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['nid'] = this.nid;
    data['yid'] = this.yid;
    data['kk_id'] = this.kkId;
    data['isDeleted'] = this.isDeleted;
    data['isForward'] = this.isForward;
    data['cdt'] = this.cdt;
    data['isRandom'] = this.isRandom;
    data['name'] = this.name;
    data['fname'] = this.fname;
    data['surname'] = this.surname;
    data['dob'] = this.dob;
    data['mobile'] = this.mobile;
    data['aid'] = this.aid;
    data['fid'] = this.fid;
    data['mid'] = this.mid;
    data['tid'] = this.tid;
    data['kk_level'] = this.kkLevel;
    data['isLogin'] = this.isLogin;
    data['eid'] = this.eid;
    data['password'] = this.password;
    data['img'] = this.img;
    data['longi'] = this.longi;
    data['lat'] = this.lat;
    data['gid'] = this.gid;
    data['tname'] = this.tname;
    if (this.kk != null) {
      data['kk'] = this.kk!.toJson();
    }
    return data;
  }
}

class Kk {
  int? yid;
  String? name;
  String? fname;
  String? surname;
  String? dob;
  String? mobile;
  int? aid;
  int? fid;
  int? mid;
  int? tid;
  int? kkLevel;
  int? kkId;
  int? isLogin;
  int? eid;
  String? cdt;
  String? password;
  String? img;
  String? longi;
  String? lat;
  int? isDeleted;

  Kk(
      {this.yid,
        this.name,
        this.fname,
        this.surname,
        this.dob,
        this.mobile,
        this.aid,
        this.fid,
        this.mid,
        this.tid,
        this.kkLevel,
        this.kkId,
        this.isLogin,
        this.eid,
        this.cdt,
        this.password,
        this.img,
        this.longi,
        this.lat,
        this.isDeleted});

  Kk.fromJson(Map<String, dynamic> json) {
    yid = int.parse(json['yid'].toString());
    name = json['name'];
    fname = json['fname'];
    surname = json['surname'];
    dob = json['dob'];
    mobile = json['mobile'];
    aid = int.parse(json['aid'].toString());
    fid = int.parse(json['fid'].toString());
    mid = int.parse(json['mid'].toString());
    tid = int.parse(json['tid'].toString());
    kkLevel = int.parse(json['kk_level'].toString());
    kkId = int.parse(json['kk_id'].toString());
    isLogin = int.parse(json['isLogin'].toString());
    eid = int.parse(json['eid'].toString());
    cdt = json['cdt'];
    password = json['password'];
    img = json['img'];
    longi = json['longi'];
    lat = json['lat'];
    isDeleted = int.parse(json['isDeleted'].toString());
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['yid'] = this.yid;
    data['name'] = this.name;
    data['fname'] = this.fname;
    data['surname'] = this.surname;
    data['dob'] = this.dob;
    data['mobile'] = this.mobile;
    data['aid'] = this.aid;
    data['fid'] = this.fid;
    data['mid'] = this.mid;
    data['tid'] = this.tid;
    data['kk_level'] = this.kkLevel;
    data['kk_id'] = this.kkId;
    data['isLogin'] = this.isLogin;
    data['eid'] = this.eid;
    data['cdt'] = this.cdt;
    data['password'] = this.password;
    data['img'] = this.img;
    data['longi'] = this.longi;
    data['lat'] = this.lat;
    data['isDeleted'] = this.isDeleted;
    return data;
  }
}

class Alters {
  int? nid;
  int? yid;
  int? kkId;
  int? isDeleted;
  int? isForward;
  String? cdt;
  int? isRandom;
  String? name;
  String? fname;
  String? surname;
  String? dob;
  String? mobile;
  int? aid;
  int? fid;
  int? mid;
  int? tid;
  int? kkLevel;
  int? isLogin;
  int? eid;
  String? password;
  String? img;
  String? longi;
  String? lat;
  int? gid;
  String? tname;

  Alters(
      {this.nid,
        this.yid,
        this.kkId,
        this.isDeleted,
        this.isForward,
        this.cdt,
        this.isRandom,
        this.name,
        this.fname,
        this.surname,
        this.dob,
        this.mobile,
        this.aid,
        this.fid,
        this.mid,
        this.tid,
        this.kkLevel,
        this.isLogin,
        this.eid,
        this.password,
        this.img,
        this.longi,
        this.lat,
        this.gid,
        this.tname});

  Alters.fromJson(Map<String, dynamic> json) {
    nid = int.parse(json['nid'].toString());
    yid = int.parse(json['yid'].toString());
    kkId = int.parse(json['kk_id'].toString());
    isDeleted = int.parse(json['isDeleted'].toString());
    isForward = int.parse(json['isForward'].toString());
    cdt = json['cdt'];
    isRandom = int.parse(json['isRandom'].toString());
    name = json['name'];
    fname = json['fname'];
    surname = json['surname'];
    dob = json['dob'];
    mobile = json['mobile'];
    aid = int.parse(json['aid'].toString());
    fid = int.parse(json['fid'].toString());
    mid = int.parse(json['mid'].toString());
    tid = int.parse(json['tid'].toString());
    kkLevel = int.parse(json['kk_level'].toString());
    isLogin = int.parse(json['isLogin'].toString());
    eid = int.parse(json['eid'].toString());
    password = json['password'];
    img = json['img'];
    longi = json['longi'];
    lat = json['lat'];
    gid = int.parse(json['gid'].toString());
    tname =json['tname'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['nid'] = this.nid;
    data['yid'] = this.yid;
    data['kk_id'] = this.kkId;
    data['isDeleted'] = this.isDeleted;
    data['isForward'] = this.isForward;
    data['cdt'] = this.cdt;
    data['isRandom'] = this.isRandom;
    data['name'] = this.name;
    data['fname'] = this.fname;
    data['surname'] = this.surname;
    data['dob'] = this.dob;
    data['mobile'] = this.mobile;
    data['aid'] = this.aid;
    data['fid'] = this.fid;
    data['mid'] = this.mid;
    data['tid'] = this.tid;
    data['kk_level'] = this.kkLevel;
    data['isLogin'] = this.isLogin;
    data['eid'] = this.eid;
    data['password'] = this.password;
    data['img'] = this.img;
    data['longi'] = this.longi;
    data['lat'] = this.lat;
    data['gid'] = this.gid;
    data['tname'] = this.tname;
    return data;
  }
}