class LinkNameModel {
  Data? data;

  LinkNameModel({this.data});

  LinkNameModel.fromJson(Map<String, dynamic> json) {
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
  String? bankName;
  String? customerName;
  String? shortName;
  String? supplierName;
  String? warehouseName;

  Responses(
      {this.name,
        this.bankName,
        this.customerName,
        this.shortName,
        this.supplierName,
        this.warehouseName});

  Responses.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    bankName = json['bank_name'];
    customerName = json['customer_name'];
    shortName = json['short_name'];
    supplierName = json['supplier_name'];
    warehouseName = json['warehouse_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['bank_name'] = this.bankName;
    data['customer_name'] = this.customerName;
    data['short_name'] = this.shortName;
    data['supplier_name'] = this.supplierName;
    data['warehouse_name'] = this.warehouseName;
    return data;
  }
}