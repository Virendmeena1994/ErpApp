class MaterialRequestModel {
  Data? data;

  MaterialRequestModel({this.data});

  MaterialRequestModel.fromJson(Map<String, dynamic> json) {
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
  List<Responses>? response;

  Data({this.httpStatusCode, this.status, this.totalRecords, this.response});

  Data.fromJson(Map<String, dynamic> json) {
    httpStatusCode = json['http_status_code'];
    status = json['status'];
    totalRecords = json['total_records'];
    if (json['response'] != null) {
      response = <Responses>[];
      json['response'].forEach((v) {
        response!.add(new Responses.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['http_status_code'] = this.httpStatusCode;
    data['status'] = this.status;
    data['total_records'] = this.totalRecords;
    if (this.response != null) {
      data['response'] = this.response!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Responses {
  String? name;
  String? namingSeries;
  String? title;
  String? materialRequestType;
  String? transactionDate;
  String? scheduleDate;
  int? docstatus;

  Responses(
      {this.name,
        this.namingSeries,
        this.title,
        this.materialRequestType,
        this.transactionDate,
        this.scheduleDate,
        this.docstatus,
      });

  Responses.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    namingSeries = json['naming_series'];
    title = json['title'];
    materialRequestType = json['material_request_type'];
    transactionDate = json['transaction_date'];
    scheduleDate = json['schedule_date'];
    docstatus = json['docstatus'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['naming_series'] = this.namingSeries;
    data['title'] = this.title;
    data['material_request_type'] = this.materialRequestType;
    data['transaction_date'] = this.transactionDate;
    data['schedule_date'] = this.scheduleDate;
    data['docstatus'] = this.docstatus;
    return data;
  }
}