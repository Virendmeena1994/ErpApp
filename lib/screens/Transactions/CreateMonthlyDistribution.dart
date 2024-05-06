import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:erp_next_app/screens/Transactions/Model/FiscalYearDropdownModel.dart';
import 'package:erp_next_app/screens/Transactions/Model/MonthlyDistTableModel.dart';
import 'package:erp_next_app/screens/Transactions/Model/MonthlyDistributionModel.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Helpers/constant.dart';
import '../../helpers/APIService.dart';
import '../../services/BaseURL.dart';
import 'AddMonthlyDistPercent.dart';

class CreateMonthlyDistribution extends StatefulWidget {
  final MonthlyDistributionModel? monthlyDistributionModel;
  final int? index;
  const CreateMonthlyDistribution({super.key,@required this.monthlyDistributionModel,@required this.index});

  @override
  State<CreateMonthlyDistribution> createState() => _CreateMonthlyDistributionState(this.monthlyDistributionModel, this.index);
}

class _CreateMonthlyDistributionState extends State<CreateMonthlyDistribution> {
  MonthlyDistributionModel? monthlyDistributionModel;
  int? index;
  _CreateMonthlyDistributionState(this.monthlyDistributionModel,this.index);

  late var DistName = TextEditingController();

  String strToken = '';
  String strCompany = '';
  String strUserID = '';
  bool strEditStatus = false;
  bool strCreateStatus = false;
  var itemNumber;


