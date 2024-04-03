import 'dart:convert';

import 'package:date_format/date_format.dart';
import 'package:dio/dio.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:erp_next_app/screens/Stock%20Request/AddAdditionalCost.dart';
import 'package:erp_next_app/screens/Stock%20Request/AddDeliveryNoteCharges.dart';
import 'package:erp_next_app/screens/Stock%20Request/AddDeliveryNoteItem.dart';
import 'package:erp_next_app/screens/Stock%20Request/AddItemMaterial.dart';
import 'package:erp_next_app/screens/Stock%20Request/AddPickListItem.dart';
import 'package:erp_next_app/screens/Stock%20Request/AddStockEntryMaterial.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../helpers/APIService.dart';
import '../../helpers/constant.dart';
import '../../services/BaseURL.dart';
import '../Accounts/models/CurrencyDropdownListModel.dart';
import '../Accounts/models/PriceListDropdownModel.dart';
import '../Accounts/models/PurchaseOrderItemDetailModel.dart';
import '../Items And Pricing/models/ItemGroupModel.dart';
import 'Models/DeliveryNoteModal.dart';

class CreateDeliveryNote extends StatefulWidget {
  final DeliveryNoteModal? itemListModel;
  final int? index;

  const CreateDeliveryNote(
      {Key? key, @required this.itemListModel, @required this.index})
      : super(key: key);

  @override
  _CreateDeliveryNote createState() =>
      _CreateDeliveryNote(this.itemListModel, this.index);
}

class _CreateDeliveryNote extends State<CreateDeliveryNote> {
  DeliveryNoteModal? itemListModel;
  int? index;

  _CreateDeliveryNote(this.itemListModel, this.index);

  bool checkTerms = false;
  bool _isLoading = true;

  String strLoginId = "";
  String strLoginUserType = "";

  DateTime selectedDate = DateTime.now();
  var transactionDate;
  String fromDate = 'Required By';
  ItemGroupModel? itemGroupModel;
  PurchaseOrderItemDetailModel? getitemListModel;

  List<DataRow> _rowList = [];
  List<Map<String, dynamic>> itemData = [];

  List<DataRow> _rowListCost = [];
  List<Map<String, dynamic>> itemDataCost = [];
  String currencyvalue = 'Currency';
  String currencyId = '99';
  var currencyListName = ['Currency'];
  var currencyListId = ['99'];
  String pricevalue = 'Price List';
  String priceId = '99';


  var priceListName = ['Price List'];

