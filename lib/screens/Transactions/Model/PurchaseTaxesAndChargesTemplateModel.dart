class PurchaseTaxesAndChargesTemplateModel {
  Data? data;

  PurchaseTaxesAndChargesTemplateModel({this.data});

  PurchaseTaxesAndChargesTemplateModel.fromJson(Map<String, dynamic> json) {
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
  int? isDefault;
  int? disabled;
  String? company;
  String? taxCategory;

  Responses(
      {this.name,
        this.title,
        this.isDefault,
        this.disabled,
        this.company,
        this.taxCategory});

  Responses.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    title = json['title'];
    isDefault = json['is_default'];
    disabled = json['disabled'];
    company = json['company'];
    taxCategory = json['tax_category'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['title'] = this.title;
    data['is_default'] = this.isDefault;
    data['disabled'] = this.disabled;
    data['company'] = this.company;
    data['tax_category'] = this.taxCategory;
    return data;
  }
}