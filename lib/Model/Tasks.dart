class Tasks {
  bool? error;
  List<Data>? data;

  Tasks({this.error, this.data});

  Tasks.fromJson(Map<String, dynamic> json) {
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
  int? taskid;
  int? yid;
  String? taskname;
  String? lastdate;
  int? isCompleted;
  String? cdt;
  List<TaskRemark>? taskRemark;

  Data(
      {this.taskid,
        this.yid,
        this.taskname,
        this.lastdate,
        this.isCompleted,
        this.cdt,
        this.taskRemark});

  Data.fromJson(Map<String, dynamic> json) {
    taskid = int.parse(json['taskid'].toString());
    yid = int.parse(json['yid'].toString());
    taskname = json['taskname'];
    lastdate = json['lastdate'];
    isCompleted = int.parse(json['isCompleted'].toString());
    cdt = json['cdt'];
    if (json['taskRemark'] != null) {
      taskRemark = <TaskRemark>[];
      json['taskRemark'].forEach((v) {
        taskRemark!.add(new TaskRemark.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['taskid'] = this.taskid;
    data['yid'] = this.yid;
    data['taskname'] = this.taskname;
    data['lastdate'] = this.lastdate;
    data['isCompleted'] = this.isCompleted;
    data['cdt'] = this.cdt;
    if (this.taskRemark != null) {
      data['taskRemark'] = this.taskRemark!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class TaskRemark {
  int? rid;
  int? yid;
  String? remark;
  String? rel;
  int? sid;
  int? taskid;
  String? cdt;

  TaskRemark(
      {this.rid,
        this.yid,
        this.remark,
        this.rel,
        this.sid,
        this.taskid,
        this.cdt});

  TaskRemark.fromJson(Map<String, dynamic> json) {
    rid = json['rid'];
    yid = json['yid'];
    remark = json['remark'];
    rel = json['rel'];
    sid = json['sid'];
    taskid = json['taskid'];
    cdt = json['cdt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['rid'] = this.rid;
    data['yid'] = this.yid;
    data['remark'] = this.remark;
    data['rel'] = this.rel;
    data['sid'] = this.sid;
    data['taskid'] = this.taskid;
    data['cdt'] = this.cdt;
    return data;
  }
}