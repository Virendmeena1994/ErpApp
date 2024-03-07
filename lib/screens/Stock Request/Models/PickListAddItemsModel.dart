class PickListAddItemsModel {
  Data? data;

  PickListAddItemsModel({this.data});

  PickListAddItemsModel.fromJson(Map<String, dynamic> json) {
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
  int? idx;
  int? docstatus;
  String? namingSeries;
  String? company;
  String? purpose;
  String? materialRequest;
  double? forQty;
  String? doctype;
  List<Locations>? locations;

  Responses(
      {this.name,
        this.owner,
        this.idx,
        this.docstatus,
        this.namingSeries,
        this.company,
        this.purpose,
        this.materialRequest,
        this.forQty,
        this.doctype,
        this.locations});

  Responses.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    owner = json['owner'];
    idx = json['idx'];
    docstatus = json['docstatus'];
    namingSeries = json['naming_series'];
    company = json['company'];
    purpose = json['purpose'];
    materialRequest = json['material_request'];
    forQty = json['for_qty'];
    doctype = json['doctype'];
    if (json['locations'] != null) {
      locations = <Locations>[];
      json['locations'].forEach((v) {
        locations!.add(new Locations.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['owner'] = this.owner;
    data['idx'] = this.idx;
    data['docstatus'] = this.docstatus;
    data['naming_series'] = this.namingSeries;
    data['company'] = this.company;
    data['purpose'] = this.purpose;
    data['material_request'] = this.materialRequest;
    data['for_qty'] = this.forQty;
    data['doctype'] = this.doctype;
    if (this.locations != null) {
      data['locations'] = this.locations!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Locations {
  String? name;
  int? docstatus;
  String? itemCode;
  String? itemName;
  String? description;
  String? warehouse;
  double? qty;
  double? stockQty;
  double? pickedQty;
  String? uom;
  double? conversionFactor;
  String? stockUom;

  Locations(
      {this.name,
        this.docstatus,
        this.itemCode,
        this.itemName,
        this.description,
        this.warehouse,
        this.qty,
        this.stockQty,
        this.pickedQty,
        this.uom,
        this.conversionFactor,
        this.stockUom});

  Locations.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    docstatus = json['docstatus'];
    itemCode = json['item_code'];
    itemName = json['item_name'];
    description = json['description'];
    warehouse = json['warehouse'];
    qty = json['qty'];
    stockQty = json['stock_qty'];
    pickedQty = json['picked_qty'];
    uom = json['uom'];
    conversionFactor = json['conversion_factor'];
    stockUom = json['stock_uom'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['docstatus'] = this.docstatus;
    data['item_code'] = this.itemCode;
    data['item_name'] = this.itemName;
    data['description'] = this.description;
    data['warehouse'] = this.warehouse;
    data['qty'] = this.qty;
    data['stock_qty'] = this.stockQty;
    data['picked_qty'] = this.pickedQty;
    data['uom'] = this.uom;
    data['conversion_factor'] = this.conversionFactor;
    data['stock_uom'] = this.stockUom;
    return data;
  }
}
