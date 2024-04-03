class DeliveryTripLocationModel {
  Data? data;

  DeliveryTripLocationModel({this.data});

  DeliveryTripLocationModel.fromJson(Map<String, dynamic> json) {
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
  int? docstatus;
  String? namingSeries;
  String? company;
  String? driver;
  String? driverName;
  String? vehicle;
  String? departureTime;
  List<DeliveryStops>? deliveryStops;

  Responses(
      {this.docstatus,
        this.namingSeries,
        this.company,
        this.driver,
        this.driverName,
        this.vehicle,
        this.departureTime,
        this.deliveryStops});

  Responses.fromJson(Map<String, dynamic> json) {
    docstatus = json['docstatus'];
    namingSeries = json['naming_series'];
    company = json['company'];
    driver = json['driver'];
    driverName = json['driver_name'];
    vehicle = json['vehicle'];
    departureTime = json['departure_time'];
    if (json['delivery_stops'] != null) {
      deliveryStops = <DeliveryStops>[];
      json['delivery_stops'].forEach((v) {
        deliveryStops!.add(new DeliveryStops.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['docstatus'] = this.docstatus;
    data['naming_series'] = this.namingSeries;
    data['company'] = this.company;
    data['driver'] = this.driver;
    data['driver_name'] = this.driverName;
    data['vehicle'] = this.vehicle;
    data['departure_time'] = this.departureTime;
    if (this.deliveryStops != null) {
      data['delivery_stops'] =
          this.deliveryStops!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class DeliveryStops {
  String? name;
  String? customer;
  String? customer_name;
  String? address;
  int? lock;
  String? estimatedArrival;
  double? lat;
  double? lng;

  DeliveryStops(
      {this.name,
        this.customer,
        this.customer_name,
        this.address,
        this.lock,
        this.estimatedArrival,
        this.lat,
        this.lng});

  DeliveryStops.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    customer = json['customer'];
    customer_name = json['customer_name'];
    address = json['address'];
    lock = json['lock'];
    estimatedArrival = json['estimated_arrival'];
    lat = json['lat'];
    lng = json['lng'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['customer'] = this.customer;
    data['customer_name'] = this.customer_name;
    data['address'] = this.address;
    data['lock'] = this.lock;
    data['estimated_arrival'] = this.estimatedArrival;
    data['lat'] = this.lat;
    data['lng'] = this.lng;
    return data;
  }
}