import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:erp_next_app/screens/Accounts/AddSalesTarget.dart';
import 'package:erp_next_app/screens/Items%20And%20Pricing/models/ItemDetailGroupModel.dart';
import 'package:erp_next_app/screens/Items%20And%20Pricing/models/ItemGroupModel.dart';
import 'package:erp_next_app/screens/Settings/AddEmailContact.dart';
import 'package:erp_next_app/screens/Settings/VehicleList.dart';

import 'package:erp_next_app/screens/Settings/models/WarehouseListModel.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../Helpers/constant.dart';
import '../../services/BaseURL.dart';
import 'package:http/http.dart' as http;

import 'AddDriverLicense.dart';
import 'models/DriverListModel.dart';

class CreateDriver extends StatefulWidget {
  final DriverListModel? itemGroupModel;
  final int? index;
  const CreateDriver({super.key,@required this.itemGroupModel, @required this.index});

  @override
  State<CreateDriver> createState() => _CreateDriverState(this.itemGroupModel, this.index);
}

class _CreateDriverState extends State<CreateDriver> {
  DriverListModel? itemGroupModel;
  int? index;
  _CreateDriverState(this.itemGroupModel, this.index);


  late var FullName = TextEditingController();
  //late var Transpoter = TextEditingController();


  String strToken = '';
  String strCompany = '';
  String strUserID = '';
  bool strEditStatus = false;
  bool strCreateStatus = false;
  var itemNumber;


  var StatusTypeListName = ['Status','Active','Suspended','Left'];
  var StatusTypeListId = [
    '99',
  ];

  String initialStatusType = 'Status';
  String StatusTypeId = '99';


  var NamingTypeListName = ['HR-DRI-.YYYY.-'];
  var NamingTypeListId = [
    '99',
  ];

  String initialNamingType = 'HR-DRI-.YYYY.-';
  String NamingTypeId = '99';
  @override
  void initState() {
    super.initState();
    getStringValuesSF();
  }





