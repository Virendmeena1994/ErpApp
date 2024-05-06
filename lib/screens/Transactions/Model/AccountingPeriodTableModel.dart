class AccountingPeriodTableModel {
  Data? data;

  AccountingPeriodTableModel({this.data});

  AccountingPeriodTableModel.fromJson(Map<String, dynamic> json) {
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
  String? startDate;
  String? endDate;
  String? company;
  List<ClosedDocuments>? closedDocuments;

  Responses(
      {this.name,
        this.startDate,
        this.endDate,
        this.company,
        this.closedDocuments});

  Responses.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    startDate = json['start_date'];
    endDate = json['end_date'];
    company = json['company'];
    if (json['closed_documents'] != null) {
      closedDocuments = <ClosedDocuments>[];
      json['closed_documents'].forEach((v) {
        closedDocuments!.add(new ClosedDocuments.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['start_date'] = this.startDate;
    data['end_date'] = this.endDate;
    data['company'] = this.company;
    if (this.closedDocuments != null) {
      data['closed_documents'] =
          this.closedDocuments!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ClosedDocuments {
  int? idx;
  String? documentType;
  int? closed;

  ClosedDocuments({this.idx, this.documentType, this.closed});

  ClosedDocuments.fromJson(Map<String, dynamic> json) {
    idx = json['idx'];
    documentType = json['document_type'];
    closed = json['closed'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['idx'] = this.idx;
    data['document_type'] = this.documentType;
    data['closed'] = this.closed;
    return data;
  }
}