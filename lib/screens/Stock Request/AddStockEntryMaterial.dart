import 'package:date_format/date_format.dart';

import 'package:erp_next_app/screens/Settings/WarehouseList.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:group_radio_button/group_radio_button.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../helpers/constant.dart';
import '../../services/BaseURL.dart';
import './Models/WarehouseModel.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'dart:convert';
import 'package:dio/dio.dart' as dio; // Import Dio with alias 'dio'
import 'package:erp_next_app/screens/Stock%20Request/Models/WarehouseModel.dart';

class AddStockEntryMaterial extends StatefulWidget {
  const AddStockEntryMaterial({Key? key}) : super(key: key);

  @override
  _AddStockEntryMaterial createState() => _AddStockEntryMaterial();
}

class _AddStockEntryMaterial extends State<AddStockEntryMaterial> {
  WarehouseModel? wareHouseList;
  String sourceWarehouseValue = 'Source Warehouse';
  String sourceWarehouseId = '99';

  var sourceWarehouseList = [
    'Source Warehouse',
  ];

  var sourceWarehouseItemId = [
    '99',
  ];
  String targetWarehouseValue = 'Target Warehouse';
  String targetWarehouseId = '99';

  var targetWarehouseList = [
    'Target Warehouse',
  ];

  var targetWarehouseItemId = [
    '99',
  ];
  String uomValue = 'Item Unit';
  String uomId = '99';

  var uomList = [
    'Item Unit',
  ];

  var uomItemId = [
    '99',
  ];
  String itemCodeValue = 'Item Code';
  String itemId = '99';

  var itemCodeList = [
    'Item Code List',
  ];

  var itemIdList = [
    '99',
  ];
  String strToken = '';
  String strUserID = '';
  bool _isLoading = true;
  DateTime selectedDate = DateTime.now();
  var transactionDate;
  String fromDate = 'Required By';

  String accountRadio = "Is Finished";

  final account_tatus = ["Is Finished", "Is Scrap", "Is Process"];

  getStringValuesSF() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    //Return String
    strToken = prefs.getString('userToken') ?? '';
    strUserID = prefs.getString('strUserID') ?? '';
    print(strToken);
    print(strUserID);

    getWarehouse();
  }

  Future<void> getWarehouse() async {
    dio.Dio dioInstance = dio.Dio(); // Use 'dio' alias
    dio.Response response = await dioInstance.get(
      BaseURL.getWarehouse + 'sid=' + strToken,
    );
    try {
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        wareHouseList = WarehouseModel.fromJson(response.data);
        setState(() {
          for (var i = 0; i < wareHouseList!.data!.response!.length; i++) {
            sourceWarehouseList
                .add(wareHouseList?.data?.response?[i].label ?? '');
            sourceWarehouseItemId
                .add(wareHouseList?.data?.response?[i].value ?? '');
          }
          // _isLoading = false;
        });
      } else {
        setState(() {
          // _isLoading = false;
        });
      }
    } on dio.DioError catch (e) {
      print(e.response?.data);
      print(e.response?.headers);
    }
  }

  @override
  void initState() {
    super.initState();
    getStringValuesSF();
  }

  /*Future<void> AddSystemUser() async {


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

    print(BaseURL.addSystemUser);
    Dio dio = Dio();
    Response response = await dio.post(
      BaseURL.addSystemUser,
      data: {

        "firstName": firstNameController.text,
        "mobileNumber": mobileController.text,
        "emailId": emailController.text,
        "department": departmentController.text,
        "roleId": userTypeId,
        "type":"3",
        "parentId": strLoginId,
        "password": passwordController.text
      },
    );
    try{

      Navigator.pop(context);
      var strStatus = response.data['message'];
      print(response.data['message']);
      if (strStatus == 'Insert Successfully!') {
        Fluttertoast.showToast(
          msg: "System User Added Successfully",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.CENTER,
        );

      } else {
        Fluttertoast.showToast(
          msg: "Something Went Wrong",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.CENTER,
        );
      }
    }
    on DioError catch (e) {
      print(e.response?.data);
      print(e.response?.headers);
    }

  }*/
  /* Future<void> getRoles() async {
    print(BaseURL.getRoleseGroup);
    Dio dio = Dio();
    Response response = await dio.get(
      BaseURL.getRoleseGroup+'Type=Role&PartyId='+strLoginId,
    );
    try{
      var strStatus = response.data['responseCode'];
      print(response.data['responseCode']);
      if (strStatus == '000') {
        userTypeModel = UserTypeModel.fromJson(response.data);
        setState(() {
          for(var i=0;i<userTypeModel!.data!.length;i++){
            if(userTypeModel?.data?[i].id!=0&&userTypeModel?.data?[i].id!=5){
              itemListName.add(userTypeModel?.data?[i].text??'');
              itemListId.add(userTypeModel?.data?[i].id??'');
            }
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

  }*/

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
              'Stock Entry',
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
                            top: 10.0, left: 20.0, right: 20.0, bottom: 20.0),
                        child: Column(children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              // Expanded(
                              //   child: Container(
                              //     padding: EdgeInsets.symmetric(horizontal: 10),
                              //     decoration: BoxDecoration(
                              //         color: Colors.white,
                              //         border: Border.all(color: Colors.black38),
                              //         borderRadius:
                              //             BorderRadius.all(Radius.circular(3))),
                              //     child: DropdownButtonHideUnderline(
                              //       child: DropdownButton(
                              //         isExpanded: true,
                              //         iconEnabledColor: Colors.white,
                              //         style: TextStyle(
                              //             color: Colors.black, fontSize: 16),
                              //         dropdownColor: Colors.white,
                              //         focusColor: Colors.black,
                              //         value: sourceWarehouseValue,
                              //         icon: Icon(
                              //           Icons.keyboard_arrow_down,
                              //           color: Colors.black,
                              //         ),
                              //         items: sourceWarehouseList
                              //             .map((String warehouse) {
                              //           return DropdownMenuItem(
                              //               value: warehouse,
                              //               child: Text(warehouse));
                              //         }).toList(),
                              //         onChanged: (String? newValue) {
                              //           setState(() {
                              //             sourceWarehouseValue = newValue ?? '';

                              //             // Perform any additional logic here if needed
                              //             for (int i = 0;
                              //                 i < sourceWarehouseList.length;
                              //                 i++) {
                              //               if (sourceWarehouseValue ==
                              //                   sourceWarehouseList[i]) {
                              //                 sourceWarehouseId =
                              //                     sourceWarehouseItemId[i];
                              //               }
                              //             }

                              //             print(sourceWarehouseValue);
                              //             print(sourceWarehouseId);
                              //           });
                              //         },
                              //       ),
                              //     ),
                              //   ),
                              // ),
                              Expanded(
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(3)),
                                  ),
                                  margin: EdgeInsets.symmetric(horizontal: 0),
                                  child: DropdownSearch<String>(
                                    items: sourceWarehouseList,
                                    popupProps: PopupProps.menu(
                                      showSearchBox: true,
                                    ),
                                    dropdownButtonProps: DropdownButtonProps(
                                        color: Colors.black),
                                    dropdownDecoratorProps:
                                        DropDownDecoratorProps(
                                      textAlignVertical:
                                          TextAlignVertical.center,
                                    ),
                                    onChanged: (value) {
                                      setState(() {
                                        sourceWarehouseValue = value.toString();
                                      });
                                    },
                                    selectedItem: sourceWarehouseValue,
                                  ),
                                ),
                              ),

                              SizedBox(width: 10),
                              Expanded(
                                child: Container(
                                  padding: EdgeInsets.symmetric(horizontal: 10),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    border: Border.all(color: Colors.black38),
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(3)),
                                  ),
                                  child: DropdownButtonHideUnderline(
                                    child: DropdownButton(
                                      isExpanded: true,
                                      iconEnabledColor: Colors.white,
                                      style: TextStyle(
                                          color: Colors.black, fontSize: 16),
                                      dropdownColor: Colors.white,
                                      focusColor: Colors.black,
                                      value: targetWarehouseValue,
                                      icon: Icon(
                                        Icons.keyboard_arrow_down,
                                        color: Colors.black,
                                      ),
                                      items: targetWarehouseList
                                          .map((String warehouse) {
                                        return DropdownMenuItem(
                                            value: warehouse,
                                            child: Text(warehouse));
                                      }).toList(),
                                      onChanged: (String? newValue) {
                                        setState(() {
                                          targetWarehouseValue = newValue ?? '';

                                          // Perform any additional logic here if needed
                                          for (int i = 0;
                                              i < targetWarehouseList.length;
                                              i++) {
                                            if (targetWarehouseValue ==
                                                targetWarehouseList[i]) {
                                              targetWarehouseId =
                                                  targetWarehouseItemId[i];
                                            }
                                          }

                                          print(targetWarehouseValue);
                                          print(targetWarehouseId);
                                        });
                                      },
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20.0),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(width: 10),
                              Expanded(
                                  child: Column(
                                children: [
                                  RadioGroup<String>.builder(
                                    direction: Axis.vertical,
                                    groupValue: accountRadio,
                                    activeColor: Colors.black,
                                    horizontalAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    onChanged: (value) => setState(() {
                                      accountRadio = value ?? '';
                                    }),
                                    items: account_tatus,
                                    textStyle: const TextStyle(
                                      fontSize: 15,
                                      color: Colors.black,
                                    ),
                                    itemBuilder: (item) => RadioButtonBuilder(
                                      item,
                                    ),
                                  ),
                                  const SizedBox(height: 10.0),
                                ],
                              ))
                            ],
                          ),
                          const SizedBox(height: 20.0),
                          const SizedBox(height: 20.0),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Container(
                                  height: 50,
                                  child: TextField(
                                    decoration: InputDecoration(
                                        border: OutlineInputBorder(
                                            borderSide:
                                                BorderSide(color: kBlackColor)),
                                        labelText: 'Quantity'),
                                  ),
                                ),
                              ),
                              SizedBox(width: 10),
                              Expanded(
                                child: Container(
                                  padding: EdgeInsets.symmetric(horizontal: 10),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    border: Border.all(color: Colors.black38),
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(3)),
                                  ),
                                  child: DropdownButtonHideUnderline(
                                    child: DropdownButton(
                                      isExpanded: true,
                                      iconEnabledColor: Colors.white,
                                      style: TextStyle(
                                          color: Colors.black, fontSize: 16),
                                      dropdownColor: Colors.white,
                                      focusColor: Colors.black,
                                      value: uomValue,
                                      icon: Icon(
                                        Icons.keyboard_arrow_down,
                                        color: Colors.black,
                                      ),
                                      items: uomList.map((String uom) {
                                        return DropdownMenuItem(
                                            value: uom, child: Text(uom));
                                      }).toList(),
                                      onChanged: (String? newValue) {
                                        setState(() {
                                          uomValue = newValue ?? '';

                                          // Perform any additional logic here if needed
                                          for (int i = 0;
                                              i < uomList.length;
                                              i++) {
                                            if (uomValue == uomList[i]) {
                                              uomId = uomItemId[i];
                                            }
                                          }

                                          print(uomValue);
                                          print(uomId);
                                        });
                                      },
                                    ),
                                  ),
                                ),
                              )
                            ],
                          ),
                          const SizedBox(height: 20.0),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Container(
                                  height: 50,
                                  child: TextField(
                                    decoration: InputDecoration(
                                        border: OutlineInputBorder(
                                            borderSide:
                                                BorderSide(color: kBlackColor)),
                                        labelText: 'Stock UOM'),
                                  ),
                                ),
                              ),
                              SizedBox(width: 10),
                              Expanded(
                                  child: Container(
                                height: 50,
                                child: TextField(
                                  decoration: InputDecoration(
                                      border: OutlineInputBorder(
                                          borderSide:
                                              BorderSide(color: kBlackColor)),
                                      labelText: 'Conversion Factor'),
                                ),
                              ))
                            ],
                          ),
                          const SizedBox(height: 20.0),
                          Padding(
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
                                      borderRadius: BorderRadius.circular(25)),
                                ),
                                onPressed: () {},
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
