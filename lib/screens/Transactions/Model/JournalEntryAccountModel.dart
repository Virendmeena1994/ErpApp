class JournalEntryAccountModel {
  Data? data;

  JournalEntryAccountModel({this.data});

  JournalEntryAccountModel.fromJson(Map<String, dynamic> json) {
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
  int? docstatus;
  String? title;
  String? voucherType;
  String? reversalType;
  String? company;
  String? postingDate;
  List<Accounts>? accounts;

  Responses(
      {this.name,
        this.docstatus,
        this.title,
        this.voucherType,
        this.reversalType,
        this.company,
        this.postingDate,
        this.accounts});

  Responses.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    docstatus = json['docstatus'];
    title = json['title'];
    voucherType = json['voucher_type'];
    reversalType = json['reversal_type'];
    company = json['company'];
    postingDate = json['posting_date'];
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
    data['docstatus'] = this.docstatus;
    data['title'] = this.title;
    data['voucher_type'] = this.voucherType;
    data['reversal_type'] = this.reversalType;
    data['company'] = this.company;
    data['posting_date'] = this.postingDate;
    if (this.accounts != null) {
      data['accounts'] = this.accounts!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Accounts {
  String? name;
  String? account;
  String? accountType;
  double? balance;
  String? partyType;
  String? party;
  double? partyBalance;
  String? bank_account;
  String? costCenter;
  String? accountCurrency;
  double? debit;
  double? credit;
  String? isAdvance;
  String? againstAccount;
  String? doctype;

  Accounts(
      {this.name,
        this.account,
        this.accountType,
        this.balance,
        this.partyType,
        this.party,
        this.partyBalance,
        this.bank_account,
        this.costCenter,
        this.accountCurrency,
        this.debit,
        this.credit,
        this.isAdvance,
        this.againstAccount,
        this.doctype});

  Accounts.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    account = json['account'];
    accountType = json['account_type'];
    balance = json['balance'];
    partyType = json['party_type'];
    party = json['party'];
    partyBalance = json['party_balance'];
    bank_account = json['bank_account'];
    costCenter = json['cost_center'];
    accountCurrency = json['account_currency'];
    debit = json['debit'];
    credit = json['credit'];
    isAdvance = json['is_advance'];
    againstAccount = json['against_account'];
    doctype = json['doctype'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['account'] = this.account;
    data['account_type'] = this.accountType;
    data['balance'] = this.balance;
    data['party_type'] = this.partyType;
    data['party'] = this.party;
    data['party_balance'] = this.partyBalance;
    data['bank_account'] = this.bank_account;
    data['cost_center'] = this.costCenter;
    data['account_currency'] = this.accountCurrency;
    data['debit'] = this.debit;
    data['credit'] = this.credit;
    data['is_advance'] = this.isAdvance;
    data['against_account'] = this.againstAccount;
    data['doctype'] = this.doctype;
    return data;
  }
}