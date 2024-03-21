class PurchaseInvoiceListModel {
  Data? data;

  PurchaseInvoiceListModel({this.data});

  PurchaseInvoiceListModel.fromJson(Map<String, dynamic> json) {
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
  String? namingSeries;
  String? supplier;
  String? supplierName;
  String? company;
  String? postingDate;
  String? currency;
  double? totalQty;
  double? grandTotal;
  String? status;
  String? creditTo;

  Responses(
      {this.name,
        this.title,
        this.namingSeries,
        this.supplier,
        this.supplierName,
        this.company,
        this.postingDate,
        this.currency,
        this.totalQty,
        this.grandTotal,
        this.status,
        this.creditTo});

  Responses.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    title = json['title'];
    namingSeries = json['naming_series'];
    supplier = json['supplier'];
    supplierName = json['supplier_name'];
    company = json['company'];
    postingDate = json['posting_date'];
    currency = json['currency'];
    totalQty = json['total_qty'];
    grandTotal = json['grand_total'];
    status = json['status'];
    creditTo = json['credit_to'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['title'] = this.title;
    data['naming_series'] = this.namingSeries;
    data['supplier'] = this.supplier;
    data['supplier_name'] = this.supplierName;
    data['company'] = this.company;
    data['posting_date'] = this.postingDate;
    data['currency'] = this.currency;
    data['total_qty'] = this.totalQty;
    data['grand_total'] = this.grandTotal;
    data['status'] = this.status;
    data['credit_to'] = this.creditTo;
    return data;
  }
}