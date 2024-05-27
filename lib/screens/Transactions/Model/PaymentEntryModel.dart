class PaymentEntryModel {
  Data? data;

  PaymentEntryModel({this.data});

  PaymentEntryModel.fromJson(Map<String, dynamic> json) {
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
  String? title;
  int? docstatus;
  String? namingSeries;
  String? paymentType;
  String? paymentOrderStatus;
  String? postingDate;
  String? company;
  String? modeOfPayment;
  String? partyType;
  String? party;
  String? partyName;
  String? bankAccount;
  String? partyBankAccount;
  double? partyBalance;
  String? paidFrom;
  String? paidFromAccountType;
  String? paidFromAccountCurrency;
  double? paidFromAccountBalance;
  String? paidTo;
  String? paidToAccountType;
  String? paidToAccountCurrency;
  double? paidToAccountBalance;
  double? paidAmount;

  Responses(
      {this.name,
        this.title,
        this.docstatus,
        this.namingSeries,
        this.paymentType,
        this.paymentOrderStatus,
        this.postingDate,
        this.company,
        this.modeOfPayment,
        this.partyType,
        this.party,
        this.partyName,
        this.bankAccount,
        this.partyBankAccount,
        this.partyBalance,
        this.paidFrom,
        this.paidFromAccountType,
        this.paidFromAccountCurrency,
        this.paidFromAccountBalance,
        this.paidTo,
        this.paidToAccountType,
        this.paidToAccountCurrency,
        this.paidToAccountBalance,
        this.paidAmount});

  Responses.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    title = json['title'];
    docstatus = json['docstatus'];
    namingSeries = json['naming_series'];
    paymentType = json['payment_type'];
    paymentOrderStatus = json['payment_order_status'];
    postingDate = json['posting_date'];
    company = json['company'];
    modeOfPayment = json['mode_of_payment'];
    partyType = json['party_type'];
    party = json['party'];
    partyName = json['party_name'];
    bankAccount = json['bank_account'];
    partyBankAccount = json['party_bank_account'];
    partyBalance = json['party_balance'];
    paidFrom = json['paid_from'];
    paidFromAccountType = json['paid_from_account_type'];
    paidFromAccountCurrency = json['paid_from_account_currency'];
    paidFromAccountBalance = json['paid_from_account_balance'];
    paidTo = json['paid_to'];
    paidToAccountType = json['paid_to_account_type'];
    paidToAccountCurrency = json['paid_to_account_currency'];
    paidToAccountBalance = json['paid_to_account_balance'];
    paidAmount = json['paid_amount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['title'] = this.title;
    data['docstatus'] = this.docstatus;
    data['naming_series'] = this.namingSeries;
    data['payment_type'] = this.paymentType;
    data['payment_order_status'] = this.paymentOrderStatus;
    data['posting_date'] = this.postingDate;
    data['company'] = this.company;
    data['mode_of_payment'] = this.modeOfPayment;
    data['party_type'] = this.partyType;
    data['party'] = this.party;
    data['party_name'] = this.partyName;
    data['bank_account'] = this.bankAccount;
    data['party_bank_account'] = this.partyBankAccount;
    data['party_balance'] = this.partyBalance;
    data['paid_from'] = this.paidFrom;
    data['paid_from_account_type'] = this.paidFromAccountType;
    data['paid_from_account_currency'] = this.paidFromAccountCurrency;
    data['paid_from_account_balance'] = this.paidFromAccountBalance;
    data['paid_to'] = this.paidTo;
    data['paid_to_account_type'] = this.paidToAccountType;
    data['paid_to_account_currency'] = this.paidToAccountCurrency;
    data['paid_to_account_balance'] = this.paidToAccountBalance;
    data['paid_amount'] = this.paidAmount;
    return data;
  }
}