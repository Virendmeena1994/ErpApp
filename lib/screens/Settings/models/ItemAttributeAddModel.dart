class ItemAttributeAddModel {
  Data? data;

  ItemAttributeAddModel({this.data});

  ItemAttributeAddModel.fromJson(Map<String, dynamic> json) {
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
  String? attributeName;
  String? company;
  List<ItemAttributeValues>? itemAttributeValues;

  Responses(
      {this.name,
        this.owner,
        this.attributeName,
        this.company,
        this.itemAttributeValues});

  Responses.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    owner = json['owner'];
    attributeName = json['attribute_name'];
    company = json['company'];
    if (json['item_attribute_values'] != null) {
      itemAttributeValues = <ItemAttributeValues>[];
      json['item_attribute_values'].forEach((v) {
        itemAttributeValues!.add(new ItemAttributeValues.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['owner'] = this.owner;
    data['attribute_name'] = this.attributeName;
    data['company'] = this.company;
    if (this.itemAttributeValues != null) {
      data['item_attribute_values'] =
          this.itemAttributeValues!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ItemAttributeValues {
  String? name;
  int? docstatus;
  String? attributeValue;
  String? abbr;

  ItemAttributeValues(
      {this.name, this.docstatus, this.attributeValue, this.abbr});

  ItemAttributeValues.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    docstatus = json['docstatus'];
    attributeValue = json['attribute_value'];
    abbr = json['abbr'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['docstatus'] = this.docstatus;
    data['attribute_value'] = this.attributeValue;
    data['abbr'] = this.abbr;
    return data;
  }
}