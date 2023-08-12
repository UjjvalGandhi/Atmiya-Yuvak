class Teams {
  bool? error;
  List<Data>? data;

  Teams({this.error, this.data});

  Teams.fromJson(Map<String, dynamic> json) {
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
  int? tid;
  int? gid;
  String? tname;
  String? cdt;

  Data({this.tid, this.gid, this.tname, this.cdt});

  Data.fromJson(Map<String, dynamic> json) {
    tid = int.parse(json['tid'].toString());
    gid = int.parse(json['gid'].toString());
    tname = json['tname'];
    cdt = json['cdt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['tid'] = this.tid;
    data['gid'] = this.gid;
    data['tname'] = this.tname;
    data['cdt'] = this.cdt;
    return data;
  }
}