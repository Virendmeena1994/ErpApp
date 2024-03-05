class StockReconsileItemModel {
  Data? data;

  StockReconsileItemModel({this.data});

  StockReconsileItemModel.fromJson(Map<String, dynamic> json) {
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
  Responses? response;

  Data({this.httpStatusCode, this.status, this.totalRecords, this.response});

  Data.fromJson(Map<String, dynamic> json) {
    httpStatusCode = json['http_status_code'];
    status = json['status'];
    totalRecords = json['total_records'];
    response = json['response'] != null
        ? new Responses.fromJson(json['response'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['http_status_code'] = this.httpStatusCode;
    data['status'] = this.status;
    data['total_records'] = this.totalRecords;
    if (this.response != null) {
      data['response'] = this.response!.toJson();
    }
    return data;
  }
}

class Responses {
  String? name;
  String? owner;
  String? creation;
  String? modified;
  String? modifiedBy;
  int? docstatus;
  String? namingSeries;
  String? company;
  String? purpose;
  String? postingDate;
  String? postingTime;
  String? costCenter;
  String? doctype;
  List<Items>? items;

  Responses(
      {this.name,
        this.owner,
        this.creation,
        this.modified,
        this.modifiedBy,
        this.docstatus,
        this.namingSeries,
        this.company,
        this.purpose,
        this.postingDate,
        this.postingTime,
        this.costCenter,
        this.doctype,
        this.items});

  Responses.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    owner = json['owner'];
    creation = json['creation'];
    modified = json['modified'];
    modifiedBy = json['modified_by'];
    docstatus = json['docstatus'];
    namingSeries = json['naming_series'];
    company = json['company'];
    purpose = json['purpose'];
    postingDate = json['posting_date'];
    postingTime = json['posting_time'];
    costCenter = json['cost_center'];
    doctype = json['doctype'];
    if (json['items'] != null) {
      items = <Items>[];
      json['items'].forEach((v) {
        items!.add(new Items.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['owner'] = this.owner;
    data['creation'] = this.creation;
    data['modified'] = this.modified;
    data['modified_by'] = this.modifiedBy;
    data['docstatus'] = this.docstatus;
    data['naming_series'] = this.namingSeries;
    data['company'] = this.company;
    data['purpose'] = this.purpose;
    data['posting_date'] = this.postingDate;
    data['posting_time'] = this.postingTime;
    data['cost_center'] = this.costCenter;
    data['doctype'] = this.doctype;
    if (this.items != null) {
      data['items'] = this.items!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Items {
  String? name;
  String? owner;
  String? itemCode;
  String? itemName;
  String? warehouse;
  double? qty;
  double? valuationRate;
  double? amount;

  Items(
      {this.name,
        this.owner,
        this.itemCode,
        this.itemName,
        this.warehouse,
        this.qty,
        this.valuationRate,
        this.amount});

  Items.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    owner = json['owner'];
    itemCode = json['item_code'];
    itemName = json['item_name'];
    warehouse = json['warehouse'];
    qty = json['qty'];
    valuationRate = json['valuation_rate'];
    amount = json['amount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['owner'] = this.owner;
    data['item_code'] = this.itemCode;
    data['item_name'] = this.itemName;
    data['warehouse'] = this.warehouse;
    data['qty'] = this.qty;
    data['valuation_rate'] = this.valuationRate;
    data['amount'] = this.amount;
    return data;
  }
}