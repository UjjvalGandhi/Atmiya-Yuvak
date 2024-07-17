class Yuvak {
  bool? error;
  int? totalCount = 0;
  int? totalRegular = 0;
  int? totalIrregular = 0;
  int? totalAtt = 0;
  int? p = 0;
  int? ab = 0;
  int? un = 0;
  List<Data>? data;

  Yuvak({this.error, this.totalCount, this.totalRegular, this.totalIrregular, this.data});

  Yuvak.fromJson(Map<String, dynamic> json) {
    error = json['error'];
    totalCount = json['totalCount'] ?? 0;
    totalRegular = json['totalRegular'] ?? 0;
    totalIrregular = json['totalIrregular'] ?? 0;
    totalAtt = json['totalAtt'] ?? 0;
    p = json['P'];
    ab = json['Ab'];
    un = json['Un'];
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
    data['totalCount'] = this.totalCount;
    data['totalRegular'] = this.totalRegular;
    data['totalIrregular'] = this.totalIrregular;
    data['totalAtt'] = this.totalAtt;
    data['P'] = this.p;
    data['Ab'] = this.ab;
    data['Un'] = this.un;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
//8141655257
class Data {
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
  int? seid;
  String? edesc;
  String? eyear;
  String? emark;
  String? cdt;
  String? password;
  String? img;
  String? longi;
  String? lat;
  int? isDeleted;
  int? gid;
  String? tname;
  String? address;
  String? city;
  String? state;
  String? pincode;
  String? country;
  String? sabhaSta;
  String? sabhaMsg;
  int? totalSubYuvak;
  int? subRegular;
  int? subIrregular;
  int? status;
  String? remark;
  int? stotal;
  int? sP;
  int? sAb;
  int? sUn;
  int? total;
  int? p;
  int? ab;
  int? un;
  String? type;
  String? kkfname;
  String? kklname;

  Data(
      {this.yid,
      this.kklname,
      this.kkfname,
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
      this.seid,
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
      this.country,
      this.sabhaSta,
      this.sabhaMsg,
      this.totalSubYuvak,
      this.subRegular,
      this.subIrregular,
      this.status,
      this.remark,
      this.stotal,
      this.sP,
      this.sAb,
      this.sUn,
      this.total,
      this.p,
      this.ab,
      this.un,
      this.edesc,
      this.emark,
      this.type,

      this.eyear});

  Data.fromJson(Map<String, dynamic> json) {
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
    seid = int.parse(json['seid'].toString());
    cdt = json['cdt'];
    password = json['password'];
    img = json['img'];
    longi = json['longi'];
    lat = json['lat'];
    isDeleted = int.parse(json['isDeleted'].toString());
    gid = int.parse(json['gid'].toString());
    tname = json['tname'];
    address = json['address'];
    city = json['city'];
    state = json['state'];
    pincode = json['pincode'];
    country = json['country'];
    sabhaSta = json['sabhaSta'];
    sabhaMsg = json['sabhaMsg'];
    totalSubYuvak = json['totalSubYuvak'];
    subRegular = json['subRegular'];
    subIrregular = json['subIrregular'];
    status = int.parse(json['status'] ?? "0");
    remark = json['remark'];
    stotal = int.parse(json['stotal'] ?? "0");
    sP = int.parse(json['sP'] ?? "0");
    sAb = int.parse(json['sAb'] ?? "0");
    sUn = int.parse(json['sUn'] ?? "0");
    total = json['total'];
    p = json['P'];
    ab = json['Ab'];
    un = json['Un'];
    emark = json['emark'];
    eyear = json['eyear'];
    edesc = json['edesc'];
    kkfname = json['kkFname'];
    kklname = json["kkSurname"];
    type = json["type"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['yid'] = this.yid;
    data['name'] = this.name;
    data['kkFname'] = kkfname;
    data["kkSurname"] = kklname;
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
    data['seid'] = this.seid;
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
    data['sabhaSta'] = this.sabhaSta;
    data['sabhaMsg'] = this.sabhaMsg;
    data['totalSubYuvak'] = this.totalSubYuvak;
    data['subRegular'] = this.subRegular;
    data['subIrregular'] = this.subIrregular;
    data['status'] = this.status;
    data['remark'] = this.remark;
    data['stotal'] = this.stotal;
    data['sP'] = this.sP;
    data['sAb'] = this.sAb;
    data['sUn'] = this.sUn;
    data['total'] = this.total;
    data['P'] = this.p;
    data['Ab'] = this.ab;
    data['Un'] = this.un;
    data['emark'] = this.emark;
    data['eyear'] = this.eyear;
    data['edesc'] - this.edesc;
    data['type'] - this.type;
    return data;
  }
}
