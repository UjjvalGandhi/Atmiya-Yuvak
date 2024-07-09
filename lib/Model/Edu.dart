class Edu {
  bool? error;
  List<Data>? data;

  Edu({this.error, this.data});

  Edu.fromJson(Map<String, dynamic> json) {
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
  int? eid;
  String? name;
  int? pid;
  int? isshow;
  List<SubData>? subData;

  Data({this.eid, this.name, this.pid, this.isshow, this.subData});

  Data.fromJson(Map<String, dynamic> json) {
    eid = json['eid'];
    name = json['name'];
    pid = json['pid'];
    isshow = json['isshow'];
    if (json['subData'] != null) {
      subData = <SubData>[];
      json['subData'].forEach((v) {
        subData!.add(new SubData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['eid'] = this.eid;
    data['name'] = this.name;
    data['pid'] = this.pid;
    data['isshow'] = this.isshow;
    if (this.subData != null) {
      data['subData'] = this.subData!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class SubData {
  int? eid;
  String? name;
  int? pid;
  int? isshow;

  SubData({this.eid, this.name, this.pid, this.isshow});

  SubData.fromJson(Map<String, dynamic> json) {
    eid = json['eid'];
    name = json['name'];
    pid = json['pid'];
    isshow = json['isshow'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['eid'] = this.eid;
    data['name'] = this.name;
    data['pid'] = this.pid;
    data['isshow'] = this.isshow;
    return data;
  }
}