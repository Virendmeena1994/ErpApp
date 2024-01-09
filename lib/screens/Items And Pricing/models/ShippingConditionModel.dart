class ShippingConditionModel {
  Data? data;

  ShippingConditionModel({this.data});

  ShippingConditionModel.fromJson(Map<String, dynamic> json) {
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
  String? label;
  int? disabled;
  String? shippingRuleType;
  String? company;
  String? account;
  String? costCenter;
  String? calculateBasedOn;
  double? shippingAmount;
  String? doctype;
  List<Conditions>? conditions;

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
        this.label,
        this.disabled,
        this.shippingRuleType,
        this.company,
        this.account,
        this.costCenter,
        this.calculateBasedOn,
        this.shippingAmount,
        this.doctype,
        this.conditions});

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
    label = json['label'];
    disabled = json['disabled'];
    shippingRuleType = json['shipping_rule_type'];
    company = json['company'];
    account = json['account'];
    costCenter = json['cost_center'];
    calculateBasedOn = json['calculate_based_on'];
    shippingAmount = json['shipping_amount'];
    doctype = json['doctype'];
    if (json['conditions'] != null) {
      conditions = <Conditions>[];
      json['conditions'].forEach((v) {
        conditions!.add(new Conditions.fromJson(v));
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
    data['label'] = this.label;
    data['disabled'] = this.disabled;
    data['shipping_rule_type'] = this.shippingRuleType;
    data['company'] = this.company;
    data['account'] = this.account;
    data['cost_center'] = this.costCenter;
    data['calculate_based_on'] = this.calculateBasedOn;
    data['shipping_amount'] = this.shippingAmount;
    data['doctype'] = this.doctype;
    if (this.conditions != null) {
      data['conditions'] = this.conditions!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Conditions {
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
  double? fromValue;
  double? toValue;
  double? shippingAmount;
  String? doctype;

  Conditions(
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
        this.fromValue,
        this.toValue,
        this.shippingAmount,
        this.doctype});

  Conditions.fromJson(Map<String, dynamic> json) {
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
    fromValue = json['from_value'];
    toValue = json['to_value'];
    shippingAmount = json['shipping_amount'];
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
    data['from_value'] = this.fromValue;
    data['to_value'] = this.toValue;
    data['shipping_amount'] = this.shippingAmount;
    data['doctype'] = this.doctype;
    return data;
  }
}