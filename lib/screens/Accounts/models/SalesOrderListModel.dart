class SalesOrderListModel {
  Data? data;

  SalesOrderListModel({this.data});

  SalesOrderListModel.fromJson(Map<String, dynamic> json) {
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
  String? customer;
  String? customerName;
  String? orderType;
  String? deliveryDate;
  String? currency;
  String? priceListCurrency;
  double? total;
  double? totalQty;

  Responses(
      {this.name,
      this.docstatus,
      this.company,
      this.namingSeries,
      this.customer,
      this.customerName,
      this.orderType,
      this.deliveryDate,
      this.currency,
      this.priceListCurrency,
      this.total,
      this.totalQty});

  Responses.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    docstatus = json['docstatus'];
    company = json['company'];
    namingSeries = json['naming_series'];
    customer = json['customer'];
    customerName = json['customer_name'];
    orderType = json['order_type'];
    deliveryDate = json['delivery_date'];
    currency = json['currency'];
    priceListCurrency = json['price_list_currency'];
    totalQty = json['total_qty']?.toDouble(); // Convert to double
    total = json['total']?.toDouble();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['docstatus'] = this.docstatus;
    data['company'] = this.company;
    data['naming_series'] = this.namingSeries;
    data['customer'] = this.customer;
    data['customer_name'] = this.customerName;
    data['order_type'] = this.orderType;
    data['delivery_date'] = this.deliveryDate;
    data['currency'] = this.currency;
    data['price_list_currency'] = this.priceListCurrency;
    data['total'] = this.total;
    data['total_qty'] = this.totalQty;
    return data;
  }
}