  bool addItemStatus=false;
  int predefinedRowCount=0;
  List<DataRow> rowListMonthDist = [];
  List<Map<String, dynamic>> MonthDistData =
    [
    //   {"month": "January", "percentage_allocation": 18.333},
    //   {"month": "February", "percentage_allocation": 8.333},
    //   {"month": "March", "percentage_allocation": 8.333},
    //   {"month": "April", "percentage_allocation": 8.333},
    //   {"month": "May", "percentage_allocation": 8.333},
    //   {"month": "June", "percentage_allocation": 8.333},
    //   {"month": "July", "percentage_allocation": 8.333},
    //   {"month": "August", "percentage_allocation": 8.333},
    //   {"month": "September", "percentage_allocation": 8.333},
    //   {"month": "October", "percentage_allocation": 8.333},
    //   {"month": "November", "percentage_allocation": 8.333},
    //   {"month": "December", "percentage_allocation": 8.333}

  ];
  void _addRowMonthlyDist() {

    if (addItemStatus==true){
      MonthDistData.add(
          {"month": "",
            "percentage_allocation": "",}
      );
    }
    // Clear the existing row list
    rowListMonthDist.clear();
    // MonthDistData.add(
    //     {"month": "",
    //   "percentage_allocation": 0,}
    // );
    // Add rows to the data table
    setState(() {
      for (int i = 0; i < MonthDistData.length; i++) {
        rowListMonthDist.add(DataRow(cells: <DataCell>[
          DataCell(Center(child: Text((i ).toString()))), // Serial number
          DataCell(Center(child: Text(MonthDistData[i]['month']))),
          DataCell(Center(child: Text(MonthDistData[i]['percentage_allocation'].toString()))),

          DataCell(
            showEditIcon: true,
            onTap: () async {
              SharedPreferences prefs = await SharedPreferences.getInstance();
              if (i < predefinedRowCount) {
                prefs.setBool('editAddOn', true);
                prefs.setBool('createAddOn', false);
              }else {
                prefs.setBool('editAddOn', false);
                prefs.setBool('createAddOn', true);
              }

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AddMonthlyDistPercent(MonthDistData: MonthDistData, index: i),
                ),
              ).then((value) {
                setState(() {
                  __updateMonthlyDistList(i);
                });
              });
            },
            Center(child: Text('Edit')),
          ),
        ]));
      }
      addItemStatus = true;
    });
  }

  __updateMonthlyDistList(int position) {
    print(MonthDistData);

    setState(() {
      rowListMonthDist.clear();
      for (int i = 0; i < MonthDistData.length; i++) {
        rowListMonthDist.add(DataRow(cells: <DataCell>[
          DataCell(Center(child: Text(i.toString()))),
          DataCell(Center(child: Text(MonthDistData[i]['month']))),
          DataCell(Center(child: Text(MonthDistData[i]['percentage_allocation'].toString()))),
          // DataCell(Center(child: Text(MonthDistData[i]['link_title']))),

          DataCell(showEditIcon: true, onTap: () async {
            SharedPreferences prefs = await SharedPreferences.getInstance();
            prefs.setBool('editAddOn', true);
            prefs.setBool('createAddOn', false);

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    AddMonthlyDistPercent(MonthDistData: MonthDistData, index: i),
              ),
            ).then((value) {
              setState(() {
                __updateMonthlyDistList(i);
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
    MonthDistData = [
      {"month": "January", "percentage_allocation": 8.333},
      {"month": "February", "percentage_allocation": 8.333},
      {"month": "March", "percentage_allocation": 8.333},
      {"month": "April", "percentage_allocation": 8.333},
      {"month": "May", "percentage_allocation": 8.333},
      {"month": "June", "percentage_allocation": 8.333},
      {"month": "July", "percentage_allocation": 8.333},
      {"month": "August", "percentage_allocation": 8.333},
      {"month": "September", "percentage_allocation": 8.333},
      {"month": "October", "percentage_allocation": 8.333},
      {"month": "November", "percentage_allocation": 8.333},
      {"month": "December", "percentage_allocation": 8.333}
    ];
    predefinedRowCount = MonthDistData.length;
    _addRowMonthlyDist();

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
      DistName.text = monthlyDistributionModel?.data?.response?[itemNumber].name ?? "";

      initialUnit = monthlyDistributionModel?.data?.response?[itemNumber].fiscalYear ?? "";

      // getReference();
      getMonthlyDistributionTable();
    }

    print(strEditStatus);
    print(strCreateStatus);
    print(strToken);
    print(strUserID);
    print(strCompany);

    getFiscalYear();
    setState(() {});
  }
  
  MonthlyDistTableModel? monthlyDistTableModel;
  Future<void> getMonthlyDistributionTable() async {

    APIService service=APIService();
    String forname='Monthly Distribution';
    Response response= await service.getDataItem(strToken, strUserID,forname,monthlyDistributionModel?.data?.response?[itemNumber].name??'');
    try {
      monthlyDistTableModel = MonthlyDistTableModel.fromJson(response.data);
      //Navigator.pop(context);
      setState(() {
        //  print(response.data);
        print('Check Length');
        print(monthlyDistTableModel?.data?.response?.percentages?.length);
        if(monthlyDistTableModel?.data?.response?.percentages?.length!=0&&monthlyDistTableModel?.data?.response?.percentages?.length!=null){
          _isLoading = false;
          int num=monthlyDistTableModel?.data?.response?.percentages?.length??0;
          //Clear existing Data Month and percetages
          MonthDistData.clear();

          for(int i=0;i<num;i++){
            MonthDistData.add({
              "month": monthlyDistTableModel?.data?.response?.percentages?[i].month??'',
              "percentage_allocation": monthlyDistTableModel?.data?.response?.percentages?[i].percentageAllocation??'',
              // "address": monthlyDistTableModel?.data?.response?.percentages?[i].address??'',
              // "lock": monthlyDistTableModel?.data?.response?.percentages?[i].lock.toString()??'',
              // "estimated_arrival": monthlyDistTableModel?.data?.response?.percentages?[i].estimatedArrival??'',
              // "lat": monthlyDistTableModel?.data?.response?.percentages?[i].lat.toString()??'',
              // "lng":monthlyDistTableModel?.data?.response?.percentages?[i].lng.toString()??'',

            });
          }

          rowListMonthDist.clear();
          setState(() {
            for (int i = 0; i < MonthDistData.length; i++) {
              rowListMonthDist.add(DataRow(cells: <DataCell>[
                DataCell(Center(child: Text(i.toString()))), //s sno
                DataCell(Center(child: Text(MonthDistData[i]['month']))),
                DataCell(Center(child: Text(MonthDistData[i]['percentage_allocation'].toString()))),

                DataCell(showEditIcon: true, onTap: () async {
                  SharedPreferences prefs = await SharedPreferences.getInstance();
                  prefs.setBool('editAddOn', true);
                  prefs.setBool('createAddOn', false);

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          AddMonthlyDistPercent(MonthDistData: MonthDistData, index: i),
                    ),
                  ).then((value) {
                    setState(() {
                      __updateMonthlyDistList(i);
                    });
                  });
                }, Center(child: Text('Edit'))),
              ]));
            }
            print(rowListMonthDist.length);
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





  String initialUnit = 'Fiscal Year';
  String unitId = '99';

  var unitListName = [
    'Fiscal Year',
  ];

  var unitListId = [
    '99',
  ];

  bool _isLoading=true;
  FiscalYearDropdownModel? fiscalYearDropdownModel;

  Future<void> getFiscalYear() async {
    print(BaseURL.getFiscalYear);
    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.getFiscalYear+'sid='+strToken,
        options: Options(
          followRedirects: false,
          validateStatus: (status) {
            return status! < 500;
          },
        )
    );
    try{
      print(response.data);
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        fiscalYearDropdownModel = FiscalYearDropdownModel.fromJson(response.data);
        setState(() {
          for(var i=0;i<fiscalYearDropdownModel!.data!.response!.length;i++){
            unitListName.add(fiscalYearDropdownModel?.data?.response?[i].label??'');
            unitListId.add(fiscalYearDropdownModel?.data?.response?[i].value??'');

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
        "name": monthlyDistributionModel?.data?.response?[itemNumber].name ?? "",
        "doctype": "Monthly Distribution",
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
          msg: 'Monthly Distribution Deleted',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
        Navigator.of(context).pop();
      } else {
        Fluttertoast.showToast(
          msg: "Cannot Delete Monthly Distribution Is Linked",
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

    print(BaseURL.updateMonthlyDistribution);

    var body = {
      "sid": strToken,
      "user_id": strUserID,
      "data": {
        "name": monthlyDistributionModel?.data?.response?[itemNumber].name ?? "",

        //"name": DistName.text,
        "fiscal_year":initialUnit,
        "company": strCompany,
        "percentages":MonthDistData,


      },
    };
    print(body);

    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.updateMonthlyDistribution,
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
          msg: 'Monthly Distribution Updated',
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

    print(BaseURL.createMonthlyDistribution);

    var body = {
      "sid": strToken,
      "user_id": strUserID,
      "data": {
         //"name": monthlyDistributionModel?.data?.response?[itemNumber].name ?? "",
        "distribution_id": DistName.text,
        "fiscal_year":initialUnit,
        "company": strCompany,
        "percentages":MonthDistData,

      },
    };

    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.createMonthlyDistribution,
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
          msg: 'Monthly Distribution Created',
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
              'Create Monthly Distribution',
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
                              controller: DistName,
                              readOnly: strEditStatus,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide:
                                      BorderSide(color: kBlackColor)),
                                  labelText: 'Distribution Name'),
                            ),
                          ),



                          const SizedBox(height: 20.0),


                        Container(

                              decoration: BoxDecoration(
                                  color: Colors.white,

                                  borderRadius: BorderRadius.all(Radius.circular(3))
                              ),
                              margin: EdgeInsets.symmetric(horizontal: 0),
                              child: DropdownSearch<String>(
                                items: unitListName,
                                popupProps: PopupProps.menu(
                                  showSearchBox: true,
                                ),
                                dropdownButtonProps: DropdownButtonProps(color: Colors.black,),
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
                                        'Monthly Distribution Percentages',
                                        style: TextStyle(
                                          fontSize: 17,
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
                                                  child: Text('Month'),
                                                ),
                                              ),
                                              DataColumn(
                                                label: Text('Percentage Allocation'),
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
                                            rows: rowListMonthDist)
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
                                                  _addRowMonthlyDist();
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
                                                  rowListMonthDist.removeLast();
                                                  MonthDistData.removeLast();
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
                                    'Create Monthly Distribution',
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
