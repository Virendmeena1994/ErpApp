class BankAccountListModel {
  Data? data;

  BankAccountListModel({this.data});

  BankAccountListModel.fromJson(Map<String, dynamic> json) {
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
  int? idx;
  String? accountName;
  Null? account;
  String? bank;
  String? accountType;
  String? accountSubtype;
  int? isDefault;
  int? isCompanyAccount;
  String? company;
  Null? partyType;
  Null? party;

  Responses(
      {this.name,
        this.idx,
        this.accountName,
        this.account,
        this.bank,
        this.accountType,
        this.accountSubtype,
        this.isDefault,
        this.isCompanyAccount,
        this.company,
        this.partyType,
        this.party});

  Responses.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    idx = json['idx'];
    accountName = json['account_name'];
    account = json['account'];
    bank = json['bank'];
    accountType = json['account_type'];
    accountSubtype = json['account_subtype'];
    isDefault = json['is_default'];
    isCompanyAccount = json['is_company_account'];
    company = json['company'];
    partyType = json['party_type'];
    party = json['party'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['idx'] = this.idx;
    data['account_name'] = this.accountName;
    data['account'] = this.account;
    data['bank'] = this.bank;
    data['account_type'] = this.accountType;
    data['account_subtype'] = this.accountSubtype;
    data['is_default'] = this.isDefault;
    data['is_company_account'] = this.isCompanyAccount;
    data['company'] = this.company;
    data['party_type'] = this.partyType;
    data['party'] = this.party;
    return data;
  }
}