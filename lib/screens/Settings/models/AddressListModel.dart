class AddressListModel {
  Data? data;

  AddressListModel({this.data});

  AddressListModel.fromJson(Map<String, dynamic> json) {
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
  String? addressTitle;
  String? addressType;
  String? addressLine1;
  String? city;
  String? country;
  String? company;

  Responses(
      {this.name,
        this.addressTitle,
        this.addressType,
        this.addressLine1,
        this.city,
        this.country,
        this.company});

  Responses.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    addressTitle = json['address_title'];
    addressType = json['address_type'];
    addressLine1 = json['address_line1'];
    city = json['city'];
    country = json['country'];
    company = json['company'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['address_title'] = this.addressTitle;
    data['address_type'] = this.addressType;
    data['address_line1'] = this.addressLine1;
    data['city'] = this.city;
    data['country'] = this.country;
    data['company'] = this.company;
    return data;
  }
}