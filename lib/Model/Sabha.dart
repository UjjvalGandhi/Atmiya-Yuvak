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
    sid = int.parse(json['sid'].toString());
    kkId = int.parse(json['kk_id'].toString());
    title = json['title'];
    date = json['date'];
    time = json['time'];
    isSabha = int.parse(json['isSabha'].toString());
    isDeleted = int.parse(json['isDeleted'].toString());
    cdt = json['cdt'];
    present = int.parse(json['present'].toString());
    absent = int.parse(json['absent'].toString());
    undefine = int.parse(json['undefine'].toString());
    totalYuvak = int.parse(json['totalYuvak'].toString());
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