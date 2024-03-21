class PurchaseOrderListModel {
  Data? data;

  PurchaseOrderListModel({this.data});

  PurchaseOrderListModel.fromJson(Map<String, dynamic> json) {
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
  String? namingSeries;
  String? supplier;
  String? supplierName;
  String? company;
  String? transactionDate;
  String? scheduleDate;
  String? currency;
  double? conversionRate;
  String? buyingPriceList;
  String? priceListCurrency;
  double? totalQty;
  double? total;

  Responses(
      {this.name,
        this.docstatus,
        this.namingSeries,
        this.supplier,
        this.supplierName,
        this.company,
        this.transactionDate,
        this.scheduleDate,
        this.currency,
        this.conversionRate,
        this.buyingPriceList,
        this.priceListCurrency,
        this.totalQty,
        this.total});

  Responses.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    docstatus = json['docstatus'];
    namingSeries = json['naming_series'];
    supplier = json['supplier'];
    supplierName = json['supplier_name'];
    company = json['company'];
    transactionDate = json['transaction_date'];
    scheduleDate = json['schedule_date'];
    currency = json['currency'];
    conversionRate = json['conversion_rate'];
    buyingPriceList = json['buying_price_list'];
    priceListCurrency = json['price_list_currency'];
    totalQty = json['total_qty'];
    total = json['total'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['docstatus'] = this.docstatus;
    data['naming_series'] = this.namingSeries;
    data['supplier'] = this.supplier;
    data['supplier_name'] = this.supplierName;
    data['company'] = this.company;
    data['transaction_date'] = this.transactionDate;
    data['schedule_date'] = this.scheduleDate;
    data['currency'] = this.currency;
    data['conversion_rate'] = this.conversionRate;
    data['buying_price_list'] = this.buyingPriceList;
    data['price_list_currency'] = this.priceListCurrency;
    data['total_qty'] = this.totalQty;
    data['total'] = this.total;
    return data;
  }
}