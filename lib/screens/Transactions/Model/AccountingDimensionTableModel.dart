class AccountingDimensionTableModel {
  Data? data;

  AccountingDimensionTableModel({this.data});

  AccountingDimensionTableModel.fromJson(Map<String, dynamic> json) {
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
  int? disabled;
  String? doctype;
  List<DimensionDefaults>? dimensionDefaults;

  Responses({this.name, this.disabled, this.doctype, this.dimensionDefaults});

  Responses.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    disabled = json['disabled'];
    doctype = json['doctype'];
    if (json['dimension_defaults'] != null) {
      dimensionDefaults = <DimensionDefaults>[];
      json['dimension_defaults'].forEach((v) {
        dimensionDefaults!.add(new DimensionDefaults.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['disabled'] = this.disabled;
    data['doctype'] = this.doctype;
    if (this.dimensionDefaults != null) {
      data['dimension_defaults'] =
          this.dimensionDefaults!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class DimensionDefaults {
  String? company;
  String? referenceDocument;
  String? defaultDimension;
  int? mandatoryForBs;
  int? mandatoryForPl;

  DimensionDefaults(
      {this.company,
        this.referenceDocument,
        this.defaultDimension,
        this.mandatoryForBs,
        this.mandatoryForPl});

  DimensionDefaults.fromJson(Map<String, dynamic> json) {
    company = json['company'];
    referenceDocument = json['reference_document'];
    defaultDimension = json['default_dimension'];
    mandatoryForBs = json['mandatory_for_bs'];
    mandatoryForPl = json['mandatory_for_pl'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['company'] = this.company;
    data['reference_document'] = this.referenceDocument;
    data['default_dimension'] = this.defaultDimension;
    data['mandatory_for_bs'] = this.mandatoryForBs;
    data['mandatory_for_pl'] = this.mandatoryForPl;
    return data;
  }
}