class JournalEntryTemplateModel {
  Data? data;

  JournalEntryTemplateModel({this.data});

  JournalEntryTemplateModel.fromJson(Map<String, dynamic> json) {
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
  String? owner;
  int? docstatus;
  String? templateTitle;
  String? voucherType;
  String? namingSeries;
  String? company;
  String? isOpening;

  Responses(
      {this.name,
        this.owner,
        this.docstatus,
        this.templateTitle,
        this.voucherType,
        this.namingSeries,
        this.company,
        this.isOpening});

  Responses.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    owner = json['owner'];
    docstatus = json['docstatus'];
    templateTitle = json['template_title'];
    voucherType = json['voucher_type'];
    namingSeries = json['naming_series'];
    company = json['company'];
    isOpening = json['is_opening'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['owner'] = this.owner;
    data['docstatus'] = this.docstatus;
    data['template_title'] = this.templateTitle;
    data['voucher_type'] = this.voucherType;
    data['naming_series'] = this.namingSeries;
    data['company'] = this.company;
    data['is_opening'] = this.isOpening;
    return data;
  }
}