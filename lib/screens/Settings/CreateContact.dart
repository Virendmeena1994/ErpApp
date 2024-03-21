import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:erp_next_app/screens/Accounts/AddSalesTarget.dart';
import 'package:erp_next_app/screens/Items%20And%20Pricing/models/ItemDetailGroupModel.dart';
import 'package:erp_next_app/screens/Items%20And%20Pricing/models/ItemGroupModel.dart';
import 'package:erp_next_app/screens/Settings/AddEmailContact.dart';
import 'package:erp_next_app/screens/Settings/models/ContactReferenceAddModel.dart';

import 'package:erp_next_app/screens/Settings/models/WarehouseListModel.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../Helpers/constant.dart';
import '../../helpers/APIService.dart';
import '../../services/BaseURL.dart';
import 'package:http/http.dart' as http;

import 'AddItemAttributeValue.dart';
import 'AddNumberContact.dart';
import 'AddRefrenceContact.dart';
import 'models/ContactListModel.dart';

class CreateContact extends StatefulWidget {
  final ContactListModel? itemGroupModel;
  final int? index;
  const CreateContact({super.key,@required this.itemGroupModel, @required this.index});

  @override
  State<CreateContact> createState() => _CreateContactState(this.itemGroupModel, this.index);
}

class _CreateContactState extends State<CreateContact> {
  ContactListModel? itemGroupModel;
  int? index;
  _CreateContactState(this.itemGroupModel, this.index);

  late var FirstName = TextEditingController();
  late var MidName = TextEditingController();
  late var LastName = TextEditingController();
  late var Email = TextEditingController();


  String strToken = '';
  String strCompany = '';
  String strUserID = '';
  bool strEditStatus = false;
  bool strCreateStatus = false;
  var itemNumber;



  var AddressTypeListName = ['Status','Passive','Open','Replied'];
  var AddressTypeListId = [
    '99',
  ];

  String initialAddressType = 'Status';
  String AddressTypeId = '99';



  List<DataRow> _rowList = [];
  List<Map<String, dynamic>> emailData = [];

