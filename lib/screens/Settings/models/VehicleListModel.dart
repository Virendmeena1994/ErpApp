class VehicleListModel {
  Data? data;

  VehicleListModel({this.data});

  VehicleListModel.fromJson(Map<String, dynamic> json) {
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
  String? licensePlate;
  String? make;
  String? model;
  int? lastOdometer;
  String? fuelType;
  String? uom;

  Responses(
      {this.name,
        this.licensePlate,
        this.make,
        this.model,
        this.lastOdometer,
        this.fuelType,
        this.uom});

  Responses.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    licensePlate = json['license_plate'];
    make = json['make'];
    model = json['model'];
    lastOdometer = json['last_odometer'];
    fuelType = json['fuel_type'];
    uom = json['uom'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['license_plate'] = this.licensePlate;
    data['make'] = this.make;
    data['model'] = this.model;
    data['last_odometer'] = this.lastOdometer;
    data['fuel_type'] = this.fuelType;
    data['uom'] = this.uom;
    return data;
  }
}