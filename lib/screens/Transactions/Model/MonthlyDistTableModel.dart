class MonthlyDistTableModel {
  Data? data;

  MonthlyDistTableModel({this.data});

  MonthlyDistTableModel.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? httpStatusCode;
  String? status;
  int? totalRecords;
  Responses? response;

  Data({this.httpStatusCode, this.status, this.totalRecords, this.response});

  Data.fromJson(Map<String, dynamic> json) {
    httpStatusCode = json['http_status_code'];
    status = json['status'];
    totalRecords = json['total_records'];
    response = json['response'] != null
        ? new Responses.fromJson(json['response'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['http_status_code'] = this.httpStatusCode;
    data['status'] = this.status;
    data['total_records'] = this.totalRecords;
    if (this.response != null) {
      data['response'] = this.response!.toJson();
    }
    return data;
  }
}

class Responses {
  String? name;
  List<Percentages>? percentages;

  Responses({this.name, this.percentages});

  Responses.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    if (json['percentages'] != null) {
      percentages = <Percentages>[];
      json['percentages'].forEach((v) {
        percentages!.add(new Percentages.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    if (this.percentages != null) {
      data['percentages'] = this.percentages!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Percentages {
  int? idx;
  String? month;
  double? percentageAllocation;

  Percentages({this.idx, this.month, this.percentageAllocation});

  Percentages.fromJson(Map<String, dynamic> json) {
    idx = json['idx'];
    month = json['month'];
    percentageAllocation = json['percentage_allocation'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['idx'] = this.idx;
    data['month'] = this.month;
    data['percentage_allocation'] = this.percentageAllocation;
    return data;
  }
}