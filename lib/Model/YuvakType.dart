class YuvakType {
  bool? error;
  List<String>? data;

  YuvakType({this.error, this.data});

  YuvakType.fromJson(Map<String, dynamic> json) {
    error = json['error'];
    data = json['data'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['error'] = this.error;
    data['data'] = this.data;
    return data;
  }
}