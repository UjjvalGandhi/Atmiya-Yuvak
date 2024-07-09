class MentorTeam {
  bool? error;
  List<Data>? data;

  MentorTeam({this.error, this.data});

  MentorTeam.fromJson(Map<String, dynamic> json) {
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
  int? mtid;
  int? mainKkId;
  int? subKkId;
  String? tname;
  int? tid;

  Data({this.mtid, this.mainKkId, this.subKkId, this.tname, this.tid});

  Data.fromJson(Map<String, dynamic> json) {
    mtid = json['mtid'];
    mainKkId = json['main_kk_id'];
    subKkId = json['sub_kk_id'];
    tname = json['tname'];
    tid = json['tid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['mtid'] = this.mtid;
    data['main_kk_id'] = this.mainKkId;
    data['sub_kk_id'] = this.subKkId;
    data['tname'] = this.tname;
    data['tid'] = this.tid;
    return data;
  }
}
