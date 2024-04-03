import 'dart:convert';

import 'package:date_format/date_format.dart';
import 'package:dio/dio.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:erp_next_app/screens/Stock%20Request/AddAdditionalCost.dart';
import 'package:erp_next_app/screens/Stock%20Request/AddDeliveryTripLocation.dart';
import 'package:erp_next_app/screens/Stock%20Request/AddItemMaterial.dart';
import 'package:erp_next_app/screens/Stock%20Request/AddPickListItem.dart';
import 'package:erp_next_app/screens/Stock%20Request/AddStockEntryMaterial.dart';
import 'package:erp_next_app/screens/Stock%20Request/Models/DeliveryTripLocationModel.dart';
import 'package:erp_next_app/screens/Stock%20Request/Models/VehicleModel.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../helpers/APIService.dart';
import '../../helpers/constant.dart';
import '../../services/BaseURL.dart';
import '../Items And Pricing/models/ItemGroupModel.dart';
import './Models/DeliveryTripListModel.dart';

class CreateDeliverytrip extends StatefulWidget {
  final DeliveryTripListModel? itemListModel;
  final int? index;

  const CreateDeliverytrip(
      {Key? key, @required this.itemListModel, @required this.index})
      : super(key: key);

  @override
  _CreateDeliverytrip createState() =>
      _CreateDeliverytrip(this.itemListModel, this.index);
}

class _CreateDeliverytrip extends State<CreateDeliverytrip> {
  DeliveryTripListModel? itemListModel;

  int? index;
  _CreateDeliverytrip(this.itemListModel, this.index);



  bool checkTerms = false;
  bool _isLoading = true;

  String strLoginId = "";
  String strLoginUserType = "";



  String initialDriver = '99';
  String driverId = 'Driver';




  String fromDate = 'Departure Time';
  DateTime selectedDate = DateTime.now();
  var transactionDate;
  var driverListName = [
    '99',

  ];

  var driverListId = [
    'Driver',

  ];
  ItemGroupModel? itemGroupModel;
  VehicleModel? vehicleModel;

  String initialVehicle = 'Vehicle';
  String vehicleId = '99';

  var vehicleListName = [
    'Vehicle',

  ];

  var vehicleListId = [
    '99',

  ];

  String initialAddress = 'Address';
  String addressId = '99';

  var addressListName = [
    'Address',
  ];

  var addressListId = [
    '99',

  ];

  late var driverName = TextEditingController();




  List<DataRow> _rowList = [];
  List<Map<String, dynamic>> itemData = [];
  bool editAddItem=false;
  bool createAddItem=false;


  bool strEditStatus=false;
  bool strCreateStatus=false;
  bool strSubmitStatus = false;
  bool strCancelStatus = false;
  bool strAmmendStatus = false;
  bool strAdditionalCost=false;
  var itemNumber;
  String strToken='';
  String strUserID='';
  DeliveryTripLocationModel? getitemListModel;

