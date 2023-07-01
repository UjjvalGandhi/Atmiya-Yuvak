class DefaultMsg {
  bool? error;
  List<Data>? data;

  DefaultMsg({this.error, this.data});

  DefaultMsg.fromJson(Map<String, dynamic> json) {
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
  String? mid;
  String? message;
  String? kkId;
  String? type;
  String? cdt;

  Data({this.mid, this.message, this.kkId, this.type, this.cdt});

  Data.fromJson(Map<String, dynamic> json) {
    mid = json['mid'];
    message = json['message'];
    kkId = json['kk_id'];
    type = json['type'];
    cdt = json['cdt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['mid'] = this.mid;
    data['message'] = this.message;
    data['kk_id'] = this.kkId;
    data['type'] = this.type;
    data['cdt'] = this.cdt;
    return data;
  }
}
