class PurchaseReceiptItemsModel {
  Data? data;

  PurchaseReceiptItemsModel({this.data});

  PurchaseReceiptItemsModel.fromJson(Map<String, dynamic> json) {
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
  String? title;
  String? namingSeries;
  String? supplier;
  String? supplierName;
  String? supplierDeliveryNote;
  String? company;
  String? postingDate;
  String? postingTime;
  String? doctype;
  List<Items>? items;

  List<Taxes>? taxes;

  Responses(
      {this.name,
        this.owner,
        this.creation,
        this.modified,
        this.modifiedBy,
        this.docstatus,
        this.title,
        this.namingSeries,
        this.supplier,
        this.supplierName,
        this.supplierDeliveryNote,
        this.company,
        this.postingDate,
        this.postingTime,
        this.doctype,
        this.items,

        this.taxes});

  Responses.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    owner = json['owner'];
    creation = json['creation'];
    modified = json['modified'];
    modifiedBy = json['modified_by'];
    docstatus = json['docstatus'];
    title = json['title'];
    namingSeries = json['naming_series'];
    supplier = json['supplier'];
    supplierName = json['supplier_name'];
    supplierDeliveryNote = json['supplier_delivery_note'];
    company = json['company'];
    postingDate = json['posting_date'];
    postingTime = json['posting_time'];
    doctype = json['doctype'];
    if (json['items'] != null) {
      items = <Items>[];
      json['items'].forEach((v) {
        items!.add(new Items.fromJson(v));
      });
    }

    if (json['taxes'] != null) {
      taxes = <Taxes>[];
      json['taxes'].forEach((v) {
        taxes!.add(new Taxes.fromJson(v));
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
    data['title'] = this.title;
    data['naming_series'] = this.namingSeries;
    data['supplier'] = this.supplier;
    data['supplier_name'] = this.supplierName;
    data['supplier_delivery_note'] = this.supplierDeliveryNote;
    data['company'] = this.company;
    data['posting_date'] = this.postingDate;
    data['posting_time'] = this.postingTime;
    data['doctype'] = this.doctype;
    if (this.items != null) {
      data['items'] = this.items!.map((v) => v.toJson()).toList();
    }

    if (this.taxes != null) {
      data['taxes'] = this.taxes!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Items {
  String? name;
  String? owner;
  String? creation;
  String? modified;
  String? modifiedBy;
  String? parent;
  String? parentfield;
  String? parenttype;
  int? docstatus;
  String? itemCode;
  String? itemName;
  String? description;
  double? qty;
  double? rejectedQty;
  String? uom;
  String? stockUom;
  double? conversionFactor;
  double? rate;
  double? amount;
  double? netRate;
  double? netAmount;
  String? costCenter;
  int? pageBreak;
  String? doctype;

  Items(
      {this.name,
        this.owner,
        this.creation,
        this.modified,
        this.modifiedBy,
        this.parent,
        this.parentfield,
        this.parenttype,
        this.docstatus,
        this.itemCode,
        this.itemName,
        this.description,
        this.qty,
        this.rejectedQty,
        this.uom,
        this.stockUom,
        this.conversionFactor,
        this.rate,
        this.amount,
        this.netRate,
        this.netAmount,
        this.costCenter,
        this.pageBreak,
        this.doctype});

  Items.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    owner = json['owner'];
    creation = json['creation'];
    modified = json['modified'];
    modifiedBy = json['modified_by'];
    parent = json['parent'];
    parentfield = json['parentfield'];
    parenttype = json['parenttype'];
    docstatus = json['docstatus'];
    itemCode = json['item_code'];
    itemName = json['item_name'];
    description = json['description'];
    qty = json['qty'];
    rejectedQty = json['rejected_qty'];
    uom = json['uom'];
    stockUom = json['stock_uom'];
    conversionFactor = json['conversion_factor'];
    rate = json['rate'];
    amount = json['amount'];
    netRate = json['net_rate'];
    netAmount = json['net_amount'];
    costCenter = json['cost_center'];
    pageBreak = json['page_break'];
    doctype = json['doctype'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['owner'] = this.owner;
    data['creation'] = this.creation;
    data['modified'] = this.modified;
    data['modified_by'] = this.modifiedBy;
    data['parent'] = this.parent;
    data['parentfield'] = this.parentfield;
    data['parenttype'] = this.parenttype;
    data['docstatus'] = this.docstatus;
    data['item_code'] = this.itemCode;
    data['item_name'] = this.itemName;
    data['description'] = this.description;
    data['qty'] = this.qty;
    data['rejected_qty'] = this.rejectedQty;
    data['uom'] = this.uom;
    data['stock_uom'] = this.stockUom;
    data['conversion_factor'] = this.conversionFactor;
    data['rate'] = this.rate;
    data['amount'] = this.amount;
    data['net_rate'] = this.netRate;
    data['net_amount'] = this.netAmount;
    data['cost_center'] = this.costCenter;
    data['page_break'] = this.pageBreak;
    data['doctype'] = this.doctype;
    return data;
  }
}

class Taxes {
  String? name;
  String? owner;
  String? creation;
  String? modified;
  String? modifiedBy;
  String? parent;
  String? parentfield;
  String? parenttype;
  int? docstatus;
  String? category;
  String? addDeductTax;
  String? chargeType;
  String? accountHead;
  String? description;
  double? rate;
  String? costCenter;
  String? accountCurrency;
  double? taxAmount;
  double? total;
  double? baseTaxAmount;
  double? baseTotal;
  double? baseTaxAmountAfterDiscountAmount;
  String? doctype;

  Taxes(
      {this.name,
        this.owner,
        this.creation,
        this.modified,
        this.modifiedBy,
        this.parent,
        this.parentfield,
        this.parenttype,
        this.docstatus,
        this.category,
        this.addDeductTax,
        this.chargeType,
        this.accountHead,
        this.description,
        this.rate,
        this.costCenter,
        this.accountCurrency,
        this.taxAmount,
        this.total,
        this.baseTaxAmount,
        this.baseTotal,
        this.baseTaxAmountAfterDiscountAmount,
        this.doctype});

  Taxes.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    owner = json['owner'];
    creation = json['creation'];
    modified = json['modified'];
    modifiedBy = json['modified_by'];
    parent = json['parent'];
    parentfield = json['parentfield'];
    parenttype = json['parenttype'];
    docstatus = json['docstatus'];
    category = json['category'];
    addDeductTax = json['add_deduct_tax'];
    chargeType = json['charge_type'];
    accountHead = json['account_head'];
    description = json['description'];
    rate = json['rate'];
    costCenter = json['cost_center'];
    accountCurrency = json['account_currency'];
    taxAmount = json['tax_amount'];
    total = json['total'];
    baseTaxAmount = json['base_tax_amount'];
    baseTotal = json['base_total'];
    baseTaxAmountAfterDiscountAmount =
    json['base_tax_amount_after_discount_amount'];
    doctype = json['doctype'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['owner'] = this.owner;
    data['creation'] = this.creation;
    data['modified'] = this.modified;
    data['modified_by'] = this.modifiedBy;
    data['parent'] = this.parent;
    data['parentfield'] = this.parentfield;
    data['parenttype'] = this.parenttype;
    data['docstatus'] = this.docstatus;
    data['category'] = this.category;
    data['add_deduct_tax'] = this.addDeductTax;
    data['charge_type'] = this.chargeType;
    data['account_head'] = this.accountHead;
    data['description'] = this.description;
    data['rate'] = this.rate;
    data['cost_center'] = this.costCenter;
    data['account_currency'] = this.accountCurrency;
    data['tax_amount'] = this.taxAmount;
    data['total'] = this.total;
    data['base_tax_amount'] = this.baseTaxAmount;
    data['base_total'] = this.baseTotal;
    data['base_tax_amount_after_discount_amount'] =
        this.baseTaxAmountAfterDiscountAmount;
    data['doctype'] = this.doctype;
    return data;
  }
}