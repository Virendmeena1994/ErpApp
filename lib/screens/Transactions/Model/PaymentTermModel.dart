class PaymentTermModel {
  Data? data;

  PaymentTermModel({this.data});

  PaymentTermModel.fromJson(Map<String, dynamic> json) {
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
  String? name;
  int? docstatus;
  String? paymentTermName;
  double? invoicePortion;
  String? modeOfPayment;
  String? dueDateBasedOn;
  int? creditDays;
  int? creditMonths;
  String? discountType;
  double? discount;
  String? discountValidityBasedOn;
  int? discountValidity;
  String? description;

  Responses(
      {this.name,
        this.docstatus,
        this.paymentTermName,
        this.invoicePortion,
        this.modeOfPayment,
        this.dueDateBasedOn,
        this.creditDays,
        this.creditMonths,
        this.discountType,
        this.discount,
        this.discountValidityBasedOn,
        this.discountValidity,
        this.description});

  Responses.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    docstatus = json['docstatus'];
    paymentTermName = json['payment_term_name'];
    invoicePortion = json['invoice_portion'];
    modeOfPayment = json['mode_of_payment'];
    dueDateBasedOn = json['due_date_based_on'];
    creditDays = json['credit_days'];
    creditMonths = json['credit_months'];
    discountType = json['discount_type'];
    discount = json['discount'];
    discountValidityBasedOn = json['discount_validity_based_on'];
    discountValidity = json['discount_validity'];
    description = json['description'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['docstatus'] = this.docstatus;
    data['payment_term_name'] = this.paymentTermName;
    data['invoice_portion'] = this.invoicePortion;
    data['mode_of_payment'] = this.modeOfPayment;
    data['due_date_based_on'] = this.dueDateBasedOn;
    data['credit_days'] = this.creditDays;
    data['credit_months'] = this.creditMonths;
    data['discount_type'] = this.discountType;
    data['discount'] = this.discount;
    data['discount_validity_based_on'] = this.discountValidityBasedOn;
    data['discount_validity'] = this.discountValidity;
    data['description'] = this.description;
    return data;
  }
}