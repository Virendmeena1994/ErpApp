class PurchaseTaxesChargesTableModel {
  Data? data;

  PurchaseTaxesChargesTableModel({this.data});

  PurchaseTaxesChargesTableModel.fromJson(Map<String, dynamic> json) {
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
  String? title;
  int? isDefault;
  int? disabled;
  String? company;
  String? taxCategory;
  List<Taxes>? taxes;

  Responses(
      {this.name,
        this.title,
        this.isDefault,
        this.disabled,
        this.company,
        this.taxCategory,
        this.taxes});

  Responses.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    title = json['title'];
    isDefault = json['is_default'];
    disabled = json['disabled'];
    company = json['company'];
    taxCategory = json['tax_category'];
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
    data['title'] = this.title;
    data['is_default'] = this.isDefault;
    data['disabled'] = this.disabled;
    data['company'] = this.company;
    data['tax_category'] = this.taxCategory;
    if (this.taxes != null) {
      data['taxes'] = this.taxes!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Taxes {
  String? category;
  String? addDeductTax;
  String? chargeType;
  Null? rowId;
  int? includedInPrintRate;
  int? includedInPaidAmount;
  String? accountHead;
  String? description;
  double? rate;
  double? taxAmount;
  double? taxAmountAfterDiscountAmount;
  double? total;

  Taxes(
      {this.category,
        this.addDeductTax,
        this.chargeType,
        this.rowId,
        this.includedInPrintRate,
        this.includedInPaidAmount,
        this.accountHead,
        this.description,
        this.rate,
        this.taxAmount,
        this.taxAmountAfterDiscountAmount,
        this.total});

  Taxes.fromJson(Map<String, dynamic> json) {
    category = json['category'];
    addDeductTax = json['add_deduct_tax'];
    chargeType = json['charge_type'];
    rowId = json['row_id'];
    includedInPrintRate = json['included_in_print_rate'];
    includedInPaidAmount = json['included_in_paid_amount'];
    accountHead = json['account_head'];
    description = json['description'];
    rate = json['rate'];
    taxAmount = json['tax_amount'];
    taxAmountAfterDiscountAmount = json['tax_amount_after_discount_amount'];
    total = json['total'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['category'] = this.category;
    data['add_deduct_tax'] = this.addDeductTax;
    data['charge_type'] = this.chargeType;
    data['row_id'] = this.rowId;
    data['included_in_print_rate'] = this.includedInPrintRate;
    data['included_in_paid_amount'] = this.includedInPaidAmount;
    data['account_head'] = this.accountHead;
    data['description'] = this.description;
    data['rate'] = this.rate;
    data['tax_amount'] = this.taxAmount;
    data['tax_amount_after_discount_amount'] =
        this.taxAmountAfterDiscountAmount;
    data['total'] = this.total;
    return data;
  }
}