class PurchaseOrderItemDetailModel {
  Data? data;

  PurchaseOrderItemDetailModel({this.data});

  PurchaseOrderItemDetailModel.fromJson(Map<String, dynamic> json) {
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
  List<Items>? items;
  List<PackedItems>? packedItems;
  List<PricingRules>? pricingRules;
  List<Taxes>? taxes;
  List<PaymentSchedule>? paymentSchedule;
  List<SalesTeam>? salesTeam;

  Responses(
      {this.name,
        this.owner,
        this.items,
        this.packedItems,
        this.pricingRules,
        this.taxes,
        this.paymentSchedule,
        this.salesTeam});

  Responses.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    owner = json['owner'];
    if (json['items'] != null) {
      items = <Items>[];
      json['items'].forEach((v) {
        items!.add(new Items.fromJson(v));
      });
    }
    if (json['packed_items'] != null) {
      packedItems = <PackedItems>[];
      json['packed_items'].forEach((v) {
        packedItems!.add(new PackedItems.fromJson(v));
      });
    }
    if (json['pricing_rules'] != null) {
      pricingRules = <PricingRules>[];
      json['pricing_rules'].forEach((v) {
        pricingRules!.add(new PricingRules.fromJson(v));
      });
    }
    if (json['taxes'] != null) {
      taxes = <Taxes>[];
      json['taxes'].forEach((v) {
        taxes!.add(new Taxes.fromJson(v));
      });
    }
    if (json['payment_schedule'] != null) {
      paymentSchedule = <PaymentSchedule>[];
      json['payment_schedule'].forEach((v) {
        paymentSchedule!.add(new PaymentSchedule.fromJson(v));
      });
    }
    if (json['sales_team'] != null) {
      salesTeam = <SalesTeam>[];
      json['sales_team'].forEach((v) {
        salesTeam!.add(new SalesTeam.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['owner'] = this.owner;
    if (this.items != null) {
      data['items'] = this.items!.map((v) => v.toJson()).toList();
    }
    if (this.packedItems != null) {
      data['packed_items'] = this.packedItems!.map((v) => v.toJson()).toList();
    }
    if (this.pricingRules != null) {
      data['pricing_rules'] =
          this.pricingRules!.map((v) => v.toJson()).toList();
    }
    if (this.taxes != null) {
      data['taxes'] = this.taxes!.map((v) => v.toJson()).toList();
    }
    if (this.paymentSchedule != null) {
      data['payment_schedule'] =
          this.paymentSchedule!.map((v) => v.toJson()).toList();
    }
    if (this.salesTeam != null) {
      data['sales_team'] = this.salesTeam!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Items {
  String? name;
  String? parent;
  String? parentfield;
  String? parenttype;
  int? docstatus;
  String? itemCode;
  String? deliveryDate;
  String? itemName;
  String? description;
  double? qty;
  String? stockUom;
  double? pickedQty;
  String? uom;
  double? conversionFactor;
  double? stockQty;
  double? priceListRate;
  double? rate;
  double? amount;
  double? stockUomRate;
  double? valuationRate;
  String? transactionDate;
  String? schedule_date;

  Items(
      {this.name,
        this.parent,
        this.parentfield,
        this.parenttype,
        this.docstatus,
        this.itemCode,
        this.deliveryDate,
        this.itemName,
        this.description,
        this.qty,
        this.stockUom,
        this.pickedQty,
        this.uom,
        this.conversionFactor,
        this.stockQty,
        this.priceListRate,
        this.rate,
        this.amount,
        this.stockUomRate,
        this.valuationRate,
        this.transactionDate,
        this.schedule_date,});

  Items.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    parent = json['parent'];
    parentfield = json['parentfield'];
    parenttype = json['parenttype'];
    docstatus = json['docstatus'];
    itemCode = json['item_code'];
    deliveryDate = json['delivery_date'];
    itemName = json['item_name'];
    description = json['description'];
    qty = json['qty'];
    stockUom = json['stock_uom'];
    pickedQty = json['picked_qty'];
    uom = json['uom'];
    conversionFactor = json['conversion_factor'];
    stockQty = json['stock_qty'];
    priceListRate = json['price_list_rate'];
    rate = json['rate'];
    amount = json['amount'];
    stockUomRate = json['stock_uom_rate'];
    valuationRate = json['valuation_rate'];
    transactionDate = json['transaction_date'];
    schedule_date = json['schedule_date'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['parent'] = this.parent;
    data['parentfield'] = this.parentfield;
    data['parenttype'] = this.parenttype;
    data['docstatus'] = this.docstatus;
    data['item_code'] = this.itemCode;
    data['delivery_date'] = this.deliveryDate;
    data['item_name'] = this.itemName;
    data['description'] = this.description;
    data['qty'] = this.qty;
    data['stock_uom'] = this.stockUom;
    data['picked_qty'] = this.pickedQty;
    data['uom'] = this.uom;
    data['conversion_factor'] = this.conversionFactor;
    data['stock_qty'] = this.stockQty;
    data['price_list_rate'] = this.priceListRate;
    data['rate'] = this.rate;
    data['amount'] = this.amount;
    data['stock_uom_rate'] = this.stockUomRate;
    data['valuation_rate'] = this.valuationRate;
    data['transaction_date'] = this.transactionDate;
    data['schedule_date'] = this.schedule_date;
    return data;
  }
}

class PackedItems {
  String? name;
  String? parentItem;
  String? itemCode;
  String? itemName;
  String? description;
  String? warehouse;
  String? targetWarehouse;
  double? conversionFactor;
  double? qty;
  double? rate;
  String? uom;

  PackedItems(
      {this.name,
        this.parentItem,
        this.itemCode,
        this.itemName,
        this.description,
        this.warehouse,
        this.targetWarehouse,
        this.conversionFactor,
        this.qty,
        this.rate,
        this.uom});

  PackedItems.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    parentItem = json['parent_item'];
    itemCode = json['item_code'];
    itemName = json['item_name'];
    description = json['description'];
    warehouse = json['warehouse'];
    targetWarehouse = json['target_warehouse'];
    conversionFactor = json['conversion_factor'];
    qty = json['qty'];
    rate = json['rate'];
    uom = json['uom'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['parent_item'] = this.parentItem;
    data['item_code'] = this.itemCode;
    data['item_name'] = this.itemName;
    data['description'] = this.description;
    data['warehouse'] = this.warehouse;
    data['target_warehouse'] = this.targetWarehouse;
    data['conversion_factor'] = this.conversionFactor;
    data['qty'] = this.qty;
    data['rate'] = this.rate;
    data['uom'] = this.uom;
    return data;
  }
}

class PricingRules {
  String? name;
  String? pricingRule;
  String? itemCode;
  String? marginType;
  String? rateOrDiscount;

  PricingRules(
      {this.name,
        this.pricingRule,
        this.itemCode,
        this.marginType,
        this.rateOrDiscount});

  PricingRules.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    pricingRule = json['pricing_rule'];
    itemCode = json['item_code'];
    marginType = json['margin_type'];
    rateOrDiscount = json['rate_or_discount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['pricing_rule'] = this.pricingRule;
    data['item_code'] = this.itemCode;
    data['margin_type'] = this.marginType;
    data['rate_or_discount'] = this.rateOrDiscount;
    return data;
  }
}

class Taxes {
  String? name;
  String? chargeType;
  String? accountHead;
  String? description;
  String? costCenter;
  String? account_currency;
  String? add_deduct_tax;
  double? rate;
  double? taxAmount;
  double? total;

  Taxes(
      {this.name,
        this.chargeType,
        this.accountHead,
        this.description,
        this.costCenter,
        this.account_currency,
        this.add_deduct_tax,
        this.rate,
        this.taxAmount,
        this.total});

  Taxes.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    chargeType = json['charge_type'];
    accountHead = json['account_head'];
    description = json['description'];
    costCenter = json['cost_center'];
    account_currency = json['account_currency'];
    add_deduct_tax = json['add_deduct_tax'];
    rate = json['rate'];
    taxAmount = json['tax_amount'];
    total = json['total'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['charge_type'] = this.chargeType;
    data['account_head'] = this.accountHead;
    data['description'] = this.description;
    data['cost_center'] = this.costCenter;
    data['account_currency'] = this.account_currency;
    data['add_deduct_tax'] = this.add_deduct_tax;
    data['rate'] = this.rate;
    data['tax_amount'] = this.taxAmount;
    data['total'] = this.total;
    return data;
  }
}

class PaymentSchedule {
  String? name;
  String? paymentTerm;
  String? description;
  String? dueDate;
  String? modeOfPayment;
  double? invoicePortion;
  double? discount;
  double? paymentAmount;
  double? outstanding;
  double? paidAmount;
  double? discountedAmount;
  double? basePaymentAmount;
  String? doctype;

  PaymentSchedule(
      {this.name,
        this.paymentTerm,
        this.description,
        this.dueDate,
        this.modeOfPayment,
        this.invoicePortion,
        this.discount,
        this.paymentAmount,
        this.outstanding,
        this.paidAmount,
        this.discountedAmount,
        this.basePaymentAmount,
        this.doctype});

  PaymentSchedule.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    paymentTerm = json['payment_term'];
    description = json['description'];
    dueDate = json['due_date'];
    modeOfPayment = json['mode_of_payment'];
    invoicePortion = json['invoice_portion'];
    discount = json['discount'];
    paymentAmount = json['payment_amount'];
    outstanding = json['outstanding'];
    paidAmount = json['paid_amount'];
    discountedAmount = json['discounted_amount'];
    basePaymentAmount = json['base_payment_amount'];
    doctype = json['doctype'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['payment_term'] = this.paymentTerm;
    data['description'] = this.description;
    data['due_date'] = this.dueDate;
    data['mode_of_payment'] = this.modeOfPayment;
    data['invoice_portion'] = this.invoicePortion;
    data['discount'] = this.discount;
    data['payment_amount'] = this.paymentAmount;
    data['outstanding'] = this.outstanding;
    data['paid_amount'] = this.paidAmount;
    data['discounted_amount'] = this.discountedAmount;
    data['base_payment_amount'] = this.basePaymentAmount;
    data['doctype'] = this.doctype;
    return data;
  }
}

class SalesTeam {
  String? name;
  String? salesPerson;
  String? contactNo;
  double? allocatedPercentage;
  double? allocatedAmount;
  String? commissionRate;
  double? incentives;
  String? doctype;

  SalesTeam(
      {this.name,
        this.salesPerson,
        this.contactNo,
        this.allocatedPercentage,
        this.allocatedAmount,
        this.commissionRate,
        this.incentives,
        this.doctype});

  SalesTeam.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    salesPerson = json['sales_person'];
    contactNo = json['contact_no'];
    allocatedPercentage = json['allocated_percentage'];
    allocatedAmount = json['allocated_amount'];
    commissionRate = json['commission_rate'];
    incentives = json['incentives'];
    doctype = json['doctype'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['sales_person'] = this.salesPerson;
    data['contact_no'] = this.contactNo;
    data['allocated_percentage'] = this.allocatedPercentage;
    data['allocated_amount'] = this.allocatedAmount;
    data['commission_rate'] = this.commissionRate;
    data['incentives'] = this.incentives;
    data['doctype'] = this.doctype;
    return data;
  }
}