  void _addRow() {
    emailData.add({

      "email_id": "",
      "is_primary": false,

    });
    _rowList.clear();
    setState(() {
      for (int i = 0; i < emailData.length; i++) {
        _rowList.add(DataRow(cells: <DataCell>[
          DataCell(Center(child: Text(i.toString()))), //s sno
          DataCell(Center(child: Text(emailData[i]['email_id']))),
          DataCell(Center(child: Checkbox(
            value: emailData[i]['is_primary'],
            onChanged: (newValue) {
              setState(() {
                emailData[i]['is_primary'] = newValue ?? false;
              });
            },
          ))),
          DataCell(showEditIcon: true, onTap: () async {
            SharedPreferences prefs = await SharedPreferences.getInstance();
            prefs.setBool('editAddOn', false);
            prefs.setBool('createAddOn', true);

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    AddEmailContact(emailData: emailData, index: i),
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
    print(emailData);

    setState(() {
      _rowList.clear();
      for (int i = 0; i < emailData.length; i++) {
        _rowList.add(DataRow(cells: <DataCell>[
          DataCell(Center(child: Text(i.toString()))), //s sno
          DataCell(Center(child: Text(emailData[i]['email_id']))),
          DataCell(Center(child: Checkbox(
            value: emailData[i]['is_primary'],
            onChanged: (newValue) {
              setState(() {
                emailData[i]['is_primary'] = newValue ?? false;
              });
            },
          ))),

          DataCell(showEditIcon: true, onTap: () async {
            SharedPreferences prefs = await SharedPreferences.getInstance();
            prefs.setBool('editAddOn', true);
            prefs.setBool('createAddOn', false);

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    AddEmailContact(emailData: emailData, index: i),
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





  List<DataRow> _rowListContact = [];
  List<Map<String, dynamic>> ContactData = [];
  void _addRowContact() {
    ContactData.add({

      "number": "",
      "is_primary_phone": false,
      "is_primary_mobile": false,

    });
    _rowListContact.clear();
    setState(() {
      for (int i = 0; i < ContactData.length; i++) {
        _rowListContact.add(DataRow(cells: <DataCell>[
          DataCell(Center(child: Text(i.toString()))), //s sno
          DataCell(Center(child: Text(ContactData[i]['number']))),
          DataCell(Center(child: Checkbox(
            value: ContactData[i]['is_primary_phone'],
            onChanged: (newValue) {
              setState(() {
                ContactData[i]['is_primary_phone'] = newValue ?? false;
              });
            },
          ))),
          DataCell(Center(child: Checkbox(
            value: ContactData[i]['is_primary_mobile'],
            onChanged: (newValue) {
              setState(() {
                ContactData[i]['is_primary_mobile'] = newValue ?? false;
              });
            },
          ))),
          DataCell(showEditIcon: true, onTap: () async {
            SharedPreferences prefs = await SharedPreferences.getInstance();
            prefs.setBool('editAddOn', false);
            prefs.setBool('createAddOn', true);

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    AddNumberContact(ContactData: ContactData, index: i),
              ),
            ).then((value) {
              setState(() {
                updateContactList(i);
              });
            });
          }, Center(child: Text('Edit'))),
        ]));
      }
      print(_rowListContact.length);
    });
  }
  updateContactList(int position) {
    print(ContactData);

    setState(() {
      _rowListContact.clear();
      for (int i = 0; i < ContactData.length; i++) {
        _rowListContact.add(DataRow(cells: <DataCell>[
          DataCell(Center(child: Text(i.toString()))), //s sno
          DataCell(Center(child: Text(ContactData[i]['number']))),
          DataCell(Center(child: Checkbox(
            value: ContactData[i]['is_primary_phone'],
            onChanged: (newValue) {
              setState(() {
                ContactData[i]['is_primary_phone'] = newValue ?? false;
              });
            },
          ))),
          DataCell(Center(child: Checkbox(
            value: ContactData[i]['is_primary_mobile'],
            onChanged: (newValue) {
              setState(() {
                ContactData[i]['is_primary_mobile'] = newValue ?? false;
              });
            },
          ))),

          DataCell(showEditIcon: true, onTap: () async {
            SharedPreferences prefs = await SharedPreferences.getInstance();
            prefs.setBool('editAddOn', true);
            prefs.setBool('createAddOn', false);

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    AddNumberContact(ContactData: ContactData, index: i),
              ),
            ).then((value) {
              setState(() {
                updateContactList(i);
              });
            });
          }, Center(child: Text('Edit'))),
        ]));
      }
    });
  }








  List<DataRow> _rowListReference = [];
  List<Map<String, dynamic>> ReferenceData = [];
  void _addRowReference() {
    ReferenceData.add({
      "link_doctype":"",
      "link_name":"",
      "link_title":"",
    });
    _rowListReference.clear();
    setState(() {
      for (int i = 0; i < ReferenceData.length; i++) {
        _rowListReference.add(DataRow(cells: <DataCell>[
          DataCell(Center(child: Text(i.toString()))), //s sno
          DataCell(Center(child: Text(ReferenceData[i]['link_doctype']))),
          DataCell(Center(child: Text(ReferenceData[i]['link_name']))),
          DataCell(Center(child: Text(ReferenceData[i]['link_title']))),

          DataCell(showEditIcon: true, onTap: () async {
            SharedPreferences prefs = await SharedPreferences.getInstance();
            prefs.setBool('editAddOn', false);
            prefs.setBool('createAddOn', true);

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    AddReferenceContact(ReferenceData: ReferenceData, index: i),
              ),
            ).then((value) {
              setState(() {
                updateReferenceList(i);
              });
            });
          }, Center(child: Text('Edit'))),
        ]));
      }
      print(_rowListReference.length);
    });
  }
  updateReferenceList(int position) {
    print(ReferenceData);

    setState(() {
      _rowListReference.clear();
      for (int i = 0; i < ReferenceData.length; i++) {
        _rowListReference.add(DataRow(cells: <DataCell>[
          DataCell(Center(child: Text(i.toString()))),
          DataCell(Center(child: Text(ReferenceData[i]['link_doctype']))),
          DataCell(Center(child: Text(ReferenceData[i]['link_name']))),
          DataCell(Center(child: Text(ReferenceData[i]['link_title']))),

          DataCell(showEditIcon: true, onTap: () async {
            SharedPreferences prefs = await SharedPreferences.getInstance();
            prefs.setBool('editAddOn', true);
            prefs.setBool('createAddOn', false);

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    AddReferenceContact(ReferenceData: ReferenceData, index: i),
              ),
            ).then((value) {
              setState(() {
                updateReferenceList(i);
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
    strCompany = prefs.getString('company') ?? '';
    strEditStatus = prefs.getBool('editStatus') ?? false;
    strCreateStatus = prefs.getBool('createStatus') ?? false;

    if (strEditStatus == true) {
      itemNumber = index?.toInt() ?? 0;
      FirstName.text = itemGroupModel?.data?.response?[itemNumber].firstName ?? "";
      MidName.text = itemGroupModel?.data?.response?[itemNumber].middleName ?? "";
      LastName.text = itemGroupModel?.data?.response?[itemNumber].lastName ?? "";
      initialAddressType = itemGroupModel?.data?.response?[itemNumber].status ?? "";
      Email.text=itemGroupModel?.data?.response?[itemNumber].emailId??"";

      getReference();
    }

    print(strEditStatus);
    print(strCreateStatus);
    print(strToken);
    print(strUserID);
    print(strCompany);


    setState(() {});
  }


  ContactReferenceAddModel? getitemListModel;
  Future<void> getReference() async {

    APIService service=APIService();
    String forname='Contact';
    Response response= await service.getDataItem(strToken, strUserID,forname,itemGroupModel?.data?.response?[itemNumber].name??'');
    try {
      getitemListModel = ContactReferenceAddModel.fromJson(response.data);
      //Navigator.pop(context);
      setState(() {
        //  print(response.data);
        print('Check Length');
        print(getitemListModel?.data?.response?.links?.length);
        if(getitemListModel?.data?.response?.links?.length!=0&&getitemListModel?.data?.response?.links?.length!=null){

          int num=getitemListModel?.data?.response?.links?.length??0;


          for(int i=0;i<num;i++){

            ReferenceData.add({
              "link_doctype": getitemListModel?.data?.response?.links?[i].linkDoctype??'',
              "link_name": getitemListModel?.data?.response?.links?[i].linkName??'',
              "link_title":getitemListModel?.data?.response?.links?[i].linkTitle??'',

            });
          }

          _rowListReference.clear();
          setState(() {
            for (int i = 0; i < ReferenceData.length; i++) {
              _rowListReference.add(DataRow(cells: <DataCell>[
                DataCell(Center(child: Text(i.toString()))), //s sno
                DataCell(Center(child: Text(ReferenceData[i]['link_doctype']))),
                DataCell(Center(child: Text(ReferenceData[i]['link_name']))),
                DataCell(Center(child: Text(ReferenceData[i]['link_title']))),
                DataCell(showEditIcon: true, onTap: () async {
                  SharedPreferences prefs = await SharedPreferences.getInstance();
                  prefs.setBool('editAddOn', true);
                  prefs.setBool('createAddOn', false);

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          AddReferenceContact(ReferenceData: ReferenceData, index: i),
                    ),
                  ).then((value) {
                    setState(() {
                      updateReferenceList(i);
                    });
                  });
                }, Center(child: Text('Edit'))),
              ]));
            }
            print(_rowListReference.length);
          });
        }
        else{

          //itemNotFound = false;
        }

      });

    } on DioError catch (e) {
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
        "name": itemGroupModel?.data?.response?[itemNumber].name ?? "",
        "doctype": "Contact",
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
          msg: 'Contact Deleted',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
        Navigator.of(context).pop();
      } else {
        Fluttertoast.showToast(
          msg: "Cannot Delete Contact Is Linked",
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

    print(BaseURL.updateContact);

    var body = {
      "sid": strToken,
      "user_id": strUserID,
      "data": {
        "name": itemGroupModel?.data?.response?[itemNumber].name ?? "",
        "first_name":FirstName.text,
        "middle_name":MidName.text,
        "last_name":LastName.text,
        "status":initialAddressType,
        "company": strCompany,
        "links":ReferenceData,

      },
    };
    print(body);

    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.updateContact,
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
          msg: 'Contact Updated',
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

    print(BaseURL.createContact);

    var body = {
      "sid": strToken,
      "user_id": strUserID,
      "data": {
        //"name": itemGroupModel?.data?.response?[itemNumber].name ?? "",
        "first_name":FirstName.text,
        "middle_name":MidName.text,
        "last_name":LastName.text,
        "status":initialAddressType,
        "company": strCompany,
        "links":ReferenceData,


      },
    };

    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.createContact,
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
          msg: 'Contact Created',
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
              'Create Contact',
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
                padding: EdgeInsets.only(top: 20),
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
                              controller: FirstName,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide:
                                      BorderSide(color: kBlackColor)),
                                  labelText: 'First Name'),
                            ),
                          ),


                          const SizedBox(height: 20.0),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                child:
                              Container(
                                height: 50,
                                child: TextField(
                                  controller: MidName,
                                  decoration: InputDecoration(
                                      border: OutlineInputBorder(
                                          borderSide:
                                          BorderSide(color: kBlackColor)),
                                      labelText: 'Middle Name'),
                                ),
                              ),
                              ),
                              SizedBox(width: 10),
                              Expanded(
                                  child:
                                  Container(
                                    height: 50,
                                    child: TextField(
                                      controller: LastName,
                                      decoration: InputDecoration(
                                          border: OutlineInputBorder(
                                              borderSide:
                                              BorderSide(color: kBlackColor)),
                                          labelText: 'Last Name'),
                                    ),
                                  ),
                              )
                            ],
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
                                value: initialAddressType,
                                icon: Icon(
                                  Icons.keyboard_arrow_down,
                                  color: Colors.black,
                                ),
                                items: AddressTypeListName.map((String items) {
                                  return DropdownMenuItem(
                                      value: items, child: Text(items));
                                }).toList(),
                                onChanged: (String? newValue) {
                                  setState(() {
                                    initialAddressType = newValue ?? '';

                                    for (int i = 0;
                                    i < AddressTypeListName.length;
                                    i++) {
                                      if (AddressTypeListName == AddressTypeListName[i]) {
                                        AddressTypeId = AddressTypeListId[i];
                                      }
                                    }
                                    print(initialAddressType);
                                    print(AddressTypeId);
                                  });
                                },
                              ),
                            ),
                          ),


                          const SizedBox(height: 20.0),


                          // Container(
                          //   height: 50,
                          //   child: TextField(
                          //     controller: Email,
                          //     decoration: InputDecoration(
                          //         border: OutlineInputBorder(
                          //             borderSide:
                          //             BorderSide(color: kBlackColor)),
                          //         labelText: 'Email'),
                          //   ),
                          // ),



                          const SizedBox(height: 20.0),


                          //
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
                          //           const Align(
                          //             alignment: Alignment.topLeft,
                          //             child: Text(
                          //               'Contact Details',
                          //               style: TextStyle(
                          //                 fontSize: 22,
                          //                 color: Colors.black,
                          //                 fontWeight: FontWeight.w500,
                          //               ),
                          //             ),
                          //           ),
                          //           const SizedBox(
                          //             height: 15,
                          //           ),
                          //           // Employee Details Table Heading
                          //           const Align(
                          //             alignment: Alignment.topLeft,
                          //             child: Text(
                          //               'Email IDs',
                          //               style: TextStyle(
                          //                 fontSize: 18,
                          //                 color: Colors.black,
                          //                 fontWeight: FontWeight.w500,
                          //               ),
                          //             ),
                          //           ),
                          //           const SizedBox(
                          //             height: 10,
                          //           ),
                          //           SingleChildScrollView(
                          //             scrollDirection: Axis.horizontal,
                          //             child: DataTable(
                          //               showCheckboxColumn: false,
                          //               sortAscending: true,
                          //               border: const TableBorder(
                          //                 top: BorderSide(width: 1, color: Colors.grey),
                          //                 left: BorderSide(width: 1, color: Colors.grey),
                          //                 right: BorderSide(width: 1, color: Colors.grey),
                          //                 bottom: BorderSide(width: 1, color: Colors.grey),
                          //                 verticalInside: BorderSide(width: 1, color: Colors.grey),
                          //               ),
                          //               columns: [
                          //                 DataColumn(label: Text('No')),
                          //                 DataColumn(label: Container(child: Text('Email ID'))),
                          //                 DataColumn(label: Text('Is Primary')),
                          //                 DataColumn(
                          //                   label: IconButton(
                          //                     iconSize: 20,
                          //                     icon: const Icon(Icons.settings, color: Colors.black26,),
                          //                     onPressed: () {
                          //                       // ...
                          //                     },
                          //                   ),
                          //                 ),
                          //               ],
                          //               rows: _rowList,
                          //             ),
                          //           ),
                          //           const SizedBox(
                          //             height: 10,
                          //           ),
                          //
                          //           // Buttons for Employee Details Table
                          //           Row(
                          //             children: [
                          //               Padding(
                          //                 padding: EdgeInsets.only(top: 30),
                          //                 child: Container(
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
                          //                       primary: Colors.grey,
                          //                       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                          //                     ),
                          //                     onPressed: () {
                          //                       setState(() {
                          //                         _addRow(); // Function to add a new row
                          //                       });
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
                          //                       primary: Colors.grey,
                          //                       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                          //                     ),
                          //                     onPressed: () {
                          //                       setState(() {
                          //                         _rowList.removeLast(); // Function to remove the last row
                          //                         emailData.removeLast(); // Assuming you have a corresponding data list
                          //                       });
                          //                     },
                          //                   ),
                          //                 ),
                          //               ),
                          //             ],
                          //           ),
                          //
                          //           // Contact Numbers Table Heading
                          //           const SizedBox(
                          //             height: 20,
                          //           ),
                          //           const Align(
                          //             alignment: Alignment.topLeft,
                          //             child: Text(
                          //               'Contact Numbers',
                          //               style: TextStyle(
                          //                 fontSize: 18,
                          //                 color: Colors.black,
                          //                 fontWeight: FontWeight.w500,
                          //               ),
                          //             ),
                          //           ),
                          //           const SizedBox(
                          //             height: 10,
                          //           ),
                          //           SingleChildScrollView(
                          //             scrollDirection: Axis.horizontal,
                          //             child: DataTable(
                          //               showCheckboxColumn: false,
                          //               sortAscending: true,
                          //               border: const TableBorder(
                          //                 top: BorderSide(width: 1, color: Colors.grey),
                          //                 left: BorderSide(width: 1, color: Colors.grey),
                          //                 right: BorderSide(width: 1, color: Colors.grey),
                          //                 bottom: BorderSide(width: 1, color: Colors.grey),
                          //                 verticalInside: BorderSide(width: 1, color: Colors.grey),
                          //               ),
                          //               columns: [
                          //                 DataColumn(label: Text('No')),
                          //                 DataColumn(label: Container(child: Text('Email ID'))),
                          //                 DataColumn(label: Text('Is Primary Phone')),
                          //                 DataColumn(label: Text('Is Primary Mobile')),
                          //                 DataColumn(
                          //                   label: IconButton(
                          //                     iconSize: 20,
                          //                     icon: const Icon(Icons.settings, color: Colors.black26,),
                          //                     onPressed: () {
                          //                       // ...
                          //                     },
                          //                   ),
                          //                 ),
                          //               ],
                          //               rows: _rowListContact,
                          //             ),
                          //           ),
                          //           const SizedBox(
                          //             height: 10,
                          //           ),
                          //
                          //           // Buttons for Contact Numbers Table
                          //           Row(
                          //             children: [
                          //               Padding(
                          //                 padding: EdgeInsets.only(top: 30),
                          //                 child: Container(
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
                          //                       primary: Colors.grey,
                          //                       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                          //                     ),
                          //                     onPressed: () {
                          //                       setState(() {
                          //                         _addRowContact(); // Function to add a new row
                          //                       });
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
                          //                       primary: Colors.grey,
                          //                       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                          //                     ),
                          //                     onPressed: () {
                          //                       setState(() {
                          //                         _rowListReference.removeLast(); // Function to remove the last row
                          //                         ContactData.removeLast(); // Assuming you have a corresponding data list
                          //                       });
                          //                     },
                          //                   ),
                          //                 ),
                          //               ),
                          //             ],
                          //           ),
                          //         ],
                          //       ),
                          //     ),
                          //   ),
                          // ),
                          //
                          // const SizedBox(height: 20.0),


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
                                        'Reference',
                                        style: TextStyle(
                                          fontSize: 20,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                        ), //Textstyle
                                      ),
                                    ), //Text
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    const Align(
                                      alignment: Alignment.topLeft,
                                      child: Text(
                                        'Links',
                                        style: TextStyle(
                                          fontSize: 15,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                        ), //Textstyle
                                      ),
                                    ), //Text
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
                                                  child: Text('Link Document Type'),
                                                ),
                                              ),
                                              DataColumn(
                                                label: Text('Link Name'),
                                              ),
                                              DataColumn(
                                                label: Text('Link Title'),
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
                                            rows: _rowListReference)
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
                                                  _addRowReference();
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
                                                  _rowListReference.removeLast();
                                                  ReferenceData.removeLast();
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
                                    'Create Contact',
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
