import 'dart:convert';

import 'package:date_format/date_format.dart';
import 'package:dio/dio.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:erp_next_app/screens/Stock%20Request/AddItemMaterial.dart';
import 'package:erp_next_app/screens/Stock%20Request/Models/MaterialRequestAddItemsModel.dart';
import 'package:erp_next_app/screens/Stock%20Request/Models/MaterialRequestModel.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../helpers/constant.dart';
import '../../services/BaseURL.dart';

class CreateMaterialRequest extends StatefulWidget {
  final MaterialRequestModel? itemListModel;
  final int? index;
  const CreateMaterialRequest({Key? key,@required this.itemListModel,@required this.index}) : super(key: key);

  @override
  _CreateMaterialRequest createState() => _CreateMaterialRequest(this.itemListModel,this.index);
}

class _CreateMaterialRequest extends State<CreateMaterialRequest> {
  MaterialRequestModel? itemListModel;
  int? index;
  _CreateMaterialRequest(this.itemListModel,this.index);

  String initialValue = 'Select Series';
  String userTypeId = '99';

  String initialUnit = 'Purpose';
  String unitId = '99';

  String initialComp = 'Select Company';
  String compId = '99';

  bool checkTerms = false;
  bool _isLoading = true;

  String strLoginId = "";
  String strLoginUserType = "";

  var compListName = [
    'Select Company',
  ];

  var compListId = [
    '99',
  ];

  var itemListName = [
    'Select Series',
  ];

  var itemListId = [
    '99',
  ];

  var unitListName = [
    'Purpose',
    'Purchase',
    'Material Transfer',
    'Material Issue',
    'Manufacture',
    'Customer Provided',
  ];

  var unitListId = [
    '99',
    '98',
    '97',
    '96',
    '95',
    '94',
  ];
  DateTime selectedDate = DateTime.now();
  var transactionDate;
  String fromDate = 'Transaction Date';
  String strToken='';
  String strUserID='';
  bool strEditStatus=false;
  bool strCreateStatus=false;
  var itemNumber;

