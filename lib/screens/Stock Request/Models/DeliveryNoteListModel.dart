class DeliveryNoteListModel {
  Data? data;

  DeliveryNoteListModel({this.data});

  DeliveryNoteListModel.fromJson(Map<String, dynamic> json) {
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
  String? company;
  String? namingSeries;
  String? customer;
  String? postingDate;
  String? currency;
  double? totalQty; // Change the type to double
  double? total; // Assuming 'total' can also be a decimal value
  String? priceListCurrency;
  String? title;

  Response(
      {this.name,
      this.docstatus,
      this.company,
      this.namingSeries,
      this.customer,
      this.postingDate,
      this.currency,
      this.totalQty,
      this.total,
      this.priceListCurrency,
      this.title});

  Response.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    docstatus = json['docstatus'];
    company = json['company'];
    namingSeries = json['naming_series'];
    customer = json['customer'];
    postingDate = json['posting_date'];
    currency = json['currency'];
    totalQty = json['total_qty']?.toDouble(); // Convert to double
    total = json['total']?.toDouble(); // Convert to double
    priceListCurrency = json['price_list_currency'];
    title = json['title'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['docstatus'] = this.docstatus;
    data['company'] = this.company;
    data['naming_series'] = this.namingSeries;
    data['customer'] = this.customer;
    data['posting_date'] = this.postingDate;
    data['currency'] = this.currency;
    data['total_qty'] = this.totalQty;
    data['total'] = this.total;
    data['price_list_currency'] = this.priceListCurrency;
    data['title'] = this.title;
    return data;
  }
}
