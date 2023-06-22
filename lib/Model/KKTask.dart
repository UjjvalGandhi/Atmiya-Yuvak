class KKTask {
  bool? error;
  List<Data>? data;

  KKTask({this.error, this.data});

  KKTask.fromJson(Map<String, dynamic> json) {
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
  int? taskid;
  int? yid;
  String? taskname;
  String? lastdate;
  int? isCompleted;
  String? cdt;
  List<KkRemarks>? kkRemarks;
  SubYuvak? subYuvak;

  Data(
      {this.taskid,
        this.yid,
        this.taskname,
        this.lastdate,
        this.isCompleted,
        this.cdt,
        this.kkRemarks,
        this.subYuvak});

  Data.fromJson(Map<String, dynamic> json) {
    taskid = int.parse(json['taskid']);
    yid = int.parse(json['yid']);
    taskname = json['taskname'];
    lastdate = json['lastdate'];
    isCompleted = int.parse(json['isCompleted']);
    cdt = json['cdt'];
    if (json['kkRemarks'] != null) {
      kkRemarks = <KkRemarks>[];
      json['kkRemarks'].forEach((v) {
        kkRemarks!.add(new KkRemarks.fromJson(v));
      });
    }
    subYuvak = json['subYuvak'] != null
        ? new SubYuvak.fromJson(json['subYuvak'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['taskid'] = this.taskid;
    data['yid'] = this.yid;
    data['taskname'] = this.taskname;
    data['lastdate'] = this.lastdate;
    data['isCompleted'] = this.isCompleted;
    data['cdt'] = this.cdt;
    if (this.kkRemarks != null) {
      data['kkRemarks'] = this.kkRemarks!.map((v) => v.toJson()).toList();
    }
    if (this.subYuvak != null) {
      data['subYuvak'] = this.subYuvak!.toJson();
    }
    return data;
  }
}

class KkRemarks {
  int? rid;
  int? yid;
  String? remark;
  String? rel;
  int? sid;
  int? taskid;
  String? cdt;

  KkRemarks(
      {this.rid,
        this.yid,
        this.remark,
        this.rel,
        this.sid,
        this.taskid,
        this.cdt});

  KkRemarks.fromJson(Map<String, dynamic> json) {
    rid = int.parse(json['rid']);
    yid = int.parse(json['yid']);
    remark = json['remark'];
    rel = json['rel'];
    sid = int.parse(json['sid']);
    taskid = int.parse(json['taskid']);
    cdt = json['cdt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['rid'] = this.rid;
    data['yid'] = this.yid;
    data['remark'] = this.remark;
    data['rel'] = this.rel;
    data['sid'] = this.sid;
    data['taskid'] = this.taskid;
    data['cdt'] = this.cdt;
    return data;
  }
}

class SubYuvak {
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
  int? gid;
  String? tname;

  SubYuvak(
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
        this.isDeleted,
        this.gid,
        this.tname});

  SubYuvak.fromJson(Map<String, dynamic> json) {
    yid = int.parse(json['yid']);
    name = json['name'];
    fname = json['fname'];
    surname = json['surname'];
    dob = json['dob'];
    mobile = json['mobile'];
    aid = int.parse(json['aid']);
    fid = int.parse(json['fid']);
    mid =int.parse( json['mid']);
    tid = int.parse(json['tid']);
    kkLevel = int.parse(json['kk_level']);
    kkId = int.parse(json['kk_id']);
    isLogin = int.parse(json['isLogin']);
    eid = int.parse(json['eid']);
    cdt = json['cdt'];
    password = json['password'];
    img = json['img'];
    longi = json['longi'];
    lat = json['lat'];
    isDeleted = int.parse(json['isDeleted']);
    gid = int.parse(json['gid']);
    tname = json['tname'];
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
    data['gid'] = this.gid;
    data['tname'] = this.tname;
    return data;
  }
}