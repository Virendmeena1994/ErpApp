class ItemAlternateModel {
  Data? data;

  ItemAlternateModel({this.data});

  ItemAlternateModel.fromJson(Map<String, dynamic> json) {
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
  String? itemCode;
  String? itemName;
  int? two_way;
  String? alternativeItemCode;
  String? alternativeItemName;

  Responses(
      {this.name,
        this.itemCode,
        this.itemName,
        this.two_way,
        this.alternativeItemCode,
        this.alternativeItemName});

  Responses.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    itemCode = json['item_code'];
    itemName = json['item_name'];
    two_way = json['two_way'];
    alternativeItemCode = json['alternative_item_code'];
    alternativeItemName = json['alternative_item_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['item_code'] = this.itemCode;
    data['item_name'] = this.itemName;
    data['two_way'] = this.two_way;
    data['alternative_item_code'] = this.alternativeItemCode;
    data['alternative_item_name'] = this.alternativeItemName;
    return data;
  }
}