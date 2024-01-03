class PricingRuleModel {
  Data? data;

  PricingRuleModel({this.data});

  PricingRuleModel.fromJson(Map<String, dynamic> json) {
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
  String? namingSeries;
  String? title;
  String? applyOn;
  String? priceOrProductDiscount;
  double? freeItemRate;
  String? name;
  String? currency;
  int? selling;
  int? buying;

  Responses(
      {this.namingSeries,
        this.title,
        this.applyOn,
        this.priceOrProductDiscount,
        this.freeItemRate,
        this.name,
        this.currency,
        this.selling,
        this.buying,
      });

  Responses.fromJson(Map<String, dynamic> json) {
    namingSeries = json['naming_series'];
    title = json['title'];
    applyOn = json['apply_on'];
    priceOrProductDiscount = json['price_or_product_discount'];
    freeItemRate = json['free_item_rate'];
    name = json['name'];
    currency = json['currency'];
    selling = json['selling'];
    buying = json['buying'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['naming_series'] = this.namingSeries;
    data['title'] = this.title;
    data['apply_on'] = this.applyOn;
    data['price_or_product_discount'] = this.priceOrProductDiscount;
    data['free_item_rate'] = this.freeItemRate;
    data['name'] = this.name;
    data['currency'] = this.currency;
    data['selling'] = this.selling;
    data['buying'] = this.buying;
    return data;
  }
}