class Padharamani {
  bool? error;
  int? total;
  int? doneP;
  int? cancel;
  int? remaining;
  List<Data>? data;

  Padharamani(
      {this.error,
        this.total,
        this.doneP,
        this.cancel,
        this.remaining,
        this.data});

  Padharamani.fromJson(Map<String, dynamic> json) {
    error = json['error'];
    total = json['total'];
    doneP = json['doneP'];
    cancel = json['cancel'];
    remaining = json['remaining'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['error'] = this.error;
    data['total'] = this.total;
    data['doneP'] = this.doneP;
    data['cancel'] = this.cancel;
    data['remaining'] = this.remaining;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? yid;
  String? name;
  String? fname;
  String? surname;
  String? dob;
  String? mobile;
  String? aid;
  String? fid;
  String? mid;
  String? tid;
  String? kkLevel;
  String? kkId;
  String? isLogin;
  String? eid;
  String? edesc;
  String? eyear;
  String? emark;
  String? cdt;
  String? password;
  String? img;
  String? longi;
  String? lat;
  String? isDeleted;
  String? kname;
  String? kfname;
  String? ksname;
  String? tname;
  String? st;

  Data(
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
        this.edesc,
        this.eyear,
        this.emark,
        this.cdt,
        this.password,
        this.img,
        this.longi,
        this.lat,
        this.isDeleted,
        this.kname,
        this.kfname,
        this.ksname,
        this.tname,
        this.st});

  Data.fromJson(Map<String, dynamic> json) {
    yid = json['yid'];
    name = json['name'];
    fname = json['fname'];
    surname = json['surname'];
    dob = json['dob'];
    mobile = json['mobile'];
    aid = json['aid'];
    fid = json['fid'];
    mid = json['mid'];
    tid = json['tid'];
    kkLevel = json['kk_level'];
    kkId = json['kk_id'];
    isLogin = json['isLogin'];
    eid = json['eid'];
    edesc = json['edesc'];
    eyear = json['eyear'];
    emark = json['emark'];
    cdt = json['cdt'];
    password = json['password'];
    img = json['img'];
    longi = json['longi'];
    lat = json['lat'];
    isDeleted = json['isDeleted'];
    kname = json['kname'];
    kfname = json['kfname'];
    ksname = json['ksname'];
    tname = json['tname'];
    st = json['st'];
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
    data['edesc'] = this.edesc;
    data['eyear'] = this.eyear;
    data['emark'] = this.emark;
    data['cdt'] = this.cdt;
    data['password'] = this.password;
    data['img'] = this.img;
    data['longi'] = this.longi;
    data['lat'] = this.lat;
    data['isDeleted'] = this.isDeleted;
    data['kname'] = this.kname;
    data['kfname'] = this.kfname;
    data['ksname'] = this.ksname;
    data['tname'] = this.tname;
    data['st'] = this.st;
    return data;
  }
}