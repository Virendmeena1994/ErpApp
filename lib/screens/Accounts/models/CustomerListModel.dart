class CustomerListModel {
  Data? data;

  CustomerListModel({this.data});

  CustomerListModel.fromJson(Map<String, dynamic> json) {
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
  List<Response>? response;

  Data({this.httpStatusCode, this.status, this.totalRecords, this.response});

  Data.fromJson(Map<String, dynamic> json) {
    httpStatusCode = json['http_status_code'];
    status = json['status'];
    totalRecords = json['total_records'];
    if (json['response'] != null) {
      response = <Response>[];
      json['response'].forEach((v) {
        response!.add(new Response.fromJson(v));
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

class Response {
  String? name;
  int? docstatus;
  String? namingSeries;
  String? company;
  String? customerType;
  String? customerGroup;
  String? customerName;
  String? territory;

  Response(
      {this.name,
      this.docstatus,
      this.namingSeries,
      this.company,
      this.customerType,
      this.customerGroup,
      this.customerName,
      this.territory});

  Response.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    docstatus = json['docstatus'];
    namingSeries = json['naming_series'];
    company = json['company'];
    customerType = json['customer_type'];
    customerGroup = json['customer_group'];
    customerName = json['customer_name'];
    territory = json['territory'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['docstatus'] = this.docstatus;
    data['naming_series'] = this.namingSeries;
    data['company'] = this.company;
    data['customer_type'] = this.customerType;
    data['customer_group'] = this.customerGroup;
    data['customer_name'] = this.customerName;
    data['territory'] = this.territory;
    return data;
  }
}
