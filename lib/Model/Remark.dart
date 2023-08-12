class Remark {
  bool? error;
  List<Ddata>? ddata;

  Remark({this.error, this.ddata});

  Remark.fromJson(Map<String, dynamic> json) {
    error = json['error'];
    if (json['ddata'] != null) {
      ddata = <Ddata>[];
      json['ddata'].forEach((v) {
        ddata!.add(new Ddata.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['error'] = this.error;
    if (this.ddata != null) {
      data['ddata'] = this.ddata!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Ddata {
  int? rid;
  int? yid;
  String? remark;
  String? rel;
  String? cdt;

  Ddata({this.rid, this.yid, this.remark, this.rel, this.cdt});

  Ddata.fromJson(Map<String, dynamic> json) {
    rid = int.parse(json['rid'].toString());
    yid = int.parse(json['yid'].toString());
    remark = json['remark'];
    rel = json['rel'];
    cdt = json['cdt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['rid'] = this.rid;
    data['yid'] = this.yid;
    data['remark'] = this.remark;
    data['rel'] = this.rel;
    data['cdt'] = this.cdt;
    return data;
  }
}