  MaterialRequestAddItemModel? addModel;
  List<Map<String,String>> itemData = [];
  List<DataRow> _rowList = [

  ];
  void _addRow() {

    itemData.add({ "item_code": "",
      "item_name": "",
      "required_by": "",
      "description": "",
      "quantity": "",
      "warehouse": "",
      "uom": "",
      "stock_uom": "",
      "conversion_factor": ""});

    var user = {};
    user["responses"] = itemData;


    print(jsonEncode(user));
    Map<String, dynamic> map = jsonDecode(jsonEncode(user));
    addModel = MaterialRequestAddItemModel.fromJson(map);
    _rowList.clear();
    print(addModel!.responses!);
    setState(() {

      for(int i=0;i<addModel!.responses!.length;i++){
        _rowList.add(
            DataRow(cells: <DataCell>[
              DataCell(Center(child: Text(i.toString()))), //s sno
              DataCell(Center(child: Text(addModel?.responses?[i].itemCode??''))),
              DataCell(Center(child: Text(addModel?.responses?[i].requiredBy??''))),
              DataCell(Center(child: Text(addModel?.responses?[i].quantity??''))),
              DataCell(Center(child: Text(addModel?.responses?[i].warehouse??''))),
              DataCell(Center(child: Text(addModel?.responses?[i].uom??''))),
              DataCell(
                  showEditIcon: true,
                  onTap: (){

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AddItemMaterial(addModel: addModel,index:i),
                      ),
                    ).then((value) {
                      updateList();
                    });
                  },
                  Center(child: Text('Edit'))),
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
    strToken= prefs.getString('userToken')??'';
    strUserID= prefs.getString('strUserID')??'';
    strEditStatus= prefs.getBool('editStatus')??false;
    strCreateStatus= prefs.getBool('createStatus')??false;

    if(strEditStatus==true){

      itemNumber = index?.toInt() ?? 0;
      fromDate = itemListModel?.data?.response?[itemNumber].transactionDate??"";
      initialUnit = itemListModel?.data?.response?[itemNumber].materialRequestType??"";

    }


    itemData.add({ "item_code": "",
      "item_name": "",
      "required_by": "",
      "description": "",
      "quantity": "",
      "warehouse": "",
      "uom": "",
      "stock_uom": "",
      "conversion_factor": ""});
    var user = {};
    user["responses"] = itemData;


    print(jsonEncode(user));
    Map<String, dynamic> map = jsonDecode(jsonEncode(user));
    addModel = MaterialRequestAddItemModel.fromJson(map);
    for(int i=0;i<addModel!.responses!.length;i++){
      _rowList.add(
          DataRow(cells: <DataCell>[
            DataCell(Center(child: Text(i.toString()))), //s sno
            DataCell(Center(child: Text(addModel?.responses?[i].itemCode??''))),
            DataCell(Center(child: Text(addModel?.responses?[i].requiredBy??''))),
            DataCell(Center(child: Text(addModel?.responses?[i].quantity??''))),
            DataCell(Center(child: Text(addModel?.responses?[i].warehouse??''))),
            DataCell(Center(child: Text(addModel?.responses?[i].uom??''))),
            DataCell(
                showEditIcon: true,
                onTap: (){
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => AddItemMaterial(addModel: addModel,index:i),
                    ),
                  ).then((value) {
                    updateList();
                  });
                },
                Center(child: Text('Edit'))),
          ]));

    }
    setState(() {

    });
  }

  updateList(){

    for(int i=0;i<addModel!.responses!.length;i++){
      _rowList.add(
          DataRow(cells: <DataCell>[
            DataCell(Center(child: Text(i.toString()))), //s sno
            DataCell(Center(child: Text(addModel?.responses?[i].itemCode??''))),
            DataCell(Center(child: Text(addModel?.responses?[i].requiredBy??''))),
            DataCell(Center(child: Text(addModel?.responses?[i].quantity??''))),
            DataCell(Center(child: Text(addModel?.responses?[i].warehouse??''))),
            DataCell(Center(child: Text(addModel?.responses?[i].uom??''))),
            DataCell(
                showEditIcon: true,
                onTap: (){
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => AddItemMaterial(addModel: addModel,index:i),
                    ),
                  ).then((value) {
                    updateList();
                  });
                },
                Center(child: Text('Edit'))),
          ]));

    }
    setState(() {

    });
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
              'Create Request',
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
                         /* Container(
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
                                value: initialValue,
                                icon: Icon(
                                  Icons.keyboard_arrow_down,
                                  color: Colors.black,
                                ),
                                items: itemListName.map((String items) {
                                  return DropdownMenuItem(
                                      value: items, child: Text(items));
                                }).toList(),
                                onChanged: (String? newValue) {
                                  setState(() {
                                    initialValue = newValue ?? '';

                                    for (int i = 0;
                                        i < itemListName.length;
                                        i++) {
                                      if (initialValue == itemListName[i]) {
                                        userTypeId = itemListId[i];
                                      }
                                    }
                                    print(initialValue);
                                    print(userTypeId);
                                  });
                                },
                              ),
                            ),
                          ),
                          const SizedBox(height: 20.0),*/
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
                          /*const SizedBox(height: 20.0),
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
                                value: initialComp,
                                icon: Icon(
                                  Icons.keyboard_arrow_down,
                                  color: Colors.black,
                                ),
                                items: compListName.map((String items) {
                                  return DropdownMenuItem(
                                      value: items, child: Text(items));
                                }).toList(),
                                onChanged: (String? newValue) {
                                  setState(() {
                                    initialComp = newValue ?? '';

                                    for (int i = 0;
                                        i < compListName.length;
                                        i++) {
                                      if (initialComp == compListName[i]) {
                                        compId = compListId[i];
                                      }
                                    }
                                    print(initialComp);
                                    print(compId);
                                  });
                                },
                              ),
                            ),
                          ),*/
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
                                              label: Container(
                                                child: Text('Item Code'),
                                              ),
                                            ),
                                            DataColumn(
                                              label: Text('Required'),
                                            ),
                                            DataColumn(
                                              label: Text('Quantity'),
                                            ),
                                            DataColumn(
                                              label: Text('Warehouse'),
                                            ),
                                            DataColumn(
                                              label: Text('UOM'),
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
                                            width: 110,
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
                                        const SizedBox(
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
                                                  print(_rowList.length);
                                                  if(_rowList.length<1){
                                                     addModel?.responses?.clear();                                                  }
                                                     itemData.clear();
                                                });

                                              },
                                            ),
                                          ),
                                        ),
                                        /*Padding(
                                          padding: EdgeInsets.only(top: 30),
                                          child: Container(
                                            // Your Button
                                            height: 40,
                                            width: 120,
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
                                    'Create',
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
                                  onPressed: () {
                                   // createRule();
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
                                            borderRadius: BorderRadius.circular(10)),
                                      ),
                                      onPressed: () {
                                        setState(() {
                                        //  updateItem();
                                        });

                                      },
                                    ),
                                  ),
                                ),

                                SizedBox(width: 20,),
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
                                            borderRadius: BorderRadius.circular(10)),
                                      ),
                                      onPressed: () {

                                        setState(() {
                                        //  deleteItem();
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