  List<DataRow> _rowListDLicense = [];
  List<Map<String, dynamic>> DLicenseData = [];
  void _addRowReference() {
    DLicenseData.add({
      "driver_license_class":"",
      "description":"",
      "issuing_date":"",
      "expiry_date":"",
    });
    _rowListDLicense.clear();
    setState(() {
      for (int i = 0; i < DLicenseData.length; i++) {
        _rowListDLicense.add(DataRow(cells: <DataCell>[
          DataCell(Center(child: Text(i.toString()))), //s sno
          DataCell(Center(child: Text(DLicenseData[i]['driver_license_class']))),
          DataCell(Center(child: Text(DLicenseData[i]['description']))),
          DataCell(Center(child: Text(DLicenseData[i]['issuing_date']))),
          DataCell(Center(child: Text(DLicenseData[i]['expiry_date']))),

          DataCell(showEditIcon: true, onTap: () async {
            SharedPreferences prefs = await SharedPreferences.getInstance();
            prefs.setBool('editAddOn', false);
            prefs.setBool('createAddOn', true);

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    AddDriverLicense(DLicenseData: DLicenseData, index: i),
              ),
            ).then((value) {
              setState(() {
                updateDriverLicense(i);
              });
            });
          }, Center(child: Text('Edit'))),
        ]));
      }
      print(_rowListDLicense.length);
    });
  }
  updateDriverLicense(int position) {
    print(DLicenseData);

    setState(() {
      _rowListDLicense.clear();
      for (int i = 0; i < DLicenseData.length; i++) {
        _rowListDLicense.add(DataRow(cells: <DataCell>[
          DataCell(Center(child: Text(i.toString()))),
          DataCell(Center(child: Text(DLicenseData[i]['driver_license_class']))),
          DataCell(Center(child: Text(DLicenseData[i]['description']))),
          DataCell(Center(child: Text(DLicenseData[i]['issuing_date']))),
          DataCell(Center(child: Text(DLicenseData[i]['expiry_date']))),


          DataCell(showEditIcon: true, onTap: () async {
            SharedPreferences prefs = await SharedPreferences.getInstance();
            prefs.setBool('editAddOn', true);
            prefs.setBool('createAddOn', false);

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    AddDriverLicense(DLicenseData: DLicenseData, index: i),
              ),
            ).then((value) {
              setState(() {
                updateDriverLicense(i);
              });
            });
          }, Center(child: Text('Edit'))),
        ]));
      }
    });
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
      FullName.text = itemGroupModel?.data?.response?[itemNumber].fullName ?? "";
      //Transpoter.text = itemGroupModel?.data?.response?[itemNumber].transporter ?? "";
      initialStatusType = itemGroupModel?.data?.response?[itemNumber].status ?? "";

    }

    print(strEditStatus);
    print(strCreateStatus);
    print(strToken);
    print(strUserID);
    print(strCompany);

    setState(() {});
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
        "name": itemGroupModel?.data?.response?[itemNumber].name ?? "",
        "doctype": "Driver",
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
          msg: 'Driver Deleted',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
        Navigator.of(context).pop();
      } else {
        Fluttertoast.showToast(
          msg: "Cannot Delete Driver Is Linked",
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

    print(BaseURL.updateDriver);

    var body = {
      "sid": strToken,
      "user_id": strUserID,
      "data": {
        "name": itemGroupModel?.data?.response?[itemNumber].name ?? "",
        "full_name": FullName.text,

        "status":initialStatusType,



      },
    };
    print(body);

    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.updateDriver,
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
          msg: 'Driver Updated',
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

    print(BaseURL.createDriver);

    var body = {
      "sid": strToken,
      "user_id": strUserID,
      "data": {
        "name": itemGroupModel?.data?.response?[itemNumber].name ?? "",
        "full_name": FullName.text,
        "status":initialStatusType,

      },
    };

    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.createDriver,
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
          msg: 'Driver Created',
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
              'Create Driver',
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
                padding: EdgeInsets.only(top: 40),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(
                            top: 20.0, left: 20.0, right: 20.0, bottom: 20.0),
                        child: Column(children: [


                            // Padding(
                            //   padding: const EdgeInsets.only(left: 8.0),
                            //   child: Align(
                            //     alignment: Alignment.topLeft,
                            //     child: Text(
                            //       'Series',
                            //       style: TextStyle(
                            //         fontSize: 18,
                            //         color: Colors.black,
                            //         fontWeight: FontWeight.w400,
                            //       ), //Textstyle
                            //     ),
                            //   ),
                            // ),



                          // Container(
                          //   padding: EdgeInsets.symmetric(horizontal: 10),
                          //   decoration: BoxDecoration(
                          //       color: Colors.white,
                          //       border: Border.all(color: Colors.black38),
                          //       borderRadius:
                          //       BorderRadius.all(Radius.circular(3))),
                          //   margin: EdgeInsets.symmetric(horizontal: 0),
                          //   child: DropdownButtonHideUnderline(
                          //     child: DropdownButton(
                          //       isExpanded: true,
                          //       iconEnabledColor: Colors.white,
                          //       style: TextStyle(
                          //           color: Colors.black, fontSize: 16),
                          //       dropdownColor: Colors.white,
                          //       focusColor: Colors.black,
                          //       value: initialNamingType,
                          //       icon: Icon(
                          //         Icons.keyboard_arrow_down,
                          //         color: Colors.black,
                          //       ),
                          //       items: NamingTypeListName.map((String items) {
                          //         return DropdownMenuItem(
                          //             value: items, child: Text(items));
                          //       }).toList(),
                          //       onChanged: (String? newValue) {
                          //         setState(() {
                          //           initialNamingType = newValue ?? '';
                          //
                          //           for (int i = 0;
                          //           i < NamingTypeListName.length;
                          //           i++) {
                          //             if (NamingTypeListName == NamingTypeListName[i]) {
                          //               NamingTypeId = NamingTypeListId[i];
                          //             }
                          //           }
                          //           print(initialNamingType);
                          //           print(NamingTypeId);
                          //         });
                          //       },
                          //     ),
                          //   ),
                          // ),
                          //
                          // const SizedBox(height: 20.0),


                          Container(
                            height: 50,
                            child: TextField(
                              controller: FullName,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide:
                                      BorderSide(color: kBlackColor)),
                                  labelText: 'Full Name'),
                            ),
                          ),


                          const SizedBox(height: 20.0),



                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 10),
                            decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(color: Colors.black38),
                                borderRadius:
                                BorderRadius.all(Radius.circular(3))),
                            margin: EdgeInsets.symmetric(horizontal: 0),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton(
                                isExpanded: true,
                                iconEnabledColor: Colors.white,
                                style: TextStyle(
                                    color: Colors.black, fontSize: 16),
                                dropdownColor: Colors.white,
                                focusColor: Colors.black,
                                value: initialStatusType,
                                icon: Icon(
                                  Icons.keyboard_arrow_down,
                                  color: Colors.black,
                                ),
                                items: StatusTypeListName.map((String items) {
                                  return DropdownMenuItem(
                                      value: items, child: Text(items));
                                }).toList(),
                                onChanged: (String? newValue) {
                                  setState(() {
                                    initialStatusType = newValue ?? '';

                                    for (int i = 0;
                                    i < StatusTypeListName.length;
                                    i++) {
                                      if (StatusTypeListName == StatusTypeListName[i]) {
                                        StatusTypeId = StatusTypeListId[i];
                                      }
                                    }
                                    print(initialStatusType);
                                    print(StatusTypeId);
                                  });
                                },
                              ),
                            ),
                          ),

                          // const SizedBox(height: 20.0),
                          //
                          // Container(
                          //   height: 50,
                          //   child: TextField(
                          //     controller: Transpoter,
                          //     decoration: InputDecoration(
                          //         border: OutlineInputBorder(
                          //             borderSide:
                          //             BorderSide(color: kBlackColor)),
                          //         labelText: 'Transpoter'),
                          //   ),
                          // ),

                          const SizedBox(height: 20.0),

                          // Container(
                          //   height: 50,
                          //   child: TextField(
                          //     //controller: Transpoter,
                          //     decoration: InputDecoration(
                          //         border: OutlineInputBorder(
                          //             borderSide:
                          //             BorderSide(color: kBlackColor)),
                          //         labelText: 'Name'),
                          //   ),
                          // ),
                          //
                          // const SizedBox(height: 20.0),




                          // Card(
                          //   elevation: 1,
                          //   //color: Colors.greenAccent[100],
                          //   child: SizedBox(
                          //     width: MediaQuery.of(context).size.width,
                          //     // height: 500,
                          //     child: Padding(
                          //       padding: const EdgeInsets.all(10.0),
                          //       child: Column(
                          //         children: [
                          //           //SizedBox
                          //           const Align(
                          //             alignment: Alignment.topLeft,
                          //             child: Text(
                          //               'Driving License Categories',
                          //               style: TextStyle(
                          //                 fontSize: 20,
                          //                 color: Colors.black,
                          //                 fontWeight: FontWeight.w500,
                          //               ), //Textstyle
                          //             ),
                          //           ), //Text
                          //           // const SizedBox(
                          //           //   height: 10,
                          //           // ),
                          //           // const Align(
                          //           //   alignment: Alignment.topLeft,
                          //           //   child: Text(
                          //           //     'Driving License Categories',
                          //           //     style: TextStyle(
                          //           //       fontSize: 15,
                          //           //       color: Colors.black,
                          //           //       fontWeight: FontWeight.w500,
                          //           //     ), //Textstyle
                          //           //   ),
                          //           // ), //Text
                          //           const SizedBox(
                          //             height: 10,
                          //           ),//SizedBox
                          //           SingleChildScrollView(
                          //               scrollDirection: Axis.horizontal,
                          //               child: DataTable(
                          //                   showCheckboxColumn: false,
                          //                   sortAscending: true,
                          //                   border: const TableBorder(
                          //                     top:  BorderSide(width: 1,color: Colors.grey),
                          //                     left:  BorderSide(width: 1,color: Colors.grey),
                          //                     right:  BorderSide(width: 1,color: Colors.grey),
                          //                     bottom:  BorderSide(width: 1,color: Colors.grey),
                          //                     verticalInside:  BorderSide(width: 1,color: Colors.grey),
                          //
                          //                   ),
                          //                   columns: [
                          //                     DataColumn(
                          //                       label: Text('No'),
                          //                     ),
                          //
                          //                     DataColumn(
                          //                       label: Container(
                          //                         child: Text('Driver licence class'),
                          //                       ),
                          //                     ),
                          //                     DataColumn(
                          //                       label: Text('Description'),
                          //                     ),
                          //                     DataColumn(
                          //                       label: Text('Issuing Date'),
                          //                     ),
                          //                     DataColumn(
                          //                       label: Text('Expiry Date'),
                          //                     ),
                          //                     DataColumn(
                          //                       label: IconButton(
                          //                         iconSize: 20,
                          //                         icon: const Icon(Icons.settings,color: Colors.black26,),
                          //                         onPressed: () {
                          //                           // ...
                          //                         },
                          //                       ),
                          //                     ),
                          //                   ],
                          //                   rows: _rowListDLicense)
                          //           ),//Text
                          //           const SizedBox(
                          //             height: 10,
                          //           ),
                          //
                          //           Row(
                          //
                          //             children: [
                          //               Padding(
                          //                 padding: EdgeInsets.only(top: 30),
                          //                 child: Container(
                          //                   // Your Button
                          //                   height: 40,
                          //                   width: 100,
                          //                   child: ElevatedButton(
                          //                     child: const Text(
                          //                       'Add',
                          //                       style: TextStyle(
                          //                         fontSize: 15,
                          //                         color: Colors.white,
                          //                         fontFamily: 'OpenSans',
                          //                         fontWeight: FontWeight.w600,
                          //                       ),
                          //                     ),
                          //                     style: ElevatedButton.styleFrom(
                          //                       // primary: Colors.purple,
                          //                       primary: Colors.grey,
                          //                       shape: RoundedRectangleBorder(
                          //                           borderRadius: BorderRadius.circular(25)),
                          //                     ),
                          //                     onPressed: () {
                          //                       setState(() {
                          //                         _addRowReference();
                          //                       });
                          //
                          //                     },
                          //                   ),
                          //                 ),
                          //               ),
                          //               const SizedBox(
                          //                 width: 10,
                          //               ),
                          //               Padding(
                          //                 padding: EdgeInsets.only(top: 30),
                          //                 child: Container(
                          //                   // Your Button
                          //                   height: 40,
                          //                   width: 110,
                          //                   child: ElevatedButton(
                          //                     child: const Text(
                          //                       'Remove',
                          //                       style: TextStyle(
                          //                         fontSize: 15,
                          //                         color: Colors.white,
                          //                         fontFamily: 'OpenSans',
                          //                         fontWeight: FontWeight.w600,
                          //                       ),
                          //                     ),
                          //                     style: ElevatedButton.styleFrom(
                          //                       // primary: Colors.purple,
                          //                       primary: Colors.grey,
                          //                       shape: RoundedRectangleBorder(
                          //                           borderRadius: BorderRadius.circular(25)),
                          //                     ),
                          //                     onPressed: () {
                          //
                          //                       setState(() {
                          //                         _rowListDLicense.removeLast();
                          //                         DLicenseData.removeLast();
                          //                       });
                          //
                          //                     },
                          //                   ),
                          //                 ),
                          //               ),
                          //
                          //             ],
                          //           )//SizedBox
                          //
                          //         ],
                          //       ), //Column
                          //     ), //Padding
                          //   ), //SizedBox
                          // ),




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
                                    'Add Driver',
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
