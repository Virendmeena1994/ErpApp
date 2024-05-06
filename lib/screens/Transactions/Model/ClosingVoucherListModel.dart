class ClosingVoucherListModel {
  Data? data;

  ClosingVoucherListModel({this.data});

  ClosingVoucherListModel.fromJson(Map<String, dynamic> json) {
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
  String? transactionDate;
  String? postingDate;
  String? fiscalYear;
  String? company;
  String? closingAccountHead;
  String? remarks;

  Responses(
      {this.name,
        this.owner,
        this.docstatus,
        this.transactionDate,
        this.postingDate,
        this.fiscalYear,
        this.company,
        this.closingAccountHead,
        this.remarks});

  Responses.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    owner = json['owner'];
    docstatus = json['docstatus'];
    transactionDate = json['transaction_date'];
    postingDate = json['posting_date'];
    fiscalYear = json['fiscal_year'];
    company = json['company'];
    closingAccountHead = json['closing_account_head'];
    remarks = json['remarks'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['owner'] = this.owner;
    data['docstatus'] = this.docstatus;
    data['transaction_date'] = this.transactionDate;
    data['posting_date'] = this.postingDate;
    data['fiscal_year'] = this.fiscalYear;
    data['company'] = this.company;
    data['closing_account_head'] = this.closingAccountHead;
    data['remarks'] = this.remarks;
    return data;
  }
}