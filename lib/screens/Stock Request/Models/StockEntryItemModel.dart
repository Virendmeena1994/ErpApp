class StockEntryItemModel {
  Data? data;

  StockEntryItemModel({this.data});

  StockEntryItemModel.fromJson(Map<String, dynamic> json) {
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
  int? idx;
  int? docstatus;
  String? namingSeries;
  String? stockEntryType;
  String? purpose;
  String? company;
  String? postingDate;
  String? postingTime;
  int? setPostingTime;
  int? inspectionRequired;
  int? applyPutawayRule;
  double? fgCompletedQty;
  int? useMultiLevelBom;
  String? doctype;
  List<Items>? items;
  List<AdditionalCosts>? additionalCosts;

  Responses(
      {this.name,
        this.owner,
        this.creation,
        this.modified,
        this.modifiedBy,
        this.idx,
        this.docstatus,
        this.namingSeries,
        this.stockEntryType,
        this.purpose,
        this.company,
        this.postingDate,
        this.postingTime,
        this.setPostingTime,
        this.inspectionRequired,
        this.applyPutawayRule,
        this.fgCompletedQty,
        this.useMultiLevelBom,
        this.doctype,
        this.items,
        this.additionalCosts});

  Responses.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    owner = json['owner'];
    creation = json['creation'];
    modified = json['modified'];
    modifiedBy = json['modified_by'];
    idx = json['idx'];
    docstatus = json['docstatus'];
    namingSeries = json['naming_series'];
    stockEntryType = json['stock_entry_type'];
    purpose = json['purpose'];
    company = json['company'];
    postingDate = json['posting_date'];
    postingTime = json['posting_time'];
    setPostingTime = json['set_posting_time'];
    inspectionRequired = json['inspection_required'];
    applyPutawayRule = json['apply_putaway_rule'];
    fgCompletedQty = json['fg_completed_qty'];
    useMultiLevelBom = json['use_multi_level_bom'];
    doctype = json['doctype'];
    if (json['items'] != null) {
      items = <Items>[];
      json['items'].forEach((v) {
        items!.add(new Items.fromJson(v));
      });
    }
    if (json['additional_costs'] != null) {
      additionalCosts = <AdditionalCosts>[];
      json['additional_costs'].forEach((v) {
        additionalCosts!.add(new AdditionalCosts.fromJson(v));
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
    data['idx'] = this.idx;
    data['docstatus'] = this.docstatus;
    data['naming_series'] = this.namingSeries;
    data['stock_entry_type'] = this.stockEntryType;
    data['purpose'] = this.purpose;
    data['company'] = this.company;
    data['posting_date'] = this.postingDate;
    data['posting_time'] = this.postingTime;
    data['set_posting_time'] = this.setPostingTime;
    data['inspection_required'] = this.inspectionRequired;
    data['apply_putaway_rule'] = this.applyPutawayRule;
    data['fg_completed_qty'] = this.fgCompletedQty;
    data['use_multi_level_bom'] = this.useMultiLevelBom;
    data['doctype'] = this.doctype;
    if (this.items != null) {
      data['items'] = this.items!.map((v) => v.toJson()).toList();
    }
    if (this.additionalCosts != null) {
      data['additional_costs'] =
          this.additionalCosts!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Items {
  String? name;
  String? parent;
  int? docstatus;
  String? sWarehouse;
  String? tWarehouse;
  String? itemCode;
  String? itemName;
  int? isFinishedItem;
  int? isScrapItem;
  int? isProcessLoss;
  String? description;
  String? itemGroup;
  String? image;
  double? qty;
  String? uom;
  String? stockUom;
  double? conversionFactor;
  double? basicRate;
  String? doctype;

  Items(
      {this.name,
        this.parent,
        this.docstatus,
        this.sWarehouse,
        this.tWarehouse,
        this.itemCode,
        this.itemName,
        this.isFinishedItem,
        this.isScrapItem,
        this.isProcessLoss,
        this.description,
        this.itemGroup,
        this.image,
        this.qty,
        this.uom,
        this.stockUom,
        this.conversionFactor,
        this.basicRate,
        this.doctype});

  Items.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    parent = json['parent'];
    docstatus = json['docstatus'];
    sWarehouse = json['s_warehouse'];
    tWarehouse = json['t_warehouse'];
    itemCode = json['item_code'];
    itemName = json['item_name'];
    isFinishedItem = json['is_finished_item'];
    isScrapItem = json['is_scrap_item'];
    isProcessLoss = json['is_process_loss'];
    description = json['description'];
    itemGroup = json['item_group'];
    image = json['image'];
    qty = json['qty'];
    uom = json['uom'];
    stockUom = json['stock_uom'];
    conversionFactor = json['conversion_factor'];
    basicRate = json['basic_rate'];
    doctype = json['doctype'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['parent'] = this.parent;
    data['docstatus'] = this.docstatus;
    data['s_warehouse'] = this.sWarehouse;
    data['t_warehouse'] = this.tWarehouse;
    data['item_code'] = this.itemCode;
    data['item_name'] = this.itemName;
    data['is_finished_item'] = this.isFinishedItem;
    data['is_scrap_item'] = this.isScrapItem;
    data['is_process_loss'] = this.isProcessLoss;
    data['description'] = this.description;
    data['item_group'] = this.itemGroup;
    data['image'] = this.image;
    data['qty'] = this.qty;
    data['uom'] = this.uom;
    data['stock_uom'] = this.stockUom;
    data['conversion_factor'] = this.conversionFactor;
    data['basic_rate'] = this.basicRate;
    data['doctype'] = this.doctype;
    return data;
  }
}

class AdditionalCosts {
  String? name;
  String? owner;
  String? creation;
  String? modified;
  String? modifiedBy;
  String? parent;
  String? parentfield;
  String? parenttype;
  int? docstatus;
  String? expenseAccount;
  String? accountCurrency;
  double? exchangeRate;
  String? description;
  double? amount;
  double? baseAmount;
  String? doctype;

  AdditionalCosts(
      {this.name,
        this.owner,
        this.creation,
        this.modified,
        this.modifiedBy,
        this.parent,
        this.parentfield,
        this.parenttype,
        this.docstatus,
        this.expenseAccount,
        this.accountCurrency,
        this.exchangeRate,
        this.description,
        this.amount,
        this.baseAmount,
        this.doctype});

  AdditionalCosts.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    owner = json['owner'];
    creation = json['creation'];
    modified = json['modified'];
    modifiedBy = json['modified_by'];
    parent = json['parent'];
    parentfield = json['parentfield'];
    parenttype = json['parenttype'];
    docstatus = json['docstatus'];
    expenseAccount = json['expense_account'];
    accountCurrency = json['account_currency'];
    exchangeRate = json['exchange_rate'];
    description = json['description'];
    amount = json['amount'];
    baseAmount = json['base_amount'];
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
    data['expense_account'] = this.expenseAccount;
    data['account_currency'] = this.accountCurrency;
    data['exchange_rate'] = this.exchangeRate;
    data['description'] = this.description;
    data['amount'] = this.amount;
    data['base_amount'] = this.baseAmount;
    data['doctype'] = this.doctype;
    return data;
  }
}