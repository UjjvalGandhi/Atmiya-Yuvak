class Report {
  bool? error;
  String? downloadUrl;

  Report({this.error, this.downloadUrl});

  Report.fromJson(Map<String, dynamic> json) {
    error = json['error'];
    downloadUrl = json['downloadUrl'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['error'] = this.error;
    data['downloadUrl'] = this.downloadUrl;
    return data;
  }
}