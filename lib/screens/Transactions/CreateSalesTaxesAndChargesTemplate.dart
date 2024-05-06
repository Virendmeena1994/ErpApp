import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:erp_next_app/screens/Transactions/AddSalesTaxesCharges.dart';
import 'package:erp_next_app/screens/Transactions/Model/SalesTaxesAndChargesTemplateModel.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Helpers/constant.dart';
import '../../helpers/APIService.dart';
import '../../services/BaseURL.dart';
import 'Model/PurchaseTaxesChargesTableModel.dart';

class CreateSalesTaxesAndChargesTemplate extends StatefulWidget {
  final SalesTaxesAndChargesTemplateModel? salesTaxesAndChargesTemplateModel;
  final int? index;
  const CreateSalesTaxesAndChargesTemplate({super.key,@required this.salesTaxesAndChargesTemplateModel,@required this.index});

  @override
  State<CreateSalesTaxesAndChargesTemplate> createState() => _CreateSalesTaxesAndChargesTemplateState(this.salesTaxesAndChargesTemplateModel,this.index);
}

class _CreateSalesTaxesAndChargesTemplateState extends State<CreateSalesTaxesAndChargesTemplate> {
  SalesTaxesAndChargesTemplateModel? salesTaxesAndChargesTemplateModel;
  int? index;
  _CreateSalesTaxesAndChargesTemplateState(this.salesTaxesAndChargesTemplateModel,this.index);

  late var Title =TextEditingController();

  String strToken = '';
  String strCompany = '';
  String strUserID = '';
  bool strEditStatus = false;
  bool strCreateStatus = false;
  var itemNumber;
  bool _isLoading = false;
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
    strCompany = prefs.getString('company') ?? '';
    strEditStatus = prefs.getBool('editStatus') ?? false;
    strCreateStatus = prefs.getBool('createStatus') ?? false;

    if (strEditStatus == true) {
      itemNumber = index?.toInt() ?? 0;
      Title.text = salesTaxesAndChargesTemplateModel?.data?.response?[itemNumber].title ?? "";

      //getReference();
      getTaxesAndChargesTable();
    }

    print(strEditStatus);
    print(strCreateStatus);
    print(strToken);
    print(strUserID);
    print(strCompany);
    
