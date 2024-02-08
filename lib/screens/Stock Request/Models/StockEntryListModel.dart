 class StockEntryListModel {
  Data? data;

  StockEntryListModel({this.data});

  StockEntryListModel.fromJson(Map<String, dynamic> json) {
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
  String? stockEntryType;
  String? company;
  String? namingSeries;
  String? postingDate;

  Response(
      {this.name,
      this.docstatus,
      this.stockEntryType,
      this.company,
      this.namingSeries,
      this.postingDate});

  Response.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    docstatus = json['docstatus'];
    stockEntryType = json['stock_entry_type'];
    company = json['company'];
    namingSeries = json['naming_series'];
    postingDate = json['posting_date'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['docstatus'] = this.docstatus;
    data['stock_entry_type'] = this.stockEntryType;
    data['company'] = this.company;
    data['naming_series'] = this.namingSeries;
    data['posting_date'] = this.postingDate;
    return data;
  }
}
