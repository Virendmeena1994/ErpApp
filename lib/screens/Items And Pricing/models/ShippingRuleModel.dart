class ShippingRuleModel {
  Data? data;

  ShippingRuleModel({this.data});

  ShippingRuleModel.fromJson(Map<String, dynamic> json) {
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
  String? shippingRuleType;
  String? company;
  String? account;
  String? costCenter;
  String? label;
  String? calculateBasedOn;
  double? shippingAmount;
  String? name;

  Responses(
      {this.shippingRuleType,
        this.company,
        this.account,
        this.costCenter,
        this.label,
        this.calculateBasedOn,
        this.shippingAmount,
        this.name
      });

  Responses.fromJson(Map<String, dynamic> json) {
    shippingRuleType = json['shipping_rule_type'];
    company = json['company'];
    account = json['account'];
    costCenter = json['cost_center'];
    label = json['label'];
    calculateBasedOn = json['calculate_based_on'];
    shippingAmount = json['shipping_amount'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['shipping_rule_type'] = this.shippingRuleType;
    data['company'] = this.company;
    data['account'] = this.account;
    data['cost_center'] = this.costCenter;
    data['label'] = this.label;
    data['calculate_based_on'] = this.calculateBasedOn;
    data['shipping_amount'] = this.shippingAmount;
    data['name'] = this.name;
    return data;
  }
}