class MaterialRequestAddItemModel {
  Data? data;

  MaterialRequestAddItemModel({this.data});

  MaterialRequestAddItemModel.fromJson(Map<String, dynamic> json) {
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
  String? parent;
  String? parentfield;
  String? parenttype;
  int? idx;
  int? docstatus;
  String? namingSeries;
  String? title;
  String? materialRequestType;
  String? transferStatus;
  String? customer;
  String? status;
  String? transactionDate;
  String? scheduleDate;
  String? company;
  String? amendedFrom;
  String? setFromWarehouse;
  String? setWarehouse;
  String? scanBarcode;
  double? perOrdered;
  double? perReceived;
  String? letterHead;
  String? selectPrintHeading;
  String? tcName;
  String? terms;
  String? jobCard;
  String? doctype;
  List<Items>? items;

  Responses(
      {this.name,
        this.owner,
        this.creation,
        this.modified,
        this.modifiedBy,
        this.parent,
        this.parentfield,
        this.parenttype,
        this.idx,
        this.docstatus,
        this.namingSeries,
        this.title,
        this.materialRequestType,
        this.transferStatus,
        this.customer,
        this.status,
        this.transactionDate,
        this.scheduleDate,
        this.company,
        this.amendedFrom,
        this.setFromWarehouse,
        this.setWarehouse,
        this.scanBarcode,
        this.perOrdered,
        this.perReceived,
        this.letterHead,
        this.selectPrintHeading,
        this.tcName,
        this.terms,
        this.jobCard,
        this.doctype,
        this.items});

  Responses.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    owner = json['owner'];
    creation = json['creation'];
    modified = json['modified'];
    modifiedBy = json['modified_by'];
    parent = json['parent'];
    parentfield = json['parentfield'];
    parenttype = json['parenttype'];
    idx = json['idx'];
    docstatus = json['docstatus'];
    namingSeries = json['naming_series'];
    title = json['title'];
    materialRequestType = json['material_request_type'];
    transferStatus = json['transfer_status'];
    customer = json['customer'];
    status = json['status'];
    transactionDate = json['transaction_date'];
    scheduleDate = json['schedule_date'];
    company = json['company'];
    amendedFrom = json['amended_from'];
    setFromWarehouse = json['set_from_warehouse'];
    setWarehouse = json['set_warehouse'];
    scanBarcode = json['scan_barcode'];
    perOrdered = json['per_ordered'];
    perReceived = json['per_received'];
    letterHead = json['letter_head'];
    selectPrintHeading = json['select_print_heading'];
    tcName = json['tc_name'];
    terms = json['terms'];
    jobCard = json['job_card'];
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
    data['parent'] = this.parent;
    data['parentfield'] = this.parentfield;
    data['parenttype'] = this.parenttype;
    data['idx'] = this.idx;
    data['docstatus'] = this.docstatus;
    data['naming_series'] = this.namingSeries;
    data['title'] = this.title;
    data['material_request_type'] = this.materialRequestType;
    data['transfer_status'] = this.transferStatus;
    data['customer'] = this.customer;
    data['status'] = this.status;
    data['transaction_date'] = this.transactionDate;
    data['schedule_date'] = this.scheduleDate;
    data['company'] = this.company;
    data['amended_from'] = this.amendedFrom;
    data['set_from_warehouse'] = this.setFromWarehouse;
    data['set_warehouse'] = this.setWarehouse;
    data['scan_barcode'] = this.scanBarcode;
    data['per_ordered'] = this.perOrdered;
    data['per_received'] = this.perReceived;
    data['letter_head'] = this.letterHead;
    data['select_print_heading'] = this.selectPrintHeading;
    data['tc_name'] = this.tcName;
    data['terms'] = this.terms;
    data['job_card'] = this.jobCard;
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
  String? creation;
  String? modified;
  String? modifiedBy;
  String? parent;
  String? parentfield;
  String? parenttype;
  int? idx;
  int? docstatus;
  String? itemCode;
  String? itemName;
  String? scheduleDate;
  String? description;
  String? gstHsnCode;
  int? isNilExempt;
  int? isNonGst;
  String? itemGroup;
  String? brand;
  String? image;
  double? qty;
  String? stockUom;
  String? fromWarehouse;
  String? warehouse;
  String? uom;
  double? conversionFactor;
  double? stockQty;
  double? minOrderQty;
  double? projectedQty;
  double? actualQty;
  double? orderedQty;
  double? receivedQty;
  double? rate;
  double? amount;
  String? manufacturer;
  String? manufacturerPartNo;
  String? bomNo;
  String? project;
  String? costCenter;
  String? leadTimeDate;
  String? salesOrder;
  String? salesOrderItem;
  String? productionPlan;
  String? materialRequestPlanItem;
  String? jobCardItem;
  String? expenseAccount;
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
        this.idx,
        this.docstatus,
        this.itemCode,
        this.itemName,
        this.scheduleDate,
        this.description,
        this.gstHsnCode,
        this.isNilExempt,
        this.isNonGst,
        this.itemGroup,
        this.brand,
        this.image,
        this.qty,
        this.stockUom,
        this.fromWarehouse,
        this.warehouse,
        this.uom,
        this.conversionFactor,
        this.stockQty,
        this.minOrderQty,
        this.projectedQty,
        this.actualQty,
        this.orderedQty,
        this.receivedQty,
        this.rate,
        this.amount,
        this.manufacturer,
        this.manufacturerPartNo,
        this.bomNo,
        this.project,
        this.costCenter,
        this.leadTimeDate,
        this.salesOrder,
        this.salesOrderItem,
        this.productionPlan,
        this.materialRequestPlanItem,
        this.jobCardItem,
        this.expenseAccount,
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
    idx = json['idx'];
    docstatus = json['docstatus'];
    itemCode = json['item_code'];
    itemName = json['item_name'];
    scheduleDate = json['schedule_date'];
    description = json['description'];
    gstHsnCode = json['gst_hsn_code'];
    isNilExempt = json['is_nil_exempt'];
    isNonGst = json['is_non_gst'];
    itemGroup = json['item_group'];
    brand = json['brand'];
    image = json['image'];
    qty = json['qty'];
    stockUom = json['stock_uom'];
    fromWarehouse = json['from_warehouse'];
    warehouse = json['warehouse'];
    uom = json['uom'];
    conversionFactor = json['conversion_factor'];
    stockQty = json['stock_qty'];
    minOrderQty = json['min_order_qty'];
    projectedQty = json['projected_qty'];
    actualQty = json['actual_qty'];
    orderedQty = json['ordered_qty'];
    receivedQty = json['received_qty'];
    rate = json['rate'];
    amount = json['amount'];
    manufacturer = json['manufacturer'];
    manufacturerPartNo = json['manufacturer_part_no'];
    bomNo = json['bom_no'];
    project = json['project'];
    costCenter = json['cost_center'];
    leadTimeDate = json['lead_time_date'];
    salesOrder = json['sales_order'];
    salesOrderItem = json['sales_order_item'];
    productionPlan = json['production_plan'];
    materialRequestPlanItem = json['material_request_plan_item'];
    jobCardItem = json['job_card_item'];
    expenseAccount = json['expense_account'];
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
    data['idx'] = this.idx;
    data['docstatus'] = this.docstatus;
    data['item_code'] = this.itemCode;
    data['item_name'] = this.itemName;
    data['schedule_date'] = this.scheduleDate;
    data['description'] = this.description;
    data['gst_hsn_code'] = this.gstHsnCode;
    data['is_nil_exempt'] = this.isNilExempt;
    data['is_non_gst'] = this.isNonGst;
    data['item_group'] = this.itemGroup;
    data['brand'] = this.brand;
    data['image'] = this.image;
    data['qty'] = this.qty;
    data['stock_uom'] = this.stockUom;
    data['from_warehouse'] = this.fromWarehouse;
    data['warehouse'] = this.warehouse;
    data['uom'] = this.uom;
    data['conversion_factor'] = this.conversionFactor;
    data['stock_qty'] = this.stockQty;
    data['min_order_qty'] = this.minOrderQty;
    data['projected_qty'] = this.projectedQty;
    data['actual_qty'] = this.actualQty;
    data['ordered_qty'] = this.orderedQty;
    data['received_qty'] = this.receivedQty;
    data['rate'] = this.rate;
    data['amount'] = this.amount;
    data['manufacturer'] = this.manufacturer;
    data['manufacturer_part_no'] = this.manufacturerPartNo;
    data['bom_no'] = this.bomNo;
    data['project'] = this.project;
    data['cost_center'] = this.costCenter;
    data['lead_time_date'] = this.leadTimeDate;
    data['sales_order'] = this.salesOrder;
    data['sales_order_item'] = this.salesOrderItem;
    data['production_plan'] = this.productionPlan;
    data['material_request_plan_item'] = this.materialRequestPlanItem;
    data['job_card_item'] = this.jobCardItem;
    data['expense_account'] = this.expenseAccount;
    data['page_break'] = this.pageBreak;
    data['doctype'] = this.doctype;
    return data;
  }
}