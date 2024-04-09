import 'dart:convert';

import 'package:date_format/date_format.dart';
import 'package:dio/dio.dart';

import 'package:dropdown_search/dropdown_search.dart';
import 'package:erp_next_app/helpers/APIService.dart';
import 'package:erp_next_app/screens/Items%20And%20Pricing/models/ItemGroupModel.dart';
import 'package:erp_next_app/screens/Stock%20Request/AddAdditionalCost.dart';
import 'package:erp_next_app/screens/Stock%20Request/AddItemMaterial.dart';
import 'package:erp_next_app/screens/Stock%20Request/AddPickListItem.dart';
import 'package:erp_next_app/screens/Stock%20Request/AddStockEntryMaterial.dart';
import 'package:erp_next_app/screens/Stock%20Request/Models/PickListAddItemsModel.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../helpers/constant.dart';
import '../../services/BaseURL.dart';
import './Models/PickListModel.dart';

class CreatePickList extends StatefulWidget {
   final PickListModel? itemListModel;
    final int? index;

  const CreatePickList(
      {Key? key, @required this.itemListModel, @required this.index})
      : super(key: key);

  @override
  _CreatePickList createState() => _CreatePickList(this.itemListModel,this.index);
}

class _CreatePickList extends State<CreatePickList> {
  PickListModel? itemListModel;
  PickListAddItemsModel? getitemListModel;
  int? index;
  _CreatePickList(this.itemListModel,this.index);
  


  String initialUnit = 'Purpose';
  String unitId = '99';



  bool checkTerms = false;
  bool _isLoading = true;

  String strLoginId = "";
  String strLoginUserType = "";

  var unitListName = [
    'Purpose',
    'Material Transfer For Manufacture',
    'Material Transfer',
    'Delivery',

  ];

  var unitListId = [
    '99',
    '98',
    '97',
    '96',

  ];




  ItemGroupModel? itemGroupModel;
  String initialValue = 'Parent Warehouse';
  String userTypeId = '99';
  var itemListName = [
    'Parent Warehouse',
  ];

  var itemListId = [
    '99',
  ];
  Future<void> getWarehouse() async {

    Dio dio = Dio();
    Response response = await dio.get(
      // BaseURL.getItemGroup+'Type=Role&PartyId='+strLoginId,
      BaseURL.getWarehouse+'sid='+strToken+'&filters={ "is_group":1, "company": "QSS Mobile App"}',
    );
    try{
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        itemGroupModel = ItemGroupModel.fromJson(response.data);
        setState(() {
          for(var i=0;i<itemGroupModel!.data!.response!.length;i++){
            itemListName.add(itemGroupModel?.data?.response?[i].label??'');
            itemListId.add(itemGroupModel?.data?.response?[i].value??'');

          }

        });
      } else {
      }
    }
    on DioError catch (e) {
      print(e.response?.data);
      print(e.response?.headers);
    }

  }

  late var parentWarehouse = TextEditingController(text: 'All Warehouses - QMA');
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

  List<DataRow> _rowList = [];
  List<Map<String, dynamic>> itemData = [];


  void _addRow() {
    itemData.add({
      "item_code": "",
      "item_name": "",
      "qty": "",
      "warehouse": "",
      "stock_qty": "",
      "picked_qty": "",
      "uom": "",
      "stock_uom": "",
      "conversion_factor": "",
    });
    _rowList.clear();
    setState(() {
      for (int i = 0; i < itemData.length; i++) {
        _rowList.add(DataRow(cells: <DataCell>[
          DataCell(Center(child: Text(i.toString()))), //s sno
          DataCell(Center(child: Text(itemData[i]['item_code']))),
          DataCell(Center(child: Text(itemData[i]['warehouse']))),
          DataCell(Center(child: Text(itemData[i]['qty']))),
          DataCell(Center(child: Text(itemData[i]['stock_qty']))),
          DataCell(Center(child: Text(itemData[i]['picked_qty']))),

          DataCell(showEditIcon: true, onTap: () async {
            SharedPreferences prefs = await SharedPreferences.getInstance();
            prefs.setBool('editAddOn', false);
            prefs.setBool('createAddOn', true);

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    AddPickListItem(itemData: itemData, index: i),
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
          DataCell(Center(child: Text(itemData[i]['item_code']))),
          DataCell(Center(child: Text(itemData[i]['warehouse']))),
          DataCell(Center(child: Text(itemData[i]['qty']))),
          DataCell(Center(child: Text(itemData[i]['stock_qty']))),
          DataCell(Center(child: Text(itemData[i]['picked_qty']))),
          DataCell(showEditIcon: true, onTap: () async {
            SharedPreferences prefs = await SharedPreferences.getInstance();
            prefs.setBool('editAddOn', true);
            prefs.setBool('createAddOn', false);

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    AddPickListItem(itemData: itemData, index: i),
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

    if (strEditStatus == true) {
      itemNumber = index?.toInt() ?? 0;
      initialUnit = itemListModel?.data?.response?[itemNumber].purpose ?? "";
      //parentWarehouse.text = itemListModel?.data?.response?[itemNumber].parentWarehouse ?? "";
      initialValue= itemListModel?.data?.response?[itemNumber].parentWarehouse ?? "";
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


    getWarehouse();
    setState(() {

    });
  }

  Future<void> getItemId() async {

    APIService service=APIService();
    String forname='Pick List';
    Response response= await service.getDataItem(strToken, strUserID,forname,itemListModel?.data?.response?[itemNumber].name??'');
    try {
      getitemListModel = PickListAddItemsModel.fromJson(response.data);
      //Navigator.pop(context);
      setState(() {
        //  print(response.data);
        print('Check Length');
        print(getitemListModel?.data?.response?.locations?.length);
        if(getitemListModel?.data?.response?.locations?.length!=0&&getitemListModel?.data?.response?.locations?.length!=null){
          _isLoading = false;
          int num=getitemListModel?.data?.response?.locations?.length??0;

          for(int i=0;i<num;i++){


            itemData.add({
              // "name": getitemListModel?.data?.response?.items?[i].name??'',
              "item_code": getitemListModel?.data?.response?.locations?[i].itemCode??'',
              "item_name": getitemListModel?.data?.response?.locations?[i].itemName??'',
              "qty": getitemListModel?.data?.response?.locations?[i].qty.toString()??'',
              "warehouse": getitemListModel?.data?.response?.locations?[i].warehouse??'',
              "stock_qty": getitemListModel?.data?.response?.locations?[i].stockQty.toString()??'',
              "picked_qty":getitemListModel?.data?.response?.locations?[i].pickedQty.toString()??'',
              "uom": getitemListModel?.data?.response?.locations?[i].uom??'',
              "stock_uom": getitemListModel?.data?.response?.locations?[i].stockUom.toString()??'',
              //"conversion_factor": getitemListModel?.data?.response?.items?[i].conversionFactor??''
              "conversion_factor": 0
            });
          }

          _rowList.clear();
          setState(() {
            for (int i = 0; i < itemData.length; i++) {
              _rowList.add(DataRow(cells: <DataCell>[
                DataCell(Center(child: Text(i.toString()))), //s sno
                DataCell(Center(child: Text(itemData[i]['item_code']))),
                DataCell(Center(child: Text(itemData[i]['warehouse']))),
                DataCell(Center(child: Text(itemData[i]['qty']))),
                DataCell(Center(child: Text(itemData[i]['stock_qty']))),
                DataCell(Center(child: Text(itemData[i]['picked_qty']))),
                DataCell(showEditIcon: true, onTap: () async {
                  SharedPreferences prefs = await SharedPreferences.getInstance();
                  prefs.setBool('editAddOn', true);
                  prefs.setBool('createAddOn', false);

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          AddPickListItem(itemData: itemData, index: i),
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
        "purpose": initialUnit,
        //"parent_warehouse": parentWarehouse.text,
        "parent_warehouse": initialValue,
        "locations":itemData
        /*"locations": [
          {
            "item_code": "60",
            "item_name": "Device",
            "warehouse": "All Warehouses - QMA",
            "qty": 1.0,
            "stock_qty": 1.0,
            "picked_qty": 1.0,
            "uom": "Nos",
            "conversion_factor": 1.0,
            "stock_uom": "Nos"
          }
        ]*/
      }
    };

    print(BaseURL.createPickList);
    print(bodyCreate.toString());

    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.createPickList,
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
          msg: 'Pick List Created',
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

    print(BaseURL.updatePickList);

    var body =  {
      "sid": strToken,
      "user_id":strUserID,
      "data":{

        "name": itemListModel?.data?.response?[itemNumber].name ?? "",
        "company": "QSS Mobile App",
        "purpose": initialUnit,
        //"parent_warehouse": parentWarehouse.text,
        "parent_warehouse": initialValue,
        "locations":itemData

      }

    };
    print(body);

    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.updatePickList,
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
          msg: 'Receipt Updated',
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
    String forname='Pick List';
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
          msg: 'Receipt Deleted',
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
    String forname='Pick List';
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
          msg: 'Request Submitted',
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
    String forname='Pick List';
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
          msg: 'Request Cancelled',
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
      "data":{
        "company": "QSS Mobile App",
        "purpose": initialUnit,
        //"parent_warehouse": parentWarehouse.text,
        "parent_warehouse": initialValue,
        "locations":itemData
        //  "taxes":itemDataCost,

      }

    };


    print(BaseURL.createPickList);
    print(bodyCreate.toString());

    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.createPickList,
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
          msg: 'Pick List Created',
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
              'Pick List',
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
                              items: unitListName,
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
                                  initialUnit = value.toString();
                                });
                              },
                              selectedItem: initialUnit,
                            ),
                          ),
                          const SizedBox(height: 20.0),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,

                            children: [
                              Expanded(
                                child:  Container(
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius:
                                      BorderRadius.all(Radius.circular(3))),
                                  margin: EdgeInsets.symmetric(horizontal: 0),
                                  child: DropdownSearch<String>(
                                    items: itemListName,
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
                                        initialValue = value.toString();

                                      });
                                    },
                                    selectedItem: initialValue,
                                  ),
                                ),
                              ),
                              // Expanded(
                              //   child: Container(
                              //     height: 50,
                              //     child: TextField(
                              //       controller: parentWarehouse,
                              //       decoration: InputDecoration(
                              //           border: OutlineInputBorder(
                              //               borderSide: BorderSide(color: kBlackColor)
                              //           ),
                              //           labelText: 'Parent Warehouse'),
                              //     ),
                              //   ),
                              // ),
                              // SizedBox(width: 10),
                              // Expanded(
                              //   child: Container(
                              //     height: 50,
                              //     child: TextField(
                              //       decoration: InputDecoration(
                              //           border: OutlineInputBorder(
                              //               borderSide: BorderSide(color: kBlackColor)
                              //           ),
                              //           labelText: 'Work Order'),
                              //     ),
                              //   ),
                              // ),

                            ],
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
                                        'Item Location',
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
                                              top:  BorderSide(width: 1,color: Colors.grey),
                                              left:  BorderSide(width: 1,color: Colors.grey),
                                              right:  BorderSide(width: 1,color: Colors.grey),
                                              bottom:  BorderSide(width: 1,color: Colors.grey),
                                              verticalInside:  BorderSide(width: 1,color: Colors.grey),

                                            ),
                                            columns: [
                                              DataColumn(
                                                label: Text('No'),
                                              ),
                                              DataColumn(
                                                label: Text('Item'),
                                              ),

                                              DataColumn(
                                                label: Text('Warehouse'),
                                              ),
                                              DataColumn(
                                                label: Container(
                                                  child: Text('QTY'),
                                                ),
                                              ),
                                              DataColumn(
                                                label: Text('Stock Qty'),
                                              ),
                                              DataColumn(
                                                label: Text('Picked Qty'),
                                              ),

                                              DataColumn(
                                                label: IconButton(
                                                  iconSize: 20,
                                                  icon: const Icon(Icons.settings,color: Colors.black26,),
                                                  onPressed: () {
                                                    // ...
                                                  },
                                                ),
                                              ),
                                            ],
                                            rows: _rowList)
                                    ),//Text
                                    const SizedBox(
                                      height: 10,
                                    ),

                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.start,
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
                                                    borderRadius: BorderRadius.circular(25)),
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
                                                    borderRadius: BorderRadius.circular(25)),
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
                                    )//SizedBox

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
                                            updateItem();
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
}