  var priceListId = ['99'];
  CurrencyDropdownListModel? currencyDropdownListModel;
  PriceListDropdownModel? priceListDropdownModel;
  void _addRow() {
    itemData.add({
      "name": "",
      "item_code": "",
      "item_name": "",
      "description": "",
      "qty": "",
      "stock_uom": "",
      "uom": "",
      "conversion_factor": "",
      "amount": "",
      "rate": "",
      "base_rate": "",
    });
    _rowList.clear();
    setState(() {
      for (int i = 0; i < itemData.length; i++) {
        _rowList.add(DataRow(cells: <DataCell>[
          DataCell(Center(child: Text(i.toString()))), //s sno
          DataCell(Center(child: Text(itemData[i]['item_code']))),
          DataCell(Center(child: Text(itemData[i]['qty']))),
          DataCell(Center(child: Text(itemData[i]['uom']))),
          DataCell(Center(child: Text(itemData[i]['rate']))),
          DataCell(Center(child: Text(itemData[i]['amount']))),
          DataCell(showEditIcon: true, onTap: () async {
            SharedPreferences prefs = await SharedPreferences.getInstance();
            prefs.setBool('editAddOn', false);
            prefs.setBool('createAddOn', true);

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    AddDeliveryNoteItem(itemData: itemData, index: i),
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
          DataCell(Center(child: Text(itemData[i]['qty']))),
          DataCell(Center(child: Text(itemData[i]['uom']))),
          DataCell(Center(child: Text(itemData[i]['rate']))),
          DataCell(Center(child: Text(itemData[i]['amount']))),
          DataCell(showEditIcon: true, onTap: () async {
            SharedPreferences prefs = await SharedPreferences.getInstance();
            prefs.setBool('editAddOn', true);
            prefs.setBool('createAddOn', false);

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    AddDeliveryNoteItem(itemData: itemData, index: i),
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

  updateCostList(int position) {
    print(itemDataCost);

    setState(() {
      _rowListCost.clear();
      for (int i = 0; i < itemDataCost.length; i++) {
        _rowListCost.add(DataRow(cells: <DataCell>[
          DataCell(Center(child: Text(i.toString()))), //s sno
          DataCell(Center(child: Text(itemDataCost[i]['type']))),
          DataCell(Center(child: Text(itemDataCost[i]['account_head']))),
          DataCell(Center(child: Text(itemDataCost[i]['rate']))),
          DataCell(Center(child: Text(itemDataCost[i]['amount']))),
          DataCell(Center(child: Text(itemDataCost[i]['total']))),
          DataCell(showEditIcon: true, onTap: () async {

            SharedPreferences prefs = await SharedPreferences.getInstance();
            prefs.setBool('editAddOn', true);
            prefs.setBool('createAddOn', false);
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    AddDeliveryNoteCharges(itemDataCost: itemDataCost, index: i),
              ),
            ).then((value) {
              setState(() {
                updateCostList(i);
              });
            });
          }, Center(child: Text('Edit'))),
        ]));
      }
    });
  }

  void _addRowAddional() {
    itemDataCost.add({
      "name": "",
      "sales_person": "",
      "account_currency": "",
      "type": "",
      "account_head": "",
      "description": "",
      "amount": "",
      "rate": "",
      "total": "",
    });
    _rowListCost.clear();
    setState(() {
      for (int i = 0; i < itemDataCost.length; i++) {
        _rowListCost.add(DataRow(cells: <DataCell>[
          DataCell(Center(child: Text(i.toString()))), //s sno
          DataCell(Center(child: Text(itemDataCost[i]['type']))),
          DataCell(Center(child: Text(itemDataCost[i]['account_head']))),
          DataCell(Center(child: Text(itemDataCost[i]['rate']))),
          DataCell(Center(child: Text(itemDataCost[i]['amount']))),
          DataCell(Center(child: Text(itemDataCost[i]['total']))),
          DataCell(showEditIcon: true, onTap: () async {

            SharedPreferences prefs = await SharedPreferences.getInstance();
            prefs.setBool('editAddOn', false);
            prefs.setBool('createAddOn', true);
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    AddDeliveryNoteCharges(itemDataCost: itemDataCost, index: i),
              ),
            ).then((value) {
              setState(() {
                updateCostList(i);
              });
            });
          }, Center(child: Text('Edit'))),
        ]));
      }
      print(_rowListCost.length);
    });
  }

  bool editAddItem = false;
  bool createAddItem = false;

  bool strEditStatus = false;
  bool strCreateStatus = false;
  bool strSubmitStatus = false;
  bool strCancelStatus = false;
  bool strAmmendStatus = false;
  bool strAdditionalCost = false;
  var itemNumber;
  String strToken = '';
  String strUserID = '';

  String initialItem = '99';
  String itemId = 'Customer';

  var itemCodeName = [
    '99',
  ];

  var itemCodeListId = [
    'Customer',
  ];
  late var cutomerName = TextEditingController();

  late var quantityController = TextEditingController();

  late var total = TextEditingController();

  Future<void> _selectDate(BuildContext context, int status) async {
    final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: selectedDate,
        firstDate: DateTime(2015, 8),
        lastDate: DateTime(2101));
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
        transactionDate = formatDate(selectedDate, [dd, '/', mm, '/', yyyy]);
        print(transactionDate.toString());
        fromDate = transactionDate.toString();
        /* if (status == 1) {
          fromDate = transactionDate.toString();
        } else {
          toDate = transactionDate.toString();
        }*/
      });
    }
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
    strSubmitStatus = prefs.getBool('submitStatus') ?? false;
    strCancelStatus = prefs.getBool('cancelStatus') ?? false;
    strAmmendStatus = prefs.getBool('ammendStatus') ?? false;

    if (strEditStatus == true) {
      itemNumber = index?.toInt() ?? 0;
      fromDate = itemListModel?.data?.response?[itemNumber].postingDate ?? "";
      itemId = itemListModel?.data?.response?[itemNumber].customer ?? "";
      cutomerName.text = itemListModel?.data?.response?[itemNumber].customer_name ?? "";
      currencyvalue = itemListModel?.data?.response?[itemNumber].currency ?? "";
      pricevalue = itemListModel?.data?.response?[itemNumber].sellingPriceList ?? "";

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

    getCustomer();
    getCurrency();
    getPriceListDropdown();

    setState(() {});
  }

  Future<void> getCurrency() async {
    print(BaseURL.getCurrencynew + 'sid=' + strToken);
    Dio dio = Dio();
    Response response = await dio.get(
      // BaseURL.getItemGroup+'Type=Role&PartyId='+strLoginId,
      BaseURL.getCurrencynew + 'sid=' + strToken,
    );
    try {
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        currencyDropdownListModel =
            CurrencyDropdownListModel.fromJson(response.data);
        setState(() {
          for (var i = 0;
          i < currencyDropdownListModel!.data!.response!.length;
          i++) {
            // unitListId.add(currencyDropdownListModel?.data?.response?[i].label ?? '');
            // unitListName.add(currencyDropdownListModel?.data?.response?[i].value ?? '');
            currencyListId
                .add(currencyDropdownListModel?.data?.response?[i].label ?? '');
            currencyListName
                .add(currencyDropdownListModel?.data?.response?[i].value ?? '');
          }
          _isLoading = false;
        });
      } else {
        setState(() {
          _isLoading = false;
        });
      }
    } on DioError catch (e) {
      print(e.response?.data);
      print(e.response?.headers);
    }
  }

  Future<void> getPriceListDropdown() async {
    print(BaseURL.getPriceListDropdown + 'sid=' + strToken);
    Dio dio = Dio();
    Response response = await dio.get(
      // BaseURL.getItemGroup+'Type=Role&PartyId='+strLoginId,
      BaseURL.getPriceListDropdown + 'sid=' + strToken,
    );
    try {
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        priceListDropdownModel = PriceListDropdownModel.fromJson(response.data);
        setState(() {
          for (var i = 0;
          i < priceListDropdownModel!.data!.response!.length;
          i++) {
            // unitListId.add(currencyDropdownListModel?.data?.response?[i].label ?? '');
            // unitListName.add(currencyDropdownListModel?.data?.response?[i].value ?? '');
            priceListId
                .add(priceListDropdownModel?.data?.response?[i].label ?? '');
            priceListName
                .add(priceListDropdownModel?.data?.response?[i].value ?? '');
          }
          _isLoading = false;
        });
      } else {
        setState(() {
          _isLoading = false;
        });
      }
    } on DioError catch (e) {
      print(e.response?.data);
      print(e.response?.headers);
    }
  }

  Future<void> getItemId() async {

    APIService service=APIService();
    String forname='Delivery Note';
    Response response= await service.getDataItem(strToken, strUserID,forname,itemListModel?.data?.response?[itemNumber].name??'');
    try {
      getitemListModel = PurchaseOrderItemDetailModel.fromJson(response.data);
      //Navigator.pop(context);
      setState(() {
        //  print(response.data);
        print('Check Length');
        print(getitemListModel?.data?.response?.items?.length);
        if(getitemListModel?.data?.response?.items?.length!=0&&getitemListModel?.data?.response?.items?.length!=null){
          _isLoading = false;
          int num=getitemListModel?.data?.response?.items?.length??0;

          for(int i=0;i<num;i++){






            itemData.add({

              "item_code": getitemListModel?.data?.response?.items?[i].itemCode??'',
              "item_name": getitemListModel?.data?.response?.items?[i].itemName??'',
              "conversionFactor": getitemListModel?.data?.response?.items?[i].conversionFactor.toString()??'',
              "qty": getitemListModel?.data?.response?.items?[i].qty??'',
              "uom": getitemListModel?.data?.response?.items?[i].uom??'',
              "rate": getitemListModel?.data?.response?.items?[i].rate.toString(),
              "amount": getitemListModel?.data?.response?.items?[i].amount.toString(),
              "description": getitemListModel?.data?.response?.items?[i].description,
              "stock_uom": getitemListModel?.data?.response?.items?[i].stockUom??'',
              "base_rate": getitemListModel?.data?.response?.items?[i].rate.toString()??'',

            });
          }

          _rowList.clear();
          setState(() {
            for (int i = 0; i < itemData.length; i++) {
              _rowList.add(DataRow(cells: <DataCell>[
                DataCell(Center(child: Text(i.toString()))), //s sno
                DataCell(Center(child: Text(itemData[i]['item_code']))),
                DataCell(Center(child: Text(itemData[i]['qty'].toString()))),
                DataCell(Center(child: Text(itemData[i]['uom']))),
                DataCell(Center(child: Text(itemData[i]['rate'].toString()))),
                DataCell(Center(child: Text(itemData[i]['amount'].toString()))),
                DataCell(showEditIcon: true, onTap: () async {
                  SharedPreferences prefs = await SharedPreferences.getInstance();
                  prefs.setBool('editAddOn', true);
                  prefs.setBool('createAddOn', false);

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          AddDeliveryNoteItem(itemData: itemData, index: i),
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


          int numCost=getitemListModel?.data?.response?.taxes?.length??0;


          for(int i=0;i<numCost;i++){

            itemDataCost.add({
              "type": getitemListModel?.data?.response?.taxes?[i].chargeType??'',
              "name": getitemListModel?.data?.response?.taxes?[i].name??'',
              "sales_person": "",
              "account_currency": "",
              "account_head": getitemListModel?.data?.response?.taxes?[i].accountHead??'',
              "description": getitemListModel?.data?.response?.taxes?[i].description??'',
              "rate": getitemListModel?.data?.response?.taxes?[i].rate??''.toString(),
              "amount": getitemListModel?.data?.response?.taxes?[i].taxAmount??''.toString(),
              "total": getitemListModel?.data?.response?.taxes?[i].total??''.toString(),


            });


          }

          _rowListCost.clear();
          setState(() {
            for (int i = 0; i < itemDataCost.length; i++) {
              _rowListCost.add(DataRow(cells: <DataCell>[
                DataCell(Center(child: Text(i.toString()))), //s sno
                DataCell(Center(child: Text(itemDataCost[i]['type']))),
                DataCell(Center(child: Text(itemDataCost[i]['account_head']))),
                DataCell(Center(child: Text(itemDataCost[i]['rate'].toString()))),
                DataCell(Center(child: Text(itemDataCost[i]['amount'].toString()))),
                DataCell(Center(child: Text(itemDataCost[i]['total'].toString()))),
                DataCell(showEditIcon: true, onTap: () async {

                  SharedPreferences prefs = await SharedPreferences.getInstance();
                  prefs.setBool('editAddOn', true);
                  prefs.setBool('createAddOn', false);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          AddDeliveryNoteCharges(itemDataCost: itemDataCost, index: i),
                    ),
                  ).then((value) {
                    setState(() {
                      updateCostList(i);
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

  Future<void> getCustomer() async {
    print(BaseURL.getCustomer + 'sid=' + strToken);
    Dio dio = Dio();
    Response response = await dio.get(
      // BaseURL.getItemGroup+'Type=Role&PartyId='+strLoginId,
      BaseURL.getCustomer + 'sid=' + strToken,
    );
    try {
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        itemGroupModel = ItemGroupModel.fromJson(response.data);
        setState(() {
          for (var i = 0; i < itemGroupModel!.data!.response!.length; i++) {
            itemCodeName.add(itemGroupModel?.data?.response?[i].label ?? '');
            itemCodeListId.add(itemGroupModel?.data?.response?[i].value ?? '');
          }
          _isLoading = false;
        });
      } else {
        setState(() {
          _isLoading = false;
        });
      }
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




    var bodyCreate =  {

      "sid": strToken,
      "user_id": strUserID,
      "data":{
        "naming_series": "MAT-DN-.YYYY.-",
        "customer": itemId,
        "company": "QSS Mobile App",
        "posting_date": fromDate,
        "posting_time": fromDate,
        "currency":currencyvalue ,
        "conversion_rate": "0",
        "selling_price_list": "Standard Selling",
        "price_list_currency": pricevalue,
        "plc_conversion_rate": 1.0,
        "status": "Draft",
        "items":itemData,
        "sales_team":itemDataCost,

        /*"additional_costs": [
          {
            "expense_account": "Direct Income - QMA",
            "description": "sdsad",
            "amount": 12.0

          }
        ]*/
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
          msg: 'Note Created',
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

    print(BaseURL.updateDeliveryNote);

    var body =  {
      "sid": strToken,
      "user_id":strUserID,
      "data": {
        "name": itemListModel?.data?.response?[itemNumber].name??"",
        "naming_series": "MAT-DN-.YYYY.-",
        "customer": itemId,
        "company": "QSS Mobile App",
        "posting_date": fromDate,
        "posting_time": fromDate,
        "currency":currencyvalue ,
        "conversion_rate": "0",
        "selling_price_list": "Standard Selling",
        "price_list_currency":pricevalue,
        "plc_conversion_rate": 1.0,
        "status": "Draft",
        "items":itemData,
        "sales_team":itemDataCost,
      }
    };
    print(body);

    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.updateDeliveryNote,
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
          msg: 'Note Updated',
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
    String forname='Delivery Note';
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
          msg: 'Note Deleted',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
        Navigator.of(context).pop();
      } else {


        Fluttertoast.showToast(
          msg: "Cannot Delete Because Note Is Linked",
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
    String forname='Delivery Note';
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
          msg: 'Note Submitted',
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
    String forname='Delivery Note';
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
          msg: 'Note Cancelled',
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




    var bodyCreate =  {

      "sid": strToken,
      "user_id": strUserID,
      "data":{
        //"stock_entry_type": initialValue,
        "posting_date": fromDate,
        "company": "QSS Mobile App",
        /*"items": [
          {
            "name": "",
            "item_code": "60",
            "s_warehouse": "Finished Goods - QMA",
            "t_warehouse": "Goods In Transit - QMA",
            "item_name": "Device",
            "qty": "12.0",
            "uom": "Nos"
          }
        ]*/
        "items":itemData,
        "sales_team":itemDataCost,

        /*"additional_costs": [
          {
            "expense_account": "Direct Income - QMA",
            "description": "sdsad",
            "amount": 12.0

          }
        ]*/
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
          msg: 'Note Created',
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
              'Delivery Note',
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
                              items: itemCodeListId,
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
                                  itemId = value.toString();
                                  for (int i = 0;
                                      i < itemCodeListId.length;
                                      i++) {
                                    if (itemId == itemCodeListId[i]) {
                                      initialItem = itemCodeName[i];
                                    }
                                  }

                                  print(initialItem);
                                  print(itemId);

                                  setState(() {
                                    cutomerName.text = initialItem;
                                  });
                                });
                              },
                              selectedItem: itemId,
                            ),
                          ),
                          const SizedBox(height: 20.0),
                          Container(
                            height: 50,
                            child: TextField(
                              readOnly: true,
                              controller: cutomerName,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide:
                                          BorderSide(color: kBlackColor)),
                                  labelText: 'Customer Name'),
                            ),
                          ),
                          const SizedBox(height: 20.0),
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
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                //Ccurrency
                                child: Container(
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius:
                                      BorderRadius.all(Radius.circular(3))),
                                  margin: EdgeInsets.symmetric(horizontal: 0),
                                  child: DropdownSearch<String>(
                                    items: currencyListName,
                                    popupProps: PopupProps.menu(
                                      showSearchBox: true,
                                    ),
                                    dropdownButtonProps: DropdownButtonProps(
                                      color: Colors.black,
                                    ),
                                    dropdownDecoratorProps:
                                    DropDownDecoratorProps(
                                      textAlignVertical:
                                      TextAlignVertical.center,
                                    ),
                                    onChanged: (value) {
                                      setState(() {
                                        currencyvalue = value.toString();
                                        for (int i = 0;
                                        i < currencyListName.length;
                                        i++) {
                                          if (currencyvalue ==
                                              currencyListName[i]) {
                                            currencyId = currencyListId[i];
                                          }
                                        }

                                        print(currencyId);
                                        print(currencyvalue);

                                        // setState(() {
                                        //   cutomerName.text = currencyId;
                                        // });
                                      });
                                    },
                                    selectedItem: currencyvalue,
                                  ),
                                ),

                                // Container(
                                //   height: 50,
                                //   child: TextField(
                                //     decoration: InputDecoration(
                                //         border: OutlineInputBorder(
                                //             borderSide:
                                //                 BorderSide(color: kBlackColor)),
                                //         labelText: 'Currency'),
                                //   ),
                                // ),
                              ),
                              SizedBox(width: 10),
                              Expanded(
                                child: Container(
                                  //price list
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius:
                                      BorderRadius.all(Radius.circular(3))),
                                  margin: EdgeInsets.symmetric(horizontal: 0),
                                  child: DropdownSearch<String>(
                                    items: priceListName,
                                    popupProps: PopupProps.menu(
                                      showSearchBox: true,
                                    ),
                                    dropdownButtonProps: DropdownButtonProps(
                                      color: Colors.black,
                                    ),
                                    dropdownDecoratorProps:
                                    DropDownDecoratorProps(
                                      textAlignVertical:
                                      TextAlignVertical.center,
                                    ),
                                    onChanged: (value) {
                                      setState(() {
                                        pricevalue = value.toString();
                                        for (int i = 0;
                                        i < priceListName.length;
                                        i++) {
                                          if (pricevalue == priceListName[i]) {
                                            priceId = priceListId[i];
                                          }
                                        }

                                        print(priceId);
                                        print(pricevalue);

                                        // setState(() {
                                        //   cutomerName.text = priceId;
                                        // });
                                      });
                                    },
                                    selectedItem: pricevalue,
                                  ),
                                ),
                                // child: Container(
                                //   height: 50,
                                //   child: TextField(
                                //     decoration: InputDecoration(
                                //         border: OutlineInputBorder(
                                //             borderSide:
                                //                 BorderSide(color: kBlackColor)),
                                //         labelText: 'Price List'),
                                //   ),
                                // ),
                              ),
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
                                        'Items',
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
                                                label: Text('Item Code'),
                                              ),
                                              DataColumn(
                                                label: Text('Quantity'),
                                              ),
                                              DataColumn(
                                                label: Container(
                                                  child: Text('UOM'),
                                                ),
                                              ),
                                              DataColumn(
                                                label: Text('Rate'),
                                              ),
                                              DataColumn(
                                                label: Text('Amount'),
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
                                          width: 10,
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
                                        /* Padding(
                                          padding: EdgeInsets.only(top: 30),
                                          child: Container(
                                            // Your Button
                                            height: 40,
                                            width: 100,
                                            child: ElevatedButton(
                                              child: const Text(
                                                'Download',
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
                                                  // _addRow();
                                                });

                                              },
                                            ),
                                          ),
                                        ),*/
                                      ],
                                    ) //SizedBox
                                  ],
                                ), //Column
                              ), //Padding
                            ), //SizedBox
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
                                        'Sales Taxes and Charges',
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
                                                label: Text('Type'),
                                              ),
                                              DataColumn(
                                                label: Text('Account Head'),
                                              ),
                                              DataColumn(
                                                label: Text('Rate'),
                                              ),
                                              DataColumn(
                                                label: Container(
                                                  child: Text('Amount'),
                                                ),
                                              ),
                                              DataColumn(
                                                label: Container(
                                                  child: Text('Total'),
                                                ),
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
                                            rows: _rowListCost)), //Text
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
                                                  _addRowAddional();
                                                });
                                              },
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: 10,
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
                                                  _rowListCost.removeLast();
                                                  itemDataCost.removeLast();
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
}
