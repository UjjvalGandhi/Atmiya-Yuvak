class LoginData {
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
  bool? error;
  String? token;
  String? isMentor;
  String? type;

  LoginData(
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
        this.isMentor,
        this.img,
        this.error,
        this.type,
        this.token});

  LoginData.fromJson(Map<String, dynamic> json) {
    yid = json['yid'];
    name = json['name'];
    fname = json['fname'];
    surname = json['surname'];
    dob = json['dob'];
    mobile = json['mobile'].toString();
    aid = json['aid'];
    fid = json['fid'];
    mid = json['mid'];
    tid = json['tid'];
    kkLevel = json['kk_level'];
    kkId = json['kk_id'];
    isLogin = json['isLogin'];
    eid = json['eid'];
    cdt = json['cdt'];
    password = json['password'];
    img = json['img'];
    error = json['error'];
    isMentor = json['isMentor'].toString();
    token = json['token'];
    type = json['type'];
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
    data['error'] = this.error;
    data['token'] = this.token;
    return data;
  }
}