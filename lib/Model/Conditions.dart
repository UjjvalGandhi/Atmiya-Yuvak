class Conditions {
  bool? error;
  Data? data;

  Conditions({this.error, this.data});

  Conditions.fromJson(Map<String, dynamic> json) {
    error = json['error'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['error'] = this.error;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? androidVersion;
  int? iosVersion;
  int? maxSabha;
  int? minSabha;
  int? changeTeam;
  int? no;
  String? androidUrl;
  String? iosUrl;

  Data(
      {this.androidVersion,
        this.iosVersion,
        this.maxSabha,
        this.minSabha,
        this.changeTeam,
        this.no,
        this.androidUrl,
        this.iosUrl});

  Data.fromJson(Map<String, dynamic> json) {
    androidVersion = json['android_version'];
    iosVersion = json['ios_version'];
    maxSabha = json['maxSabha'];
    minSabha = json['minSabha'];
    changeTeam = json['change_team'];
    no = json['no'];
    androidUrl = json['android_url'];
    iosUrl = json['ios_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['android_version'] = this.androidVersion;
    data['ios_version'] = this.iosVersion;
    data['maxSabha'] = this.maxSabha;
    data['minSabha'] = this.minSabha;
    data['change_team'] = this.changeTeam;
    data['no'] = this.no;
    data['android_url'] = this.androidUrl;
    data['ios_url'] = this.iosUrl;
    return data;
  }
}