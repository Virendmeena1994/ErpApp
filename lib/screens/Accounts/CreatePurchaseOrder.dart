
import 'dart:convert';

import 'package:date_format/date_format.dart';
import 'package:dio/dio.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:erp_next_app/screens/Accounts/AddPurchaseOrderItem.dart';
import 'package:erp_next_app/screens/Accounts/AddPurchaseTaxesAndCharges.dart';
import 'package:erp_next_app/screens/Items%20And%20Pricing/models/ItemGroupModel.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../helpers/APIService.dart';
import '../../helpers/constant.dart';
import '../../services/BaseURL.dart';
import 'package:erp_next_app/screens/Accounts/models/PurchaseOrderListModel.dart';

import '../Stock Request/AddDeliveryNoteCharges.dart';
import 'AddPaymentTerm.dart';
import 'AddSalesInvoiceItem.dart';
import 'models/CurrencyDropdownListModel.dart';
import 'models/PurchaseOrderItemDetailModel.dart';
import 'models/SalesOrderItemDetailModel.dart';


class CreatePurchaseOrder extends StatefulWidget {
  final PurchaseOrderListModel? purchaseOrderListModel;
  final int? index;
  const CreatePurchaseOrder({super.key,@required this.purchaseOrderListModel, @required this.index});

  @override
  State<CreatePurchaseOrder> createState() => _CreatePurchaseOrderState(this.purchaseOrderListModel, this.index);
}

class _CreatePurchaseOrderState extends State<CreatePurchaseOrder> {

  PurchaseOrderListModel? purchaseOrderListModel;
  int? index;

  _CreatePurchaseOrderState(this.purchaseOrderListModel, this.index);

  bool checkTerms=false;
  bool _isLoading=true;

  String strLoginId="";
  String strLoginUserType="";

  String strToken = '';
  String strCompany = '';
  String strUserID = '';
  bool editAddItem=false;
  bool createAddItem=false;


  bool strEditStatus=false;
  bool strCreateStatus=false;
  bool strSubmitStatus = false;
  bool strCancelStatus = false;
  bool strAmmendStatus = false;
  bool strAdditionalCost=false;
  var itemNumber;


  DateTime selectedDate = DateTime.now();
  var transactionDate;
  String fromDate = 'Date';
  //String currentDate = 'Current Date';

  late var converisonRate = TextEditingController();





  var unitListName = [
    'Supplier',
  ];

  var unitListId = [
    '99',
  ];
  String initialUnit = 'Supplier';
  String unitId = '99';


  var currencyListName = [
    'Currency',
  ];

  var currencyListId = [
    '99',
  ];
  String initialCurrency = 'Currency';
  String currencyId = '99';


  ItemGroupModel? itemGroupModel;
  CurrencyDropdownListModel? currencyDropdownListModel;


  List<DataRow> _rowList = [];
  List<Map<String, dynamic>> itemData = [];

  List<DataRow> _rowListCost = [];
  List<Map<String, dynamic>> itemDataCost = [];

  List<DataRow> _rowListPayment = [];
  List<Map<String, dynamic>> itemPayment = [];
  PurchaseOrderItemDetailModel? getitemListModel;

