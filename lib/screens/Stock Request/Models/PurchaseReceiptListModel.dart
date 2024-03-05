class PurchaseReceiptListModel {
  Data? data;

  PurchaseReceiptListModel({this.data});

  PurchaseReceiptListModel.fromJson(Map<String, dynamic> json) {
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
  int? docstatus;
  String? company;
  String? namingSeries;
  String? supplier;
  String? currency;
  String? priceListCurrency;
  double? totalQty;
  double? total;
  String? postingTime;
  String? postingDate;
  String? title;

  Responses(
      {this.name,
      this.docstatus,
      this.company,
      this.namingSeries,
      this.supplier,
      this.currency,
      this.priceListCurrency,
      this.totalQty,
      this.total,
      this.postingTime,
      this.postingDate,
      this.title});

  Responses.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    docstatus = json['docstatus'];
    company = json['company'];
    namingSeries = json['naming_series'];
    supplier = json['supplier'];
    currency = json['currency'];
    priceListCurrency = json['price_list_currency'];
    totalQty = json['total_qty']?.toDouble();
    total = json['total']?.toDouble();
    postingTime = json['posting_time'];
    postingDate = json['posting_date'];
    title = json['title'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['docstatus'] = this.docstatus;
    data['company'] = this.company;
    data['naming_series'] = this.namingSeries;
    data['supplier'] = this.supplier;
    data['currency'] = this.currency;
    data['price_list_currency'] = this.priceListCurrency;
    data['total_qty'] = this.totalQty;
    data['total'] = this.total;
    data['posting_time'] = this.postingTime;
    data['posting_date'] = this.postingDate;
    data['title'] = this.title;
    return data;
  }
}