  Future<void> _selectDate(BuildContext context, int status) async {
    final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: selectedDate,
        firstDate: DateTime(2015, 8),
        lastDate: DateTime(2101));
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
        transactionDate = formatDate(selectedDate, [yyyy, '-', mm, '-', dd]);
        print(transactionDate.toString());
        fromDate = transactionDate.toString();

      });
    }
  }

  void _addRow() {
    itemData.add({
      "customer": "",
      "customer_name": "",
      "address": "",
      "lock": "",
      "estimated_arrival": "",
      "lat": "",
      "lng": "",
    });
    _rowList.clear();
    setState(() {
      for (int i = 0; i < itemData.length; i++) {
        _rowList.add(DataRow(cells: <DataCell>[
          DataCell(Center(child: Text(i.toString()))), //s sno
          DataCell(Center(child: Text(itemData[i]['customer']))),
          DataCell(Center(child: Text(itemData[i]['address']))),
          DataCell(Center(child: Text(itemData[i]['lock']))),
          DataCell(Center(child: Text(itemData[i]['estimated_arrival']))),

          DataCell(showEditIcon: true, onTap: () async {
            SharedPreferences prefs = await SharedPreferences.getInstance();
            prefs.setBool('editAddOn', false);
            prefs.setBool('createAddOn', true);

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    AddDeliveryTripLocation(itemData: itemData, index: i),
              ),
            ).then((value) {
              setState(() {
                updateList(i);
              });
            });
          }, Center(child: Text('Edit'))),
        ]));
      }
      print(_rowList.length);
    });
  }
  updateList(int position) {
    print(itemData);

    setState(() {
      _rowList.clear();
      for (int i = 0; i < itemData.length; i++) {
        _rowList.add(DataRow(cells: <DataCell>[
          DataCell(Center(child: Text(i.toString()))), //s sno
          DataCell(Center(child: Text(itemData[i]['customer']))),
          DataCell(Center(child: Text(itemData[i]['address']))),
          DataCell(Center(child: Text(itemData[i]['lock']))),
          DataCell(Center(child: Text(itemData[i]['estimated_arrival']))),

          DataCell(showEditIcon: true, onTap: () async {
            SharedPreferences prefs = await SharedPreferences.getInstance();
            prefs.setBool('editAddOn', true);
            prefs.setBool('createAddOn', false);

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    AddDeliveryTripLocation(itemData: itemData, index: i),
              ),
            ).then((value) {
              setState(() {
                updateList(i);
              });
            });
          }, Center(child: Text('Edit'))),
        ]));
      }
    });
  }
  @override
  void initState() {
    super.initState();
    getStringValuesSF();
  }

  getStringValuesSF() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    //Return String
    strToken = prefs.getString('userToken') ?? '';
    strUserID = prefs.getString('strUserID') ?? '';
    strEditStatus = prefs.getBool('editStatus') ?? false;
    strCreateStatus = prefs.getBool('createStatus') ?? false;
    strSubmitStatus=prefs.getBool('submitStatus') ?? false;
    strCancelStatus=prefs.getBool('cancelStatus') ?? false;
    strAmmendStatus=prefs.getBool('ammendStatus') ?? false;
    getDriver();
    getVehicle();
    if (strEditStatus == true) {
      itemNumber = index?.toInt() ?? 0;
      initialDriver = itemListModel?.data?.response?[itemNumber].driver ?? "";
      driverId = itemListModel?.data?.response?[itemNumber].driver ?? "";
      driverName.text = itemListModel?.data?.response?[itemNumber].driverName ?? "";
      initialVehicle = itemListModel?.data?.response?[itemNumber].vehicle ?? "";
      vehicleId = itemListModel?.data?.response?[itemNumber].vehicle ?? "";
      initialAddress = itemListModel?.data?.response?[itemNumber].driverAddress ?? "";
      addressId = itemListModel?.data?.response?[itemNumber].driverAddress ?? "";
      fromDate = itemListModel?.data?.response?[itemNumber].departureTime ?? "";
      int docStatus = itemListModel?.data?.response?[itemNumber].docstatus??0;

      if(docStatus==2){
        strSubmitStatus=false;
        strCancelStatus=false;
        strCreateStatus=false;
        strEditStatus=false;
        strAmmendStatus=true;
      }
      else if(docStatus==0){
        strSubmitStatus=true;
        strCancelStatus=false;
        strCreateStatus=false;
        strEditStatus=false;
        strAmmendStatus=false;
      }
      else{
        strSubmitStatus=false;
        strCancelStatus=true;
        strCreateStatus=false;
        strEditStatus=false;
        strAmmendStatus=false;
      }
      getItemId();

    }


    setState(() {

    });
  }
  Future<void> getDriver() async {

    Dio dio = Dio();
    Response response = await dio.get(
      // BaseURL.getItemGroup+'Type=Role&PartyId='+strLoginId,
      BaseURL.getDrivers+'sid='+strToken,
    );
    try{
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        itemGroupModel = ItemGroupModel.fromJson(response.data);
        setState(() {
          for(var i=0;i<itemGroupModel!.data!.response!.length;i++){
            driverListName.add(itemGroupModel?.data?.response?[i].label??'');
            driverListId.add(itemGroupModel?.data?.response?[i].value??'');

          }

        });
      } else {
        setState(() {
        });
      }
    }
    on DioError catch (e) {
      print(e.response?.data);
      print(e.response?.headers);
    }

  }
  Future<void> getVehicle() async {

    Dio dio = Dio();
    Response response = await dio.get(
      // BaseURL.getItemGroup+'Type=Role&PartyId='+strLoginId,
      BaseURL.getVehicles+'sid='+strToken,
    );
    try{
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        vehicleModel = VehicleModel.fromJson(response.data);
        setState(() {
          for(var i=0;i<vehicleModel!.data!.response!.length;i++){
            vehicleListName.add(vehicleModel?.data?.response?[i].label??'');
            vehicleListId.add(vehicleModel?.data?.response?[i].value??'');

          }

        });
      } else {
        setState(() {
        });
      }
    }
    on DioError catch (e) {
      print(e.response?.data);
      print(e.response?.headers);
    }

  }
  Future<void> getItemId() async {

    APIService service=APIService();
    String forname='Delivery Trip';
    Response response= await service.getDataItem(strToken, strUserID,forname,itemListModel?.data?.response?[itemNumber].name??'');
    try {
      getitemListModel = DeliveryTripLocationModel.fromJson(response.data);
      //Navigator.pop(context);
      setState(() {
        //  print(response.data);
        print('Check Length');
        print(getitemListModel?.data?.response?.deliveryStops?.length);
        if(getitemListModel?.data?.response?.deliveryStops?.length!=0&&getitemListModel?.data?.response?.deliveryStops?.length!=null){
          _isLoading = false;
          int num=getitemListModel?.data?.response?.deliveryStops?.length??0;

          for(int i=0;i<num;i++){

            itemData.add({
              "customer": getitemListModel?.data?.response?.deliveryStops?[i].customer??'',
              "customer_name": getitemListModel?.data?.response?.deliveryStops?[i].customer_name??'',
              "address": getitemListModel?.data?.response?.deliveryStops?[i].address??'',
              "lock": getitemListModel?.data?.response?.deliveryStops?[i].lock.toString()??'',
              "estimated_arrival": getitemListModel?.data?.response?.deliveryStops?[i].estimatedArrival??'',
              "lat": getitemListModel?.data?.response?.deliveryStops?[i].lat.toString()??'',
              "lng":getitemListModel?.data?.response?.deliveryStops?[i].lng.toString()??'',

            });
          }

          _rowList.clear();
          setState(() {
            for (int i = 0; i < itemData.length; i++) {
              _rowList.add(DataRow(cells: <DataCell>[
                DataCell(Center(child: Text(i.toString()))), //s sno
                DataCell(Center(child: Text(itemData[i]['customer']))),
                DataCell(Center(child: Text(itemData[i]['address']))),
                DataCell(Center(child: Text(itemData[i]['lock']))),
                DataCell(Center(child: Text(itemData[i]['estimated_arrival']))),

                DataCell(showEditIcon: true, onTap: () async {
                  SharedPreferences prefs = await SharedPreferences.getInstance();
                  prefs.setBool('editAddOn', true);
                  prefs.setBool('createAddOn', false);

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          AddDeliveryTripLocation(itemData: itemData, index: i),
                    ),
                  ).then((value) {
                    setState(() {
                      updateList(i);
                    });
                  });
                }, Center(child: Text('Edit'))),
              ]));
            }
            print(_rowList.length);
          });
        }
        else{
          _isLoading = false;
          //itemNotFound = false;
        }

      });

    } on DioError catch (e) {
      print(e.response?.data);
      print(e.response?.headers);
    }
  }
  Future<void> createItem() async {


    showDialog(
        context: context,
        builder: (BuildContext context) {
          return Center(
            child: CircularProgressIndicator(
              backgroundColor: Colors.grey,
              valueColor: AlwaysStoppedAnimation(appColor),
              strokeWidth: 3,
            ),
          );
        });

    var  bodyCreate =  {

      "sid": strToken,
      "user_id": strUserID,
      "data": {
        "company": "QSS Mobile App",
        "driver": driverId,
        "driver_name": driverName.text,
        "vehicle": initialVehicle,
        "departure_time": fromDate,
        "delivery_stops":itemData

      }
    };

    print(BaseURL.createDeliveryTrip);
    print(bodyCreate.toString());

    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.createDeliveryTrip,
        data:jsonEncode(bodyCreate),
        options: Options(
          followRedirects: false,
          validateStatus: (status) {
            return status! < 500;
          },
        )
    );
    try{

      Navigator.pop(context);
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        Fluttertoast.showToast(
          msg: 'Trip Created',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
        Navigator.of(context).pop();
      } else {
        Fluttertoast.showToast(
          msg: resData['message'],
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
      }
    }
    on DioError catch (e) {
      print(e.response?.data);
      print(e.response?.headers);
    }

  }
  Future<void> updateItem() async {


    showDialog(
        context: context,
        builder: (BuildContext context) {
          return Center(
            child: CircularProgressIndicator(
              backgroundColor: Colors.grey,
              valueColor: AlwaysStoppedAnimation(appColor),
              strokeWidth: 3,
            ),
          );
        });

    print(BaseURL.updateDeliveryTrip);

    var body =  {
      "sid": strToken,
      "user_id":strUserID,
      "sid": strToken,
      "user_id": strUserID,
      "data":{

        "name": itemListModel?.data?.response?[itemNumber].name ?? "",
        "company": "QSS Mobile App",
        "driver": initialDriver,
        "vehicle": initialVehicle,
        "departure_time": fromDate,
        "delivery_stops":itemData

      }

    };
    print(body);

    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.updateDeliveryTrip,
        data:jsonEncode(body),
        options: Options(
          followRedirects: false,
          validateStatus: (status) {
            return status! < 500;
          },
        )
    );
    try{

      Navigator.pop(context);
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        Fluttertoast.showToast(
          msg: 'Trip Updated',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
        Navigator.of(context).pop();
      } else {
        Fluttertoast.showToast(
          msg: resData['message'],
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
      }
    }
    on DioError catch (e) {
      print(e.response?.data);
      print(e.response?.headers);
    }

  }
  Future<void> deleteItem() async {


    showDialog(
        context: context,
        builder: (BuildContext context) {
          return Center(
            child: CircularProgressIndicator(
              backgroundColor: Colors.grey,
              valueColor: AlwaysStoppedAnimation(appColor),
              strokeWidth: 3,
            ),
          );
        });

    APIService service=APIService();
    String forname='Delivery Trip';
    Response response= await service.deleteData(strToken, strUserID,forname,itemListModel?.data?.response?[itemNumber].name??"");
    try{
      var resData = response.data['data'];
      print(resData);
      var strStatus = resData['status'];
      var strMessage = resData['message'];
      print(strStatus);
      print(strMessage);
      Navigator.pop(context);
      if (strStatus == 'Success') {
        Fluttertoast.showToast(
          msg: 'Trip Deleted',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
        Navigator.of(context).pop();
      } else {


        Fluttertoast.showToast(
          msg: "Cannot Delete Because Receipt Is Linked",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
      }
    }
    on DioError catch (e) {
      Navigator.pop(context);
      print(e.message);
    }

  }
  Future<void> submitItem() async {


    showDialog(
        context: context,
        builder: (BuildContext context) {
          return Center(
            child: CircularProgressIndicator(
              backgroundColor: Colors.grey,
              valueColor: AlwaysStoppedAnimation(appColor),
              strokeWidth: 3,
            ),
          );
        });

    APIService service=APIService();
    String forname='Delivery Trip';
    Response response= await service.submitDocument(strToken, strUserID,forname,itemListModel?.data?.response?[itemNumber].name??"");
    try{
      var resData = response.data['data'];
      print(resData);
      var strStatus = resData['status'];
      var strMessage = resData['message'];
      print(strStatus);
      print(strMessage);
      Navigator.pop(context);
      if (strStatus == 'Success') {
        Fluttertoast.showToast(
          msg: 'Trip Submitted',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
        Navigator.of(context).pop();
      } else {


        Fluttertoast.showToast(
          msg: resData['message'],
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
      }
    }
    on DioError catch (e) {
      Navigator.pop(context);
      print(e.message);
    }

  }
  Future<void> cancelItem() async {


    showDialog(
        context: context,
        builder: (BuildContext context) {
          return Center(
            child: CircularProgressIndicator(
              backgroundColor: Colors.grey,
              valueColor: AlwaysStoppedAnimation(appColor),
              strokeWidth: 3,
            ),
          );
        });

    APIService service=APIService();
    String forname='Delivery Trip';
    Response response= await service.cancelDocument(strToken, strUserID,forname,itemListModel?.data?.response?[itemNumber].name??"");
    try{
      var resData = response.data['data'];
      print(resData);
      var strStatus = resData['status'];
      var strMessage = resData['message'];
      print(strStatus);
      print(strMessage);
      Navigator.pop(context);
      if (strStatus == 'Success') {
        Fluttertoast.showToast(
          msg: 'Trip Cancelled',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
        Navigator.of(context).pop();
      } else {


        Fluttertoast.showToast(
          msg: resData['message'],
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
      }
    }
    on DioError catch (e) {
      Navigator.pop(context);
      print(e.message);
    }

  }
  Future<void> ammendItem() async {


    showDialog(
        context: context,
        builder: (BuildContext context) {
          return Center(
            child: CircularProgressIndicator(
              backgroundColor: Colors.grey,
              valueColor: AlwaysStoppedAnimation(appColor),
              strokeWidth: 3,
            ),
          );
        });

    var   bodyCreate =  {

      "sid": strToken,
      "user_id": strUserID,
      "data": {
        "company": "QSS Mobile App",
        "company": "QSS Mobile App",
        "driver": initialDriver,
        "vehicle": initialVehicle,
        "departure_time": fromDate,
        "delivery_stops":itemData

      }

    };


    print(BaseURL.createDeliveryNote);
    print(bodyCreate.toString());

    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.createDeliveryNote,
        data:jsonEncode(bodyCreate),
        options: Options(
          followRedirects: false,
          validateStatus: (status) {
            return status! < 500;
          },
        )
    );
    try{

      Navigator.pop(context);
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        Fluttertoast.showToast(
          msg: 'Trip Created',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
        Navigator.of(context).pop();
      } else {
        Fluttertoast.showToast(
          msg: resData['message'],
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
      }
    }
    on DioError catch (e) {
      print(e.response?.data);
      print(e.response?.headers);
    }

  }



  @override
  Widget build(BuildContext context) {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: []);
    return Scaffold(
      body: Scaffold(
          appBar: AppBar(
            toolbarHeight: 60,
            elevation: 0,
            centerTitle: true,
            backgroundColor: kBlackColor,
            leading: InkWell(
                customBorder: new CircleBorder(),
                onTap: () {
                  Navigator.of(context).pop();
                },
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Image.asset(
                    'assets/images/back_icon.png',
                    color: Colors.white,
                    height: 15.0,
                    width: 10.0,
                  ),
                )),
            title: Text(
              'Delivery Trip',
              style: TextStyle(
                  fontSize: 20,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Roboto'),
            ),
          ),
          body: Stack(
            children: <Widget>[
              Padding(
                padding: EdgeInsets.only(top: 0),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(
                            top: 20.0, left: 20.0, right: 20.0, bottom: 20.0),
                        child: Column(children: [
                          Container(
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius:
                                BorderRadius.all(Radius.circular(3))),
                            margin: EdgeInsets.symmetric(horizontal: 0),
                            child: DropdownSearch<String>(
                              items: driverListId,
                              popupProps: PopupProps.menu(
                                showSearchBox: true,
                              ),
                              dropdownButtonProps: DropdownButtonProps(
                                color: Colors.black,
                              ),
                              dropdownDecoratorProps: DropDownDecoratorProps(
                                textAlignVertical: TextAlignVertical.center,
                              ),
                              onChanged: (value) {
                                setState(() {
                                  driverId = value.toString();

                                  for(int i=0;i<driverListId.length;i++){
                                    if(driverId==driverListId[i]){
                                      initialDriver=driverListName[i];
                                    }
                                  }

                                  print(initialDriver);
                                  print(driverId);

                                  setState(() {
                                    driverName.text=initialDriver;
                                  });

                                });
                              },
                              selectedItem: driverId,
                            ),
                          ),
                          SizedBox(height: 10),
                          Container(
                            height: 50,
                            child: TextField(
                              controller: driverName,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: kBlackColor)),
                                  labelText: 'Name'),
                            ),
                          ),

                          SizedBox(height: 10),
                          Container(
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius:
                                BorderRadius.all(Radius.circular(3))),
                            margin: EdgeInsets.symmetric(horizontal: 0),
                            child: DropdownSearch<String>(
                              items: vehicleListName,
                              popupProps: PopupProps.menu(
                                showSearchBox: true,
                              ),
                              dropdownButtonProps: DropdownButtonProps(
                                color: Colors.black,
                              ),
                              dropdownDecoratorProps: DropDownDecoratorProps(
                                textAlignVertical: TextAlignVertical.center,
                              ),
                              onChanged: (value) {
                                setState(() {
                                  initialVehicle = value.toString();
                                });
                              },
                              selectedItem: initialVehicle,
                            ),
                          ),
                          SizedBox(height: 10),


                        /*  Container(
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius:
                                BorderRadius.all(Radius.circular(3))),
                            margin: EdgeInsets.symmetric(horizontal: 0),
                            child: DropdownSearch<String>(
                              items: addressListName,
                              popupProps: PopupProps.menu(
                                showSearchBox: true,
                              ),
                              dropdownButtonProps: DropdownButtonProps(
                                color: Colors.black,
                              ),
                              dropdownDecoratorProps: DropDownDecoratorProps(
                                textAlignVertical: TextAlignVertical.center,
                              ),
                              onChanged: (value) {
                                setState(() {
                                  initialAddress = value.toString();
                                });
                              },
                              selectedItem: initialAddress,
                            ),
                          ),
                          SizedBox(height: 10),*/

                          GestureDetector(
                            onTap: () {
                              _selectDate(context, 1);
                            },
                            child: Padding(
                              padding: EdgeInsets.only(right: 0),
                              child: Container(
                                height: 50,
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    border: Border.all(color: Colors.black38),
                                    borderRadius:
                                    BorderRadius.all(Radius.circular(3))),
                                margin: EdgeInsets.symmetric(horizontal: 0),
                                child: TextField(
                                  enabled: false,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.black,
                                    fontFamily: 'OpenSans',
                                    fontWeight: FontWeight.w700,
                                  ),
                                  decoration: InputDecoration(
                                      prefixIcon: Icon(Icons.date_range,
                                          color: kBlackColor),
                                      border: OutlineInputBorder(
                                          borderSide:
                                          BorderSide(color: appColor)),
                                      labelText: fromDate),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20.0),



                          Card(
                            elevation: 1,
                            //color: Colors.greenAccent[100],
                            child: SizedBox(
                              width: MediaQuery.of(context).size.width,
                              // height: 500,
                              child: Padding(
                                padding: const EdgeInsets.all(10.0),
                                child: Column(
                                  children: [
                                    //SizedBox
                                    const Align(
                                      alignment: Alignment.topLeft,
                                      child: Text(
                                        'Delivery Stops',
                                        style: TextStyle(
                                          fontSize: 20,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                        ), //Textstyle
                                      ),
                                    ), //Text
                                    const SizedBox(
                                      height: 10,
                                    ), //SizedBox
                                    SingleChildScrollView(
                                        scrollDirection: Axis.horizontal,
                                        child: DataTable(
                                            showCheckboxColumn: false,
                                            sortAscending: true,
                                            border: const TableBorder(
                                              top: BorderSide(
                                                  width: 1, color: Colors.grey),
                                              left: BorderSide(
                                                  width: 1, color: Colors.grey),
                                              right: BorderSide(
                                                  width: 1, color: Colors.grey),
                                              bottom: BorderSide(
                                                  width: 1, color: Colors.grey),
                                              verticalInside: BorderSide(
                                                  width: 1, color: Colors.grey),
                                            ),
                                            columns: [
                                              DataColumn(
                                                label: Text('No'),
                                              ),
                                              DataColumn(
                                                label: Text('Customer'),
                                              ),
                                              DataColumn(
                                                label: Text('Address Name'),
                                              ),
                                              DataColumn(
                                                label: Container(
                                                  child: Text('Lock'),
                                                ),
                                              ),

                                              DataColumn(
                                                label:
                                                    Text('Estimated Arrival'),
                                              ),
                                              DataColumn(
                                                label: IconButton(
                                                  iconSize: 20,
                                                  icon: const Icon(
                                                    Icons.settings,
                                                    color: Colors.black26,
                                                  ),
                                                  onPressed: () {
                                                    // ...
                                                  },
                                                ),
                                              ),
                                            ],
                                            rows: _rowList)), //Text
                                    const SizedBox(
                                      height: 10,
                                    ),

                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: EdgeInsets.only(top: 30),
                                          child: Container(
                                            // Your Button
                                            height: 40,
                                            width: 100,
                                            child: ElevatedButton(
                                              child: const Text(
                                                'Add',
                                                style: TextStyle(
                                                  fontSize: 15,
                                                  color: Colors.white,
                                                  fontFamily: 'OpenSans',
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                              style: ElevatedButton.styleFrom(
                                                // primary: Colors.purple,
                                                primary: Colors.grey,
                                                shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            25)),
                                              ),
                                              onPressed: () {
                                                setState(() {
                                                  _addRow();
                                                });
                                              },
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: 20,
                                        ),
                                        Padding(
                                          padding: EdgeInsets.only(top: 30),
                                          child: Container(
                                            // Your Button
                                            height: 40,
                                            width: 110,
                                            child: ElevatedButton(
                                              child: const Text(
                                                'Remove',
                                                style: TextStyle(
                                                  fontSize: 15,
                                                  color: Colors.white,
                                                  fontFamily: 'OpenSans',
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                              style: ElevatedButton.styleFrom(
                                                // primary: Colors.purple,
                                                primary: Colors.grey,
                                                shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            25)),
                                              ),
                                              onPressed: () {
                                                setState(() {
                                                  _rowList.removeLast();
                                                  itemData.removeLast();
                                                });
                                              },
                                            ),
                                          ),
                                        ),
                                      ],
                                    ) //SizedBox
                                  ],
                                ), //Column
                              ), //Padding
                            ), //SizedBox
                          ),
                          const SizedBox(height: 20.0),
                          Visibility(
                            visible: strCreateStatus,
                            child: Padding(
                              padding: EdgeInsets.only(top: 30),
                              child: Container(
                                // Your Button
                                width: double.infinity,
                                height: 45,
                                child: ElevatedButton(
                                  child: const Text(
                                    'Save',
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.white,
                                      fontFamily: 'OpenSans',
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  style: ElevatedButton.styleFrom(
                                    // primary: Colors.purple,
                                    primary: kBlackColor,
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                        BorderRadius.circular(25)),
                                  ),
                                  onPressed: () {
                                    createItem();
                                  },
                                ),
                              ),
                            ),
                          ),
                          Visibility(
                            visible: strEditStatus,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(top: 30),
                                  child: Container(
                                    // Your Button
                                    height: 40,
                                    width: double.infinity,
                                    child: ElevatedButton(
                                      child: const Text(
                                        'Update',
                                        style: TextStyle(
                                          fontSize: 15,
                                          color: Colors.white,
                                          fontFamily: 'OpenSans',
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      style: ElevatedButton.styleFrom(
                                        // primary: Colors.purple,
                                        primary: appColor,
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                            BorderRadius.circular(10)),
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          //  updateItem();
                                        });
                                      },
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: 20,
                                ),
                                Padding(
                                  padding: EdgeInsets.only(top: 30),
                                  child: Container(
                                    // Your Button
                                    height: 40,
                                    width: double.infinity,
                                    child: ElevatedButton(
                                      child: const Text(
                                        'Delete',
                                        style: TextStyle(
                                          fontSize: 15,
                                          color: Colors.white,
                                          fontFamily: 'OpenSans',
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      style: ElevatedButton.styleFrom(
                                        // primary: Colors.purple,
                                        primary: Colors.grey,
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                            BorderRadius.circular(10)),
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          deleteItem();
                                        });
                                      },
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Visibility(
                            visible: strSubmitStatus,
                            child: Padding(
                              padding: EdgeInsets.only(top: 30),
                              child: Container(
                                // Your Button
                                width: double.infinity,
                                height: 45,
                                child: ElevatedButton(
                                  child: const Text(
                                    'Submit',
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.white,
                                      fontFamily: 'OpenSans',
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  style: ElevatedButton.styleFrom(
                                    // primary: Colors.purple,
                                    primary: kBlackColor,
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                        BorderRadius.circular(25)),
                                  ),
                                  onPressed: () {
                                    submitItem();
                                  },
                                ),
                              ),
                            ),
                          ),
                          Visibility(
                            visible: strCancelStatus,
                            child: Padding(
                              padding: EdgeInsets.only(top: 30),
                              child: Container(
                                // Your Button
                                width: double.infinity,
                                height: 45,
                                child: ElevatedButton(
                                  child: const Text(
                                    'Cancel',
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.white,
                                      fontFamily: 'OpenSans',
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  style: ElevatedButton.styleFrom(
                                    // primary: Colors.purple,
                                    primary: kBlackColor,
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                        BorderRadius.circular(25)),
                                  ),
                                  onPressed: () {
                                    cancelItem();
                                  },
                                ),
                              ),
                            ),
                          ),
                          Visibility(
                            visible: strAmmendStatus,
                            child: Padding(
                              padding: EdgeInsets.only(top: 30),
                              child: Container(
                                // Your Button
                                width: double.infinity,
                                height: 45,
                                child: ElevatedButton(
                                  child: const Text(
                                    'Ammend',
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.white,
                                      fontFamily: 'OpenSans',
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  style: ElevatedButton.styleFrom(
                                    // primary: Colors.purple,
                                    primary: kBlackColor,
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                        BorderRadius.circular(25)),
                                  ),
                                  onPressed: () {
                                    //  ammendItem();
                                    createItem();
                                  },
                                ),
                              ),
                            ),
                          ),
                        ]),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          )),
    );
  }

 /* Dialog driverPopup = Dialog(
    child: Container(
      width: 360.0,
      height: 350.0,
      color: Colors.white,
      child: Column(
        children: <Widget>[
          Container(
            width: 360.0,
            height: 50,
            color: Colors.white,
            child: Center(
              child: Text(
                'Driver',
                style: TextStyle(color: Colors.black, fontSize: 20.0),
              ),
            ),
          ),
          Divider(
            height: 1,
            color: Colors.grey,
          ),
          const SizedBox(height: 20.0),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Container(
              height: 50,
              child: TextField(
                decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderSide: BorderSide(color: kBlackColor)),
                    labelText: ' Full Name'),
              ),
            ),
          ),
          SizedBox(width: 10),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Container(
              height: 50,
              child: TextField(
                decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderSide: BorderSide(color: kBlackColor)),
                    labelText: 'Transporter'),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: 40, left: 10, right: 10),
            child: Container(
              // Your Button
              width: double.infinity,
              height: 40,
              child: ElevatedButton(
                child: const Text(
                  'Save',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                    fontFamily: 'OpenSans',
                    fontWeight: FontWeight.w600,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  // primary: Colors.purple,
                  primary: kBlackColor,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25)),
                ),
                onPressed: () {},
              ),
            ),
          ),
        ],
      ),
    ),
  );
  Dialog vehiclePopup = Dialog(
    child: Container(
      width: 360.0,
      height: 480.0,
      color: Colors.white,
      child: Column(
        children: <Widget>[
          Container(
            width: 360.0,
            height: 50,
            color: Colors.white,
            child: Center(
              child: Text(
                'Vehicle',
                style: TextStyle(color: Colors.black, fontSize: 20.0),
              ),
            ),
          ),
          Divider(
            height: 1,
            color: Colors.grey,
          ),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Container(
              height: 50,
              child: TextField(
                decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderSide: BorderSide(color: kBlackColor)),
                    labelText: 'License Plate'),
              ),
            ),
          ),
          SizedBox(width: 10),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Container(
              height: 50,
              child: TextField(
                decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderSide: BorderSide(color: kBlackColor)),
                    labelText: 'Make'),
              ),
            ),
          ),
          SizedBox(width: 10),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Container(
              height: 50,
              child: TextField(
                decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderSide: BorderSide(color: kBlackColor)),
                    labelText: 'Model'),
              ),
            ),
          ),
          SizedBox(width: 10),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Container(
              height: 50,
              child: TextField(
                decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderSide: BorderSide(color: kBlackColor)),
                    labelText: 'Odometer Value (Last)'),
              ),
            ),
          ),
          SizedBox(width: 10),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Container(
              height: 50,
              child: TextField(
                decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderSide: BorderSide(color: kBlackColor)),
                    labelText: 'Fuel UOM'),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: 20, left: 10, right: 10),
            child: Container(
              // Your Button
              width: double.infinity,
              height: 40,
              child: ElevatedButton(
                child: const Text(
                  'Save',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                    fontFamily: 'OpenSans',
                    fontWeight: FontWeight.w600,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  // primary: Colors.purple,
                  primary: kBlackColor,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25)),
                ),
                onPressed: () {},
              ),
            ),
          ),
        ],
      ),
    ),
  );
  Dialog addressPopup = Dialog(
    child: Container(
      width: 360.0,
      height: 480.0,
      color: Colors.white,
      child: Column(
        children: <Widget>[
          Container(
            width: 360.0,
            height: 50,
            color: Colors.white,
            child: Center(
              child: Text(
                'Address',
                style: TextStyle(color: Colors.black, fontSize: 20.0),
              ),
            ),
          ),
          Divider(
            height: 1,
            color: Colors.grey,
          ),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Container(
              height: 50,
              child: TextField(
                decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderSide: BorderSide(color: kBlackColor)),
                    labelText: 'Address Title'),
              ),
            ),
          ),
          SizedBox(width: 10),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Container(
              height: 50,
              child: TextField(
                decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderSide: BorderSide(color: kBlackColor)),
                    labelText: 'Address Line 1'),
              ),
            ),
          ),
          SizedBox(width: 10),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Container(
              height: 50,
              child: TextField(
                decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderSide: BorderSide(color: kBlackColor)),
                    labelText: 'City/Town'),
              ),
            ),
          ),
          SizedBox(width: 10),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Container(
              height: 50,
              child: TextField(
                decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderSide: BorderSide(color: kBlackColor)),
                    labelText: 'Country'),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: 20, left: 10, right: 10),
            child: Container(
              // Your Button
              width: double.infinity,
              height: 40,
              child: ElevatedButton(
                child: const Text(
                  'Save',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                    fontFamily: 'OpenSans',
                    fontWeight: FontWeight.w600,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  // primary: Colors.purple,
                  primary: kBlackColor,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25)),
                ),
                onPressed: () {},
              ),
            ),
          ),
        ],
      ),
    ),
  );*/
}