  void _addRow() {
    itemData.add({

      "item_code": "",
      "item_name": "",
      "schedule_date": "",
      "description": "",
      "qty": "",
      "stock_uom": "",
      "stock_qty": "",
      "uom": "",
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
          DataCell(Center(child: Text(itemData[i]['schedule_date']))),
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
                    AddPurchaseOrderItem(itemData: itemData, index: i),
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
          DataCell(Center(child: Text(itemData[i]['schedule_date']))),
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
                    AddPurchaseOrderItem(itemData: itemData, index: i),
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



  void _addRowAddional() {
    itemDataCost.add({
      "category": "",
      "charge_type": "",
      "type": "",
      "valuation": "",
      "deduct": "",
      "actual": "",
      "account_head": "",
      "rate": "",
      "description": "",
      "amount": "",
      "total": "",
    });
    _rowListCost.clear();
    setState(() {
      for (int i = 0; i < itemDataCost.length; i++) {
        _rowListCost.add(DataRow(cells: <DataCell>[
          DataCell(Center(child: Text(i.toString()))), //s sno
          DataCell(Center(child: Text(itemDataCost[i]['charge_type']))),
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
                    AddPurchaseTaxesAndCharges(itemDataCost: itemDataCost, index: i),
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
  updateCostList(int position) {
    print(itemDataCost);

    setState(() {
      _rowListCost.clear();
      for (int i = 0; i < itemDataCost.length; i++) {
        _rowListCost.add(DataRow(cells: <DataCell>[
          DataCell(Center(child: Text(i.toString()))), //s sno
          DataCell(Center(child: Text(itemDataCost[i]['charge_type']))),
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
                    AddPurchaseTaxesAndCharges(itemDataCost: itemDataCost, index: i),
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


  void _addRowPayment() {
    itemPayment.add({
      "payment_term": "",
      "description": "",
      "schedule_date": "",
      "invoice_portion": 0,
      "payment_amount": "",
      // "rate": "",
      // "total": "",
    });

    _rowListPayment.clear();

    setState(() {
      for (int i = 0; i < itemPayment.length; i++) {
        _rowListPayment.add(DataRow(cells: <DataCell>[
          DataCell(Center(child: Text(i.toString()))), //s sno
          DataCell(Center(child: Text(itemPayment[i]['payment_term']))),
          DataCell(Center(child: Text(itemPayment[i]['description']))),
          DataCell(Center(child: Text(itemPayment[i]['schedule_date']))),
          DataCell(Center(child: Text(itemPayment[i]['invoice_portion'].toString()))),
          DataCell(Center(child: Text(itemPayment[i]['payment_amount']))),

          DataCell(showEditIcon: true, onTap: () async {
            SharedPreferences prefs = await SharedPreferences.getInstance();
            prefs.setBool('editAddOn', false);
            prefs.setBool('createAddOn', true);
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    AddPaymentTerm(itemPayment: itemPayment, index: i),
              ),
            ).then((value) {
              setState(() {
                updatePaymentList(i);
              });
            });
          }, Center(child: Text('Edit'))),
        ]));
      }
      print(_rowListPayment.length);
    });

  }

  updatePaymentList(int position) {
    print(itemPayment);

    setState(() {
      _rowListPayment.clear();
      for (int i = 0; i < itemPayment.length; i++) {
        _rowListPayment.add(DataRow(cells: <DataCell>[
          DataCell(Center(child: Text(i.toString()))), //s sno
          DataCell(Center(child: Text(itemPayment[i]['payment_term']))),
          DataCell(Center(child: Text(itemPayment[i]['description']))),
          DataCell(Center(child: Text(itemPayment[i]['schedule_date']))),
          DataCell(Center(child: Text(itemPayment[i]['invoice_portion'].toString()))),
          DataCell(Center(child: Text(itemPayment[i]['payment_amount']))),

          DataCell(showEditIcon: true, onTap: () async {
            SharedPreferences prefs = await SharedPreferences.getInstance();
            prefs.setBool('editAddOn', true);
            prefs.setBool('createAddOn', false);
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    AddPaymentTerm(itemPayment: itemPayment, index: i),
              ),
            ).then((value) {
              setState(() {
                updatePaymentList(i);
              });
            });
          }, Center(child: Text('Edit'))),
        ]));
      }
      print(_rowListPayment.length);
    });
  }

 /* void _addRowSales() {
    itemSales.add({
      "sales_person": "",
      "contribution": "",
      "commission_rate": "",
      "incentive": "",
    });

    _rowListSales.clear();

    setState(() {
      for (int i = 0; i < itemSales.length; i++) {
        _rowListSales.add(DataRow(cells: <DataCell>[
          DataCell(Center(child: Text(i.toString()))), //s sno
          DataCell(Center(child: Text(itemSales[i]['sales_person']))),
          DataCell(Center(child: Text(itemSales[i]['contribution']))),
          DataCell(Center(child: Text(itemSales[i]['commission_rate']))),
          //DataCell(Center(child: Text(itemSales[i]['schedule_date']))),
          DataCell(Center(child: Text(itemSales[i]['incentive']))),
          //DataCell(Center(child: Text(itemPayment[i]['payment_amount']))),

          DataCell(showEditIcon: true, onTap: () async {
            SharedPreferences prefs = await SharedPreferences.getInstance();
            prefs.setBool('editAddOn', false);
            prefs.setBool('createAddOn', true);
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    AddSalesTeam(itemSales: itemSales, index: i),
              ),
            ).then((value) {
              setState(() {
                updateSalesList(i);
              });
            });
          }, Center(child: Text('Edit'))),
        ]));
      }
      print(_rowListSales.length);
    });

    // // Built in Flutter Method.
    // setState(() {
    //   // This call to setState tells the Flutter framework that something has
    //   // changed in this State, which causes it to rerun the build method below.
    //   _rowListSales.add(DataRow(cells: <DataCell>[
    //     DataCell(Center(child: Text('1'))),
    //     DataCell(Center(child: Text('Discount'))),
    //     DataCell(Center(child: Text('10%'))),
    //     DataCell(Center(child: Text('5%'))),
    //     DataCell(Center(child: Text('2%'))),
    //     DataCell(showEditIcon: true, onTap: () {
    //       Navigator.push(
    //           context, MaterialPageRoute(builder: (context) => AddSalesTeam()));
    //     }, Center(child: Text('Edit'))),
    //   ]));
    // });
  }

  updateSalesList(int position) {
    print(itemSales);

    setState(() {
      _rowListSales.clear();
      for (int i = 0; i < itemSales.length; i++) {
        _rowListSales.add(DataRow(cells: <DataCell>[
          DataCell(Center(child: Text(i.toString()))), //s sno
          DataCell(Center(child: Text(itemSales[i]['sales_person']))),
          DataCell(Center(child: Text(itemSales[i]['contribution']))),
          DataCell(Center(child: Text(itemSales[i]['commission_rate']))),
          //DataCell(Center(child: Text(itemSales[i]['schedule_date']))),
          DataCell(Center(child: Text(itemSales[i]['incentive']))),
          //DataCell(Center(child: Text(itemPayment[i]['payment_amount']))),

          DataCell(showEditIcon: true, onTap: () async {
            SharedPreferences prefs = await SharedPreferences.getInstance();
            prefs.setBool('editAddOn', false);
            prefs.setBool('createAddOn', true);
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    AddSalesTeam(itemSales: itemSales, index: i),
              ),
            ).then((value) {
              setState(() {
                updateSalesList(i);
              });
            });
          }, Center(child: Text('Edit'))),
        ]));
      }
      print(_rowListSales.length);
    });
  }*/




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
      initialUnit=purchaseOrderListModel?.data?.response?[itemNumber].supplierName?? "";
      unitId=purchaseOrderListModel?.data?.response?[itemNumber].supplier?? "";

      fromDate=purchaseOrderListModel?.data?.response?[itemNumber].transactionDate??"";
      initialCurrency=purchaseOrderListModel?.data?.response?[itemNumber].currency??"";
      converisonRate.text=purchaseOrderListModel?.data?.response?[itemNumber].conversionRate.toString()??"";
      int docStatus = purchaseOrderListModel?.data?.response?[itemNumber].docstatus??0;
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
        strEditStatus=true;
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

    print(strEditStatus);
    print(strCreateStatus);
    print(strToken);
    print(strUserID);
    print(strCompany);


    getSuppliers();
    getCurrency();

    setState(() {});
  }

  Future<void> getItemId() async {

    APIService service=APIService();
    String forname='Purchase Order';
    Response response= await service.getDataItem(strToken, strUserID,forname,purchaseOrderListModel?.data?.response?[itemNumber].name??'');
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
              "name": getitemListModel?.data?.response?.items?[i].name??'',
              "item_code": getitemListModel?.data?.response?.items?[i].itemCode??'',
              "item_name": getitemListModel?.data?.response?.items?[i].itemName??'',
              "schedule_date": getitemListModel?.data?.response?.items?[i].schedule_date??'',
              "qty": getitemListModel?.data?.response?.items?[i].qty??'',
              "uom": getitemListModel?.data?.response?.items?[i].uom??'',
              "rate": getitemListModel?.data?.response?.items?[i].rate.toString(),
              "amount": getitemListModel?.data?.response?.items?[i].amount.toString(),
              "description": getitemListModel?.data?.response?.items?[i].description,
              "stock_uom": getitemListModel?.data?.response?.items?[i].stockUom??'',
              "conversion_factor": getitemListModel?.data?.response?.items?[i].conversionFactor??''

            });
          }

          _rowList.clear();
          setState(() {
            for (int i = 0; i < itemData.length; i++) {
              _rowList.add(DataRow(cells: <DataCell>[
                DataCell(Center(child: Text(i.toString()))), //s sno
                DataCell(Center(child: Text(itemData[i]['item_code']))),
                DataCell(Center(child: Text(itemData[i]['schedule_date']))),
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
                          AddPurchaseOrderItem(itemData: itemData, index: i),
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


          int numCost=getitemListModel?.data?.response?.taxes?.length??0;


          for(int i=0;i<numCost;i++){


            itemDataCost.add({
              "charge_type": "",
              "type": "",
              "valuation": "",
              "deduct": "",
              "add_deduct_tax": "",
              "actual": "",
              "account_head": "",
              "rate": "",
              "description": "",
              "amount": "",
              "total": "",
            });







            itemDataCost.add({
              "charge_type": getitemListModel?.data?.response?.taxes?[i].chargeType??'',
              "type": getitemListModel?.data?.response?.taxes?[i].chargeType??'',
              "name": getitemListModel?.data?.response?.taxes?[i].name??'',
              "add_deduct_tax": getitemListModel?.data?.response?.taxes?[i].add_deduct_tax??'',
              "sales_person": "",
              "account_currency": getitemListModel?.data?.response?.taxes?[i].account_currency??'',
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
                      builder: (context) => AddDeliveryNoteCharges(
                          itemDataCost: itemDataCost, index: i),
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

          int numPayment=getitemListModel?.data?.response?.paymentSchedule?.length??0;
          for(int i=0;i<numPayment;i++){

            itemPayment.add({
              "payment_term": getitemListModel?.data?.response?.paymentSchedule?[i].paymentTerm??'',
              "description": getitemListModel?.data?.response?.paymentSchedule?[i].description??'',
              "due_date": getitemListModel?.data?.response?.paymentSchedule?[i].dueDate??'',
              "invoice_portion": getitemListModel?.data?.response?.paymentSchedule?[i].invoicePortion??'',
              "payment_amount":getitemListModel?.data?.response?.paymentSchedule?[i].paymentAmount??'',

            });


          }

          _rowListPayment.clear();
          setState(() {
            for (int i = 0; i < itemPayment.length; i++) {
              _rowListPayment.add(DataRow(cells: <DataCell>[
                DataCell(Center(child: Text(i.toString()))), //s sno
                DataCell(Center(child: Text(itemPayment[i]['payment_term']))),
                DataCell(Center(child: Text(itemPayment[i]['description']))),
                DataCell(Center(child: Text(itemPayment[i]['due_date']))),
                DataCell(Center(child: Text(itemPayment[i]['invoice_portion'].toString()))),
                DataCell(Center(child: Text(itemPayment[i]['payment_amount'].toString()))),

                DataCell(showEditIcon: true, onTap: () async {
                  SharedPreferences prefs = await SharedPreferences.getInstance();
                  prefs.setBool('editAddOn', true);
                  prefs.setBool('createAddOn', false);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          AddPaymentTerm(itemPayment: itemPayment, index: i),
                    ),
                  ).then((value) {
                    setState(() {
                      updatePaymentList(i);
                    });
                  });
                }, Center(child: Text('Edit'))),
              ]));
            }
            print(_rowListPayment.length);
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

  Future<void> getSuppliers() async {
    print(BaseURL.getSupplier+'sid='+strToken);
    Dio dio = Dio();
    Response response = await dio.get(
      // BaseURL.getItemGroup+'Type=Role&PartyId='+strLoginId,
      BaseURL.getSupplier+'sid='+strToken,
    );
    try{
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        itemGroupModel = ItemGroupModel.fromJson(response.data);
        setState(() {
          for(var i=0;i<itemGroupModel!.data!.response!.length;i++){
            unitListName.add(itemGroupModel?.data?.response?[i].label??'');
            unitListId.add(itemGroupModel?.data?.response?[i].value??'');

          }
          _isLoading = false;
        });
      } else {
        setState(() {
          _isLoading = false;
        });
      }
    }
    on DioError catch (e) {
      print(e.response?.data);
      print(e.response?.headers);
    }

  }

  Future<void> getCurrency() async {
    print(BaseURL.getCurrencynew+'sid='+strToken);
    Dio dio = Dio();
    Response response = await dio.get(
      // BaseURL.getItemGroup+'Type=Role&PartyId='+strLoginId,
      BaseURL.getCurrencynew+'sid='+strToken,
    );
    try{
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        currencyDropdownListModel = CurrencyDropdownListModel.fromJson(response.data);
        setState(() {
          for(var i=0;i<currencyDropdownListModel!.data!.response!.length;i++){
            currencyListName.add(currencyDropdownListModel?.data?.response?[i].label??'');
            currencyListId.add(currencyDropdownListModel?.data?.response?[i].value??'');

          }
          _isLoading = false;
        });
      } else {
        setState(() {
          _isLoading = false;
        });
      }
    }
    on DioError catch (e) {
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
      "data":{
        "naming_series": "PUR-ORD-.YYYY.-",
        "company": "QSS Mobile App",
        "supplier": unitId,
        "transaction_date": "2023-11-15 00:00:00",
        "currency": initialCurrency,
        "conversion_rate": converisonRate.text,
        "status": "Draft",
        "items":itemData,
          "taxes":itemDataCost,
         "payment_schedule":itemPayment,
        // "sales_team":itemSales,

      }
    };




    print(BaseURL.createPurchaseOrder);
    print(bodyCreate.toString());

    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.createPurchaseOrder,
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
          msg: 'Order Created',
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

    print(BaseURL.updatePurchaseOrder);

    var body =  {
      "sid": strToken,
      "user_id":strUserID,
      "data": {
        "name": purchaseOrderListModel?.data?.response?[itemNumber].name??"",
        "naming_series": "PUR-ORD-.YYYY.-",
        "company": "QSS Mobile App",
        "supplier": unitId,
        "transaction_date": "2023-11-15 00:00:00",
        "currency": initialCurrency,
        "conversion_rate": converisonRate.text,
        "status": "Draft",
        "items":itemData,
        "taxes":itemDataCost,
        "payment_schedule":itemPayment,
        // "sales_team":itemSales,

      }
    };
    print(body);

    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.updatePurchaseOrder,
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
          msg: 'Request Updated',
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
    String forname='Purchase Order';
    Response response= await service.deleteData(strToken, strUserID,forname,purchaseOrderListModel?.data?.response?[itemNumber].name??"");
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
          msg: 'Request Deleted',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
        Navigator.of(context).pop();
      } else {


        Fluttertoast.showToast(
          msg: "Cannot Delete Because Order Is Linked",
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
    String forname='Purchase Order';
    Response response= await service.submitDocument(strToken, strUserID,forname,purchaseOrderListModel?.data?.response?[itemNumber].name??"");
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
    String forname='Purchase Order';
    Response response= await service.cancelDocument(strToken, strUserID,forname,purchaseOrderListModel?.data?.response?[itemNumber].name??"");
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
          msg: 'Order Cancelled',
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
        /* if (status == 1) {
          fromDate = transactionDate.toString();
        } else {
          toDate = transactionDate.toString();
        }*/
      });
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
              'Purchase Order',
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

                          const SizedBox(height: 20.0),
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
                                  for(int i=0;i<unitListName.length;i++){
                                    if(initialUnit==unitListName[i]){
                                      unitId=unitListId[i];
                                    }
                                  }
                                });
                              },
                              selectedItem: initialUnit,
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
                          /*const SizedBox(height: 20.0),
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
                                      labelText: currentDate),
                                ),
                              ),
                            ),
                          ),*/


                          const SizedBox(height: 20.0),

                          Container(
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
                              dropdownDecoratorProps: DropDownDecoratorProps(
                                textAlignVertical: TextAlignVertical.center,
                              ),
                              onChanged: (value) {
                                setState(() {
                                  initialCurrency = value.toString();
                                  for(int i=0;i<currencyListName.length;i++){
                                    if(initialCurrency==currencyListName[i]){
                                      currencyId=currencyListId[i];
                                    }
                                  }
                                });
                              },
                              selectedItem: initialCurrency,
                            ),
                          ),

                          const SizedBox(height: 20.0),


                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,

                            children: [
                              Expanded(
                                child: Container(
                                  height: 50,
                                  child: TextField(
                                    controller: converisonRate,
                                    decoration: InputDecoration(
                                        border: OutlineInputBorder(
                                            borderSide: BorderSide(color: kBlackColor)
                                        ),
                                        labelText: 'Conversion Rate'),
                                  ),
                                ),
                              ),
                              SizedBox(width: 10),
                             /* Expanded(
                                child: Container(
                                  height: 50,
                                  child: TextField(
                                    readOnly: true,
                                    controller: status,
                                    decoration: InputDecoration(
                                        border: OutlineInputBorder(
                                            borderSide: BorderSide(color: kBlackColor)
                                        ),
                                        labelText: 'Status '),
                                  ),
                                ),
                              ),*/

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
                                                label: Text('Item Code'),
                                              ),
                                              DataColumn(
                                                label: Text('Required By'),
                                              ),
                                              DataColumn(
                                                label: Text('Quantity'),
                                              ),
                                              DataColumn(
                                                label: Text('UOM'),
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
                                        SizedBox(width: 10,),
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
                                    )//SizedBox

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
                                        'Purchase Taxes and Charges',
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
                                                  icon: const Icon(Icons.settings,color: Colors.black26,),
                                                  onPressed: () {
                                                    // ...
                                                  },
                                                ),
                                              ),
                                            ],
                                            rows: _rowListCost)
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
                                                  _addRowAddional();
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
                                                  _rowListCost.removeLast();
                                                  itemDataCost.removeLast();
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
                                        'Payment Terms',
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
                                                label: Text('Payment Term'),
                                              ),
                                              DataColumn(
                                                label: Text('Description'),
                                              ),
                                              DataColumn(
                                                label: Text('Date'),
                                              ),
                                              DataColumn(
                                                label: Container(
                                                  child: Text('Invoice'),
                                                ),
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
                                            rows: _rowListPayment)), //Text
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
                                                  _addRowPayment();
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
                                                  _rowListPayment.removeLast();
                                                  itemPayment.removeLast();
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
