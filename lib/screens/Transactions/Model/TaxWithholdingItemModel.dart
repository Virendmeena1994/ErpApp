class TaxWithholdingItemModel {
  Data? data;

  TaxWithholdingItemModel({this.data});

  TaxWithholdingItemModel.fromJson(Map<String, dynamic> json) {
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
  String? doctype;
  List<Rates>? rates;
  List<Accounts>? accounts;

  Responses({this.name, this.owner, this.doctype, this.rates, this.accounts});

  Responses.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    owner = json['owner'];
    doctype = json['doctype'];
    if (json['rates'] != null) {
      rates = <Rates>[];
      json['rates'].forEach((v) {
        rates!.add(new Rates.fromJson(v));
      });
    }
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
    data['doctype'] = this.doctype;
    if (this.rates != null) {
      data['rates'] = this.rates!.map((v) => v.toJson()).toList();
    }
    if (this.accounts != null) {
      data['accounts'] = this.accounts!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Rates {
  String? name;
  String? owner;
  String? fromDate;
  String? toDate;
  double? taxWithholdingRate;
  double? singleThreshold;
  double? cumulativeThreshold;
  String? doctype;

  Rates(
      {this.name,
        this.owner,
        this.fromDate,
        this.toDate,
        this.taxWithholdingRate,
        this.singleThreshold,
        this.cumulativeThreshold,
        this.doctype});

  Rates.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    owner = json['owner'];
    fromDate = json['from_date'];
    toDate = json['to_date'];
    taxWithholdingRate = json['tax_withholding_rate'];
    singleThreshold = json['single_threshold'];
    cumulativeThreshold = json['cumulative_threshold'];
    doctype = json['doctype'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['owner'] = this.owner;
    data['from_date'] = this.fromDate;
    data['to_date'] = this.toDate;
    data['tax_withholding_rate'] = this.taxWithholdingRate;
    data['single_threshold'] = this.singleThreshold;
    data['cumulative_threshold'] = this.cumulativeThreshold;
    data['doctype'] = this.doctype;
    return data;
  }
}

class Accounts {
  String? name;
  String? owner;
  String? company;
  String? account;
  String? doctype;

  Accounts({this.name, this.owner, this.company, this.account, this.doctype});

  Accounts.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    owner = json['owner'];
    company = json['company'];
    account = json['account'];
    doctype = json['doctype'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['owner'] = this.owner;
    data['company'] = this.company;
    data['account'] = this.account;
    data['doctype'] = this.doctype;
    return data;
  }
}