class DeliveryNoteModal {
  Data? data;

  DeliveryNoteModal({this.data});

  DeliveryNoteModal.fromJson(Map<String, dynamic> json) {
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
  String? namingSeries;
  String? customer;
  String? customer_name;
  String? company;
  String? postingDate;
  String? currency;
  String? sellingPriceList;
  double? totalQty;
  double? total;
  int? docstatus;

  Responses(
      {this.name,
        this.namingSeries,
        this.customer,
        this.customer_name,
        this.company,
        this.postingDate,
        this.currency,
        this.sellingPriceList,
        this.totalQty,
        this.total,
        this.docstatus});

  Responses.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    namingSeries = json['naming_series'];
    customer = json['customer'];
    customer_name = json['customer_name'];
    company = json['company'];
    postingDate = json['posting_date'];
    currency = json['currency'];
    sellingPriceList = json['selling_price_list'];
    totalQty = json['total_qty'];
    total = json['total'];
    docstatus = json['docstatus'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['naming_series'] = this.namingSeries;
    data['customer'] = this.customer;
    data['customer_name'] = this.customer_name;
    data['company'] = this.company;
    data['posting_date'] = this.postingDate;
    data['currency'] = this.currency;
    data['selling_price_list'] = this.sellingPriceList;
    data['total_qty'] = this.totalQty;
    data['total'] = this.total;
    data['docstatus'] = this.docstatus;
    return data;
  }
}