 class SalesInvoiceListModel {
  Data? data;

  SalesInvoiceListModel({this.data});

  SalesInvoiceListModel.fromJson(Map<String, dynamic> json) {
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
  String? namingSeries;
  String? company;
  String? currency;
  String? priceListCurrency;
  String? sellingPriceList;
  String? debitTo;
  String? postingDate;
  double? netTotal;
  double? grandTotal;
  String? title;

  Response(
      {this.name,
      this.docstatus,
      this.namingSeries,
      this.company,
      this.currency,
      this.priceListCurrency,
      this.sellingPriceList,
      this.debitTo,
      this.postingDate,
      this.netTotal,
      this.grandTotal,
      this.title});

  Response.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    docstatus = json['docstatus'];
    namingSeries = json['naming_series'];
    company = json['company'];
    currency = json['currency'];
    priceListCurrency = json['price_list_currency'];
    sellingPriceList = json['selling_price_list'];
    debitTo = json['debit_to'];
    postingDate = json['posting_date'];
    netTotal = json['net_total'];
    grandTotal = json['grand_total'];
    title = json['title'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['docstatus'] = this.docstatus;
    data['naming_series'] = this.namingSeries;
    data['company'] = this.company;
    data['currency'] = this.currency;
    data['price_list_currency'] = this.priceListCurrency;
    data['selling_price_list'] = this.sellingPriceList;
    data['debit_to'] = this.debitTo;
    data['posting_date'] = this.postingDate;
    data['net_total'] = this.netTotal;
    data['grand_total'] = this.grandTotal;
    data['title'] = this.title;
    return data;
  }
}
