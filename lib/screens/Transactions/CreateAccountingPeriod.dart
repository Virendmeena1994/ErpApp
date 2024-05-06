import 'dart:convert';

import 'package:date_format/date_format.dart';
import 'package:dio/dio.dart';
import 'package:erp_next_app/screens/Transactions/Model/AccountingPeriodModel.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../Helpers/constant.dart';
import '../../helpers/APIService.dart';
import '../../services/BaseURL.dart';
import 'package:http/http.dart' as http;

import 'AddClosedDoc.dart';
import 'Model/AccountingPeriodTableModel.dart';


class CreateAccountingPeriod extends StatefulWidget {
  final AccountingPeriodModel? accountingPeriodModel;
  final int? index;
  const CreateAccountingPeriod({super.key,@required this.accountingPeriodModel,@required this.index});

  @override
  State<CreateAccountingPeriod> createState() => _CreateAccountingPeriodState(this.accountingPeriodModel,this.index);
}

class _CreateAccountingPeriodState extends State<CreateAccountingPeriod> {
  AccountingPeriodModel? accountingPeriodModel;
  int? index;
  _CreateAccountingPeriodState(this.accountingPeriodModel,this.index);

  late var PeriodName =TextEditingController();


  String strToken = '';
  String strCompany = '';
  String strUserID = '';
  bool strEditStatus = false;
  bool strCreateStatus = false;
  var itemNumber;
  bool _isLoading = false;
  DateTime selectedDate = DateTime.now();
  var transactionDate;
  String StartDate = 'Start Date';
  String EndDate = 'End Date';





bool addItemStatus= false;
int predefinedRowCount =0;
  List<DataRow> _rowListClosedDoc = [];
  List<Map<String, dynamic>> ClosedDocData = [
      // {"document_type": "Sales Invoice", "closed": true},
      // {"document_type": "Purchase Invoice", "closed": true},
      // {"document_type": "Journal Entry", "closed": true},
      // {"document_type": "Payroll Entry", "closed": true},
      // {"document_type": "Bank Clearance", "closed": true},
      // {"document_type": "Asset", "closed": true},
      // {"document_type": "Stock Entry", "closed": true},
  ];
  void _addRowClosedDoc() {
    //
    // ClosedDocData = [
    //   {"document_type": "Sales Invoice", "closed": true},
    //   {"document_type": "Purchase Invoice", "closed": true},
    //   {"document_type": "Journal Entry", "closed": true},
    //   {"document_type": "Payroll Entry", "closed": true},
    //   {"document_type": "Bank Clearance", "closed": true},
    //   {"document_type": "Asset", "closed": true},
    //   {"document_type": "Stock Entry", "closed": true},
    // ];
    // Clear the existing row list
    //_rowListClosedDoc.clear();
    if (addItemStatus==true){
      ClosedDocData.add({
        "document_type": "",
        "closed": false
      });
    }
    //ClosedDocData.add({"document_type": "", "closed": false});
    _rowListClosedDoc.clear();
    // Add rows to the data table
    setState(() {
      for (int i = 0; i < ClosedDocData.length; i++) {
        bool isPredefined = i < predefinedRowCount;

        _rowListClosedDoc.add(DataRow(cells: <DataCell>[
          DataCell(Center(child: Text(i.toString()))), // Serial number
          DataCell(Center(child: Text(ClosedDocData[i]['document_type']))),
          DataCell(
            Center(
              child: Checkbox(
                value: ClosedDocData[i]['closed'] ?? false,
                onChanged: (newValue) {
                  setState(() {
                    ClosedDocData[i]['closed'] = newValue;
                  });
                },
              ),
            ),
          ),
          DataCell(
            showEditIcon: true,
            onTap: () async {
              SharedPreferences prefs = await SharedPreferences.getInstance();
      if (isPredefined) {
        prefs.setBool('editAddOn', true);
        prefs.setBool('createAddOn', false);
      }else {
        prefs.setBool('editAddOn', false);
        prefs.setBool('createAddOn', true);
      }
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AddClosedDoc(ClosedDocData: ClosedDocData, index: i),
                ),
              ).then((value) {
                setState(() {
                  _updateClosedDocList(i);
                });
              });
            },
             Center(child: Text('Edit')),
          ),
        ]));
      }
      addItemStatus = true;
      print(_rowListClosedDoc.length);
    });
  }

  _updateClosedDocList(int position) {
    print(ClosedDocData);

    setState(() {
      _rowListClosedDoc.clear();
      for (int i = 0; i < ClosedDocData.length; i++) {
        _rowListClosedDoc.add(DataRow(cells: <DataCell>[
          DataCell(Center(child: Text(i.toString()))),
          DataCell(Center(child: Text(ClosedDocData[i]['document_type']))),
          DataCell(
            Center(
              child: Checkbox(
                value: ClosedDocData[i]['closed'] ?? false, // Use Checkbox widget for 'closed' field
                onChanged: (newValue) {
                  setState(() {
                    ClosedDocData[i]['closed'] = newValue; // Update the 'closed' field with new value
                  });
                },
              ),
            ),
          ),          // DataCell(Center(child: Text(ClosedDocData[i]['link_title']))),

          DataCell(showEditIcon: true, onTap: () async {
            SharedPreferences prefs = await SharedPreferences.getInstance();
            prefs.setBool('editAddOn', true);
            prefs.setBool('createAddOn', false);

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    AddClosedDoc(ClosedDocData: ClosedDocData, index: i),
              ),
            ).then((value) {
              setState(() {
                _updateClosedDocList(i);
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
    ClosedDocData = [
      {"document_type": "Sales Invoice", "closed": true},
      {"document_type": "Purchase Invoice", "closed": true},
      {"document_type": "Journal Entry", "closed": true},
      {"document_type": "Payroll Entry", "closed": true},
      {"document_type": "Bank Clearance", "closed": true},
      {"document_type": "Asset", "closed": true},
      {"document_type": "Stock Entry", "closed": true},
    ];
    predefinedRowCount = ClosedDocData.length;
    _addRowClosedDoc();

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
      PeriodName.text = accountingPeriodModel?.data?.response?[itemNumber].periodName ?? "";
      //initialAddressType = accountingPeriodModel?.data?.response?[itemNumber].addressType ?? "";
      //AddressLine.text = accountingPeriodModel?.data?.response?[itemNumber].addressLine1 ?? "";
      StartDate = accountingPeriodModel?.data?.response?[itemNumber].startDate ?? "";
      EndDate = accountingPeriodModel?.data?.response?[itemNumber].endDate ?? "";

      //getReference();
      getClosedDocumentTable();

    }

    print(strEditStatus);
    print(strCreateStatus);
    print(strToken);
    print(strUserID);
    print(strCompany);

    setState(() {});
  }

  AccountingPeriodTableModel? accountingPeriodTableModel;
  Future<void> getClosedDocumentTable() async {

    APIService service=APIService();
    String forname='Accounting Period';
    Response response= await service.getDataItem(strToken, strUserID,forname,accountingPeriodModel?.data?.response?[itemNumber].name??'');
    try {
      accountingPeriodTableModel = AccountingPeriodTableModel.fromJson(response.data);
      //Navigator.pop(context);
      setState(() {
        //  print(response.data);
        print('Check Length');
        print(accountingPeriodTableModel?.data?.response?.closedDocuments?.length);
        if(accountingPeriodTableModel?.data?.response?.closedDocuments?.length!=0&&accountingPeriodTableModel?.data?.response?.closedDocuments?.length!=null){
          _isLoading = false;
          int num=accountingPeriodTableModel?.data?.response?.closedDocuments?.length??0;
          //Clear existing Document type
          ClosedDocData.clear();

          for(int i=0;i<num;i++){
            // if (accountingPeriodTableModel?.data?.response?.closedDocuments?[i].closed == 1) {
            //   checkBuy = true;
            // } else {
            //   checkBuy = false;
            // }
            ClosedDocData.add({
              "document_type": accountingPeriodTableModel?.data?.response?.closedDocuments?[i].documentType??'',
              "closed": accountingPeriodTableModel?.data?.response?.closedDocuments?[i].closed == 1,

            });
          }

          _rowListClosedDoc.clear();
          setState(() {
            for (int i = 0; i < ClosedDocData.length; i++) {
              _rowListClosedDoc.add(DataRow(cells: <DataCell>[
                DataCell(Center(child: Text(i.toString()))), //s sno
                DataCell(Center(child: Text(ClosedDocData[i]['document_type']))),
                DataCell(
                  Center(
                    child: Checkbox(
                      value: ClosedDocData[i]['closed'] ?? false, // Use Checkbox widget for 'closed' field
                      onChanged: (newValue) {
                        setState(() {
                          ClosedDocData[i]['closed'] = newValue; // Update the 'closed' field with new value
                        });
                      },
                    ),
                  ),
                ),

                DataCell(showEditIcon: true, onTap: () async {
                  SharedPreferences prefs = await SharedPreferences.getInstance();
                  prefs.setBool('editAddOn', true);
                  prefs.setBool('createAddOn', false);

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          AddClosedDoc(ClosedDocData: ClosedDocData, index: i),
                    ),
                  ).then((value) {
                    setState(() {
                      _updateClosedDocList(i);
                    });
                  });
                }, Center(child: Text('Edit'))),
              ]));
            }
            print(_rowListClosedDoc.length);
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
        //fromDate = transactionDate.toString();
         if (status == 1) {
          StartDate = transactionDate.toString();
        } else {
          EndDate = transactionDate.toString();
        }
      });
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

    print(BaseURL.deleteItem);

    var body = {
      "sid": strToken,
      "user_id": strUserID,
      "data": {
        "name": accountingPeriodModel?.data?.response?[itemNumber].name ?? "",
        "doctype": "Accounting Period",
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
          msg: 'Accounting Period Deleted',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
        Navigator.of(context).pop();
      } else {
        Fluttertoast.showToast(
          msg: "Cannot Delete Accounting Period Is Linked",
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

    print(BaseURL.updateAccountingPeriod);

    var body = {
      "sid": strToken,
      "user_id": strUserID,
      "data": {
        "name": accountingPeriodModel?.data?.response?[itemNumber].name ?? "",
        //"period_name": PeriodName.text,
        "start_date":StartDate,
        "end_date":EndDate,
        "company": strCompany,
        "closed_documents":ClosedDocData,


      },
    };
    print(body);

    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.updateAccountingPeriod,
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
          msg: 'Accounting Period Updated',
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

    print(BaseURL.createAccountingPeriod);

    var body = {
      "sid": strToken,
      "user_id": strUserID,
      "data": {
        // "name": ItemTaxTemplateModel?.data?.response?[itemNumber].name ?? "",
        "period_name": PeriodName.text,
        "start_date":StartDate,
        "end_date":EndDate,
        "company": strCompany,
        "closed_documents":ClosedDocData,

      },
    };

    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.createAccountingPeriod,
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
          msg: 'Accounting Period Created',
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
              'Create Accounting Period',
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
                              controller: PeriodName,
                              readOnly: strEditStatus,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide:
                                      BorderSide(color: kBlackColor)),
                                  labelText: 'Period Name'),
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
                                      labelText: StartDate),
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 20.0),


                          GestureDetector(
                            onTap: () {
                              _selectDate(context, 2);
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
                                      labelText: EndDate),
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
                                        'Closed Documents',
                                        style: TextStyle(
                                          fontSize: 18,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                        ), //Textstyle
                                      ),
                                    ), //Text
                                  //Text
                                    const SizedBox(
                                      height: 10,
                                    ),//SizedBox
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
                                                label: Container(
                                                  child: Text('Document Type'),
                                                ),
                                              ),
                                              DataColumn(
                                                label: Text('Closed'),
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
                                            rows: _rowListClosedDoc)
                                    ),//Text
                                    const SizedBox(
                                      height: 10,
                                    ),

                                    Row(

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
                                                  _addRowClosedDoc();
                                                });

                                              },
                                            ),
                                          ),
                                        ),
                                        const SizedBox(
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
                                                    borderRadius: BorderRadius.circular(25)),
                                              ),
                                              onPressed: () {

                                                setState(() {
                                                  _rowListClosedDoc.removeLast();
                                                  ClosedDocData.removeLast();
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
                                    'Create Accounting Period',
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
