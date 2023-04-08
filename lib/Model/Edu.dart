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
  int? gid;
  String? name;
  int? isshow;

  Data({this.eid, this.gid, this.name, this.isshow});

  Data.fromJson(Map<String, dynamic> json) {
    eid = json['eid'];
    gid = json['gid'];
    name = json['name'];
    isshow = json['isshow'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['eid'] = this.eid;
    data['gid'] = this.gid;
    data['name'] = this.name;
    data['isshow'] = this.isshow;
    return data;
  }
}


