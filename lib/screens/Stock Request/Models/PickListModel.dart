 class PickListModel {
  Data? data;

  PickListModel({this.data});

  PickListModel.fromJson(Map<String, dynamic> json) {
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
  int? docstatus;
  String? company;
  String? namingSeries;
  String? purpose;
  String? parentWarehouse;
 // Null? workOrder;

  Responses(
      {this.name,
      this.docstatus,
      this.company,
      this.namingSeries,
      this.purpose,
      this.parentWarehouse,
      /*this.workOrder*/});

  Responses.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    docstatus = json['docstatus'];
    company = json['company'];
    namingSeries = json['naming_series'];
    purpose = json['purpose'];
    parentWarehouse = json['parent_warehouse'];
    //workOrder = json['work_order'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['docstatus'] = this.docstatus;
    data['company'] = this.company;
    data['naming_series'] = this.namingSeries;
    data['purpose'] = this.purpose;
    data['parent_warehouse'] = this.parentWarehouse;
   // data['work_order'] = this.workOrder;
    return data;
  }
}
