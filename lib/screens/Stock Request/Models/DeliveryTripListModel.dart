 class DeliveryTripListModel {
  Data? data;

  DeliveryTripListModel({this.data});

  DeliveryTripListModel.fromJson(Map<String, dynamic> json) {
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
  String? company;
  String? namingSeries;
  String? driver;
  String? driverName;
  String? driverAddress;
  String? vehicle;
  String? status;
  String? departureTime;
  double? totalDistance;

  Responses(
      {this.name,
      this.docstatus,
      this.company,
      this.namingSeries,
      this.driver,
      this.driverName,
      this.driverAddress,
      this.vehicle,
      this.status,
      this.departureTime,
      this.totalDistance});

  Responses.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    docstatus = json['docstatus'];
    company = json['company'];
    namingSeries = json['naming_series'];
    driver = json['driver'];
    driverName = json['driver_name'];
    driverAddress = json['driver_address'];
    vehicle = json['vehicle'];
    status = json['status'];
    departureTime = json['departure_time'];
    totalDistance = json['total_distance']?.toDouble();;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['docstatus'] = this.docstatus;
    data['company'] = this.company;
    data['naming_series'] = this.namingSeries;
    data['driver'] = this.driver;
    data['driver_name'] = this.driverName;
    data['driver_address'] = this.driverAddress;
    data['vehicle'] = this.vehicle;
    data['status'] = this.status;
    data['departure_time'] = this.departureTime;
    data['total_distance'] = this.totalDistance;
    return data;
  }
}