    setState(() {});
  }

  PurchaseTaxesChargesTableModel? purchaseTaxesChargesTableModel;
  Future<void> getTaxesAndChargesTable() async {

    APIService service=APIService();
    String forname='Sales Taxes and Charges Template';
    Response response= await service.getDataItem(strToken, strUserID,forname,salesTaxesAndChargesTemplateModel?.data?.response?[itemNumber].name??'');
    try {
      purchaseTaxesChargesTableModel = PurchaseTaxesChargesTableModel.fromJson(response.data);
      //Navigator.pop(context);
      setState(() {
        //  print(response.data);
        print('Check Length');
        print(purchaseTaxesChargesTableModel?.data?.response?.taxes?.length);
        if(purchaseTaxesChargesTableModel?.data?.response?.taxes?.length!=0&&purchaseTaxesChargesTableModel?.data?.response?.taxes?.length!=null){
          _isLoading = false;
          int num=purchaseTaxesChargesTableModel?.data?.response?.taxes?.length??0;

          for(int i=0;i<num;i++){

            itemDataSales.add({
              // "category": purchaseTaxesChargesTableModel?.data?.response?.taxes?[i].category??'',
              // "add_deduct_tax": purchaseTaxesChargesTableModel?.data?.response?.taxes?[i].addDeductTax??'',
              "charge_type": purchaseTaxesChargesTableModel?.data?.response?.taxes?[i].chargeType??'',
              "account_head": purchaseTaxesChargesTableModel?.data?.response?.taxes?[i].accountHead??'',
              "description": purchaseTaxesChargesTableModel?.data?.response?.taxes?[i].description??'',
              "rate": purchaseTaxesChargesTableModel?.data?.response?.taxes?[i].rate??'',
              "tax_amount": purchaseTaxesChargesTableModel?.data?.response?.taxes?[i].taxAmount??'',
              "total":purchaseTaxesChargesTableModel?.data?.response?.taxes?[i].total??'',



            });
          }

          _rowListSales.clear();
          setState(() {
            for (int i = 0; i < itemDataSales.length; i++) {
              _rowListSales.add(DataRow(cells: <DataCell>[
                DataCell(Center(child: Text(i.toString()))), //s sno
                DataCell(Center(child: Text(itemDataSales[i]['charge_type']))),
                DataCell(Center(child: Text(itemDataSales[i]['account_head']))),
                DataCell(Center(child: Text(itemDataSales[i]['rate'].toString()))),
                DataCell(Center(child: Text(itemDataSales[i]['tax_amount'].toString()))),
                DataCell(Center(child: Text(itemDataSales[i]['total'].toString()))),

                DataCell(showEditIcon: true, onTap: () async {
                  SharedPreferences prefs = await SharedPreferences.getInstance();
                  prefs.setBool('editAddOn', true);
                  prefs.setBool('createAddOn', false);

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          AddSalesTaxesCharges(itemDataSales: itemDataSales, index: i),
                    ),
                  ).then((value) {
                    setState(() {
                      updateRowList(i);
                    });
                  });
                }, Center(child: Text('Edit'))),
              ]));
            }
            print(_rowListSales.length);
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



  List<DataRow> _rowListSales = [];
  List<Map<String, dynamic>> itemDataSales = [];

  

  void addRow() {

    itemDataSales.add({
      "charge_type": "",
      "name": "",
      "sales_person": "",
      "account_currency": "",
      "account_head": "",
      "description": "",
      "tax_amount": "",
      "rate": "",
      "total": "",

    });
    _rowListSales.clear();
    setState(() {
      for (int i = 0; i < itemDataSales.length; i++) {
        _rowListSales.add(DataRow(cells: <DataCell>[
          DataCell(Center(child: Text(i.toString()))), //s sno
          DataCell(Center(child: Text(itemDataSales[i]['charge_type']))),
          DataCell(Center(child: Text(itemDataSales[i]['account_head']))),
          DataCell(Center(child: Text(itemDataSales[i]['rate'].toString()))),
          DataCell(Center(child: Text(itemDataSales[i]['tax_amount'].toString()))),
          DataCell(Center(child: Text(itemDataSales[i]['total'].toString()))),
          DataCell(showEditIcon: true, onTap: () async {

            SharedPreferences prefs = await SharedPreferences.getInstance();
            prefs.setBool('editAddOn', false);
            prefs.setBool('createAddOn', true);
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    AddSalesTaxesCharges(itemDataSales: itemDataSales, index: i),
              ),
            ).then((value) {
              setState(() {
                updateRowList(i);
              });
            });
          }, Center(child: Text('Edit'))),
        ]));
      }
      print(_rowListSales.length);
    });
  }

  updateRowList(int position) {
    print(itemDataSales);

    setState(() {
      _rowListSales.clear();
      for (int i = 0; i < itemDataSales.length; i++) {
        _rowListSales.add(DataRow(cells: <DataCell>[
          DataCell(Center(child: Text(i.toString()))), //s sno
          DataCell(Center(child: Text(itemDataSales[i]['charge_type']))),
          DataCell(Center(child: Text(itemDataSales[i]['account_head']))),
          DataCell(Center(child: Text(itemDataSales[i]['rate'].toString()))),
          DataCell(Center(child: Text(itemDataSales[i]['tax_amount'].toString()))),
          DataCell(Center(child: Text(itemDataSales[i]['total'].toString()))),
          DataCell(showEditIcon: true, onTap: () async {

            SharedPreferences prefs = await SharedPreferences.getInstance();
            prefs.setBool('editAddOn', true);
            prefs.setBool('createAddOn', false);
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    AddSalesTaxesCharges(itemDataSales: itemDataSales, index: i),
              ),
            ).then((value) {
              setState(() {
                updateRowList(i);
              });
            });
          }, Center(child: Text('Edit'))),
        ]));
      }
    });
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

    print(BaseURL.deleteItem);

    var body = {
      "sid": strToken,
      "user_id": strUserID,
      "data": {
        "name": salesTaxesAndChargesTemplateModel?.data?.response?[itemNumber].name ?? "",
        "doctype": "Sales Taxes and Charges Template",
      },
    };
    print(body);

    Dio dio = Dio();
    Response response = await dio.delete(BaseURL.deleteItem,
        data: jsonEncode(body),
        options: Options(
          followRedirects: false,
          validateStatus: (status) {
            return status! < 500;
          },
        ));
    try {
      var resData = response.data['data'];
      print(resData);
      var strStatus = resData['status'];
      var strMessage = resData['message'];
      print(strStatus);
      print(strMessage);
      Navigator.pop(context);
      if (strStatus == 'Success') {
        Fluttertoast.showToast(
          msg: 'Sales Taxes and Charges Template Deleted',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
        Navigator.of(context).pop();
      } else {
        Fluttertoast.showToast(
          msg: "Cannot Delete Sales Taxes and Charges Template Is Linked",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
      }
    } on DioError catch (e) {
      Navigator.pop(context);
      print(e.message);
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

    print(BaseURL.updateSalesTaxesChargesTemplate);

    var body = {
      "sid": strToken,
      "user_id": strUserID,
      "data": {
        "name": salesTaxesAndChargesTemplateModel?.data?.response?[itemNumber].name ?? "",
        //"period_name": PeriodName.text,
        "title": Title.text,
        "company": strCompany,
        "taxes":itemDataSales,


      },
    };
    print(body);

    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.updateSalesTaxesChargesTemplate,
        data: jsonEncode(body),
        options: Options(
          followRedirects: false,
          validateStatus: (status) {
            return status! < 500;
          },
        )
    );
    try {
      Navigator.pop(context);
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        Fluttertoast.showToast(
          msg: 'Sales Taxes and Charges Template Updated',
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
    } on DioError catch (e) {
      print(e.response?.data);
      print(e.response?.headers);
    }
  }




  Future<void> createGroup() async {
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

    print(BaseURL.createSalesTaxesChargesTemplate);

    var body = {
      "sid": strToken,
      "user_id": strUserID,
      "data": {
        // "name": accountingPeriodModel?.data?.response?[itemNumber].name ?? "",
        "title": Title.text,
        "company": strCompany,
        "taxes":itemDataSales,

      },
    };

    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.createSalesTaxesChargesTemplate,
        data: jsonEncode(body),
        options: Options(
          followRedirects: false,
          validateStatus: (status) {
            return status! < 500;
          },
        )
    );
    try {
      Navigator.pop(context);
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        Fluttertoast.showToast(
          msg: 'Sales Taxes and Charges Template Created',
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
    } on DioError catch (e) {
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
              'Create Sales Taxes and Charges Template',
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
                padding: EdgeInsets.only(top: 50),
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
                            height: 50,
                            child: TextField(
                              controller: Title,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide:
                                      BorderSide(color: kBlackColor)),
                                  labelText: 'Title'),
                            ),
                          ),

SizedBox(height: 20,),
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
                                            rows: _rowListSales)), //Text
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
                                                  addRow();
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
                                                  _rowListSales.removeLast();
                                                  itemDataSales.removeLast();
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
                                    'Create Sales Taxes and Charges Template',
                                    softWrap: false,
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
                                    createGroup();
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
                          )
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
