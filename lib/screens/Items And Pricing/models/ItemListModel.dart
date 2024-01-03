class ItemListModel {
  Data? data;

  ItemListModel({this.data});

  ItemListModel.fromJson(Map<String, dynamic> json) {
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
  String? itemName;
  String? name;
  double? openingStock;
  String? namingSeries;
  String? itemGroup;
  int? isStockItem;
  String? stockUom;

  Responses(
      {this.itemName,
      this.name,
        this.openingStock,
        this.namingSeries,
        this.itemGroup,
        this.isStockItem,
        this.stockUom});

  Responses.fromJson(Map<String, dynamic> json) {
    itemName = json['item_name'];
    name = json['name'];
    openingStock = json['opening_stock'];
    namingSeries = json['naming_series'];
    itemGroup = json['item_group'];
    isStockItem = json['is_stock_item'];
    stockUom = json['stock_uom'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['item_name'] = this.itemName;
    data['name'] = this.name;
    data['opening_stock'] = this.openingStock;
    data['naming_series'] = this.namingSeries;
    data['item_group'] = this.itemGroup;
    data['is_stock_item'] = this.isStockItem;
    data['stock_uom'] = this.stockUom;
    return data;
  }
}
