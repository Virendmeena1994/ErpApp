class PriceListModel {
  Data? data;

  PriceListModel({this.data});

  PriceListModel.fromJson(Map<String, dynamic> json) {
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
  String? priceListName;
  String? currency;
  int? buying;
  int? selling;
  int? priceNotUomDependent;

  Responses(
      {this.priceListName,
        this.currency,
        this.buying,
        this.selling,
        this.priceNotUomDependent});

  Responses.fromJson(Map<String, dynamic> json) {
    priceListName = json['price_list_name'];
    currency = json['currency'];
    buying = json['buying'];
    selling = json['selling'];
    priceNotUomDependent = json['price_not_uom_dependent'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['price_list_name'] = this.priceListName;
    data['currency'] = this.currency;
    data['buying'] = this.buying;
    data['selling'] = this.selling;
    data['price_not_uom_dependent'] = this.priceNotUomDependent;
    return data;
  }
}