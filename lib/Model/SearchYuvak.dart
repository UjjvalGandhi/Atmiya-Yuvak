class SearchYuvak {
  bool? error;
  List<Data>? data;

  SearchYuvak({this.error, this.data});

  SearchYuvak.fromJson(Map<String, dynamic> json) {
    error = json['error'];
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
  String? gid;
  String? tname;
  String? address;
  String? city;
  String? state;
  String? pincode;
  String? country;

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
        this.gid,
        this.tname,
        this.address,
        this.city,
        this.state,
        this.pincode,
        this.country});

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
    gid = json['gid'];
    tname = json['tname'];
    address = json['address'];
    city = json['city'];
    state = json['state'];
    pincode = json['pincode'];
    country = json['country'];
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
    data['gid'] = this.gid;
    data['tname'] = this.tname;
    data['address'] = this.address;
    data['city'] = this.city;
    data['state'] = this.state;
    data['pincode'] = this.pincode;
    data['country'] = this.country;
    return data;
  }
}