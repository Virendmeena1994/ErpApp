class MaterialRequestAddItemModel {
  List<Responses>? responses;

  MaterialRequestAddItemModel({this.responses});

  MaterialRequestAddItemModel.fromJson(Map<String, dynamic> json) {
    if (json['responses'] != null) {
      responses = <Responses>[];
      json['responses'].forEach((v) {
        responses!.add(new Responses.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.responses != null) {
      data['responses'] = this.responses!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Responses {
  String? itemCode;
  String? itemName;
  String? requiredBy;
  String? description;
  String? quantity;
  String? warehouse;
  String? uom;
  String? stockUom;
  String? conversionFactor;

  Responses(
      {this.itemCode,
        this.itemName,
        this.requiredBy,
        this.description,
        this.quantity,
        this.warehouse,
        this.uom,
        this.stockUom,
        this.conversionFactor});

  Responses.fromJson(Map<String, dynamic> json) {
    itemCode = json['item_code'];
    itemName = json['item_name'];
    requiredBy = json['required_by'];
    description = json['description'];
    quantity = json['quantity'];
    warehouse = json['warehouse'];
    uom = json['uom'];
    stockUom = json['stock_uom'];
    conversionFactor = json['conversion_factor'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['item_code'] = this.itemCode;
    data['item_name'] = this.itemName;
    data['required_by'] = this.requiredBy;
    data['description'] = this.description;
    data['quantity'] = this.quantity;
    data['warehouse'] = this.warehouse;
    data['uom'] = this.uom;
    data['stock_uom'] = this.stockUom;
    data['conversion_factor'] = this.conversionFactor;
    return data;
  }
}