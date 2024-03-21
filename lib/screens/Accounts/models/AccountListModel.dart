class AccountListModel {
  Data? data;

  AccountListModel({this.data});

  AccountListModel.fromJson(Map<String, dynamic> json) {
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
  String? accountName;
  int? isGroup;
  String? company;
  String? rootType;
  String? reportType;
  String? accountCurrency;
  String? parentAccount;
  String? accountType;

  Responses(
      {this.name,
        this.accountName,
        this.isGroup,
        this.company,
        this.rootType,
        this.reportType,
        this.accountCurrency,
        this.parentAccount,
        this.accountType});

  Responses.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    accountName = json['account_name'];
    isGroup = json['is_group'];
    company = json['company'];
    rootType = json['root_type'];
    reportType = json['report_type'];
    accountCurrency = json['account_currency'];
    parentAccount = json['parent_account'];
    accountType = json['account_type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['account_name'] = this.accountName;
    data['is_group'] = this.isGroup;
    data['company'] = this.company;
    data['root_type'] = this.rootType;
    data['report_type'] = this.reportType;
    data['account_currency'] = this.accountCurrency;
    data['parent_account'] = this.parentAccount;
    data['account_type'] = this.accountType;
    return data;
  }
}