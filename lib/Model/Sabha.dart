class Sabha {
  bool? error;
  List<Data>? data;

  Sabha({this.error, this.data});

  Sabha.fromJson(Map<String, dynamic> json) {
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
  int? sid;
  int? kkId;
  String? title;
  String? date;
  String? time;
  int? isSabha;
  int? isDeleted;
  String? cdt;
  int? present;
  int? absent;
  int? undefine;
  int? totalYuvak;

  Data(
      {this.sid,
        this.kkId,
        this.title,
        this.date,
        this.time,
        this.isSabha,
        this.isDeleted,
        this.cdt,
        this.present,
        this.absent,
        this.totalYuvak,
        this.undefine});

  Data.fromJson(Map<String, dynamic> json) {
    sid = json['sid'];
    kkId = json['kk_id'];
    title = json['title'];
    date = json['date'];
    time = json['time'];
    isSabha = json['isSabha'];
    isDeleted = json['isDeleted'];
    cdt = json['cdt'];
    present = json['present'];
    absent = json['absent'];
    undefine = json['undefine'];
    totalYuvak = json['totalYuvak'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['sid'] = this.sid;
    data['kk_id'] = this.kkId;
    data['title'] = this.title;
    data['date'] = this.date;
    data['time'] = this.time;
    data['isSabha'] = this.isSabha;
    data['isDeleted'] = this.isDeleted;
    data['cdt'] = this.cdt;
    data['present'] = this.present;
    data['absent'] = this.absent;
    data['undefine'] = this.undefine;
    data['totalYuvak'] = this.totalYuvak;
    return data;
  }
}