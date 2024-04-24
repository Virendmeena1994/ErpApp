class JournalEntryTemplateDetail {
  Data? data;

  JournalEntryTemplateDetail({this.data});

  JournalEntryTemplateDetail.fromJson(Map<String, dynamic> json) {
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
  String? owner;
  String? templateTitle;
  String? voucherType;
  String? namingSeries;
  String? company;
  String? isOpening;
  List<Accounts>? accounts;

  Responses(
      {this.name,
        this.owner,
        this.templateTitle,
        this.voucherType,
        this.namingSeries,
        this.company,
        this.isOpening,
        this.accounts});

  Responses.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    owner = json['owner'];
    templateTitle = json['template_title'];
    voucherType = json['voucher_type'];
    namingSeries = json['naming_series'];
    company = json['company'];
    isOpening = json['is_opening'];
    if (json['accounts'] != null) {
      accounts = <Accounts>[];
      json['accounts'].forEach((v) {
        accounts!.add(new Accounts.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['owner'] = this.owner;
    data['template_title'] = this.templateTitle;
    data['voucher_type'] = this.voucherType;
    data['naming_series'] = this.namingSeries;
    data['company'] = this.company;
    data['is_opening'] = this.isOpening;
    if (this.accounts != null) {
      data['accounts'] = this.accounts!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Accounts {
  String? name;
  String? account;

  Accounts({this.name, this.account});

  Accounts.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    account = json['account'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['account'] = this.account;
    return data;
  }
}
