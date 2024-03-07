import 'package:date_format/date_format.dart';
import 'package:dio/dio.dart' as dio;
import 'dart:convert';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:erp_next_app/screens/Accounts/models/CustomerListModel.dart';
import 'package:erp_next_app/screens/Accounts/models/CustomerGroupDropdownModel.dart';
import 'package:erp_next_app/screens/Accounts/models/TerriotryListModel.dart';
import 'package:erp_next_app/screens/Stock%20Request/AddAdditionalCost.dart';
import 'package:erp_next_app/screens/Stock%20Request/AddItemMaterial.dart';
import 'package:erp_next_app/screens/Stock%20Request/AddStockEntryMaterial.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../helpers/constant.dart';
import '../../services/BaseURL.dart';

class CreateCustomer extends StatefulWidget {
  final CustomerListModel? customerList;
  final int? index;

  const CreateCustomer(
      {Key? key, @required this.customerList, @required this.index})
      : super(key: key);

  @override
  _CreateCustomer createState() =>
      _CreateCustomer(this.customerList, this.index);
}

class _CreateCustomer extends State<CreateCustomer> {
  CustomerListModel? customerList;
  int? index;

  _CreateCustomer(this.customerList, this.index);
  CustomerGroupDropdownModel? customerGroupList;
  TerriotryListModel? terriotryList;
  var itemNumber;
  String initialCustomerGroup = 'Select Customer Group';
  String customerGroupId = '99';

  String initialUnit = 'Type';
  String unitId = '99';

  String initialTerriotry = 'Select Territory';
  String terriotryId = '99';

  bool checkTerms = false;
  bool _isLoading = true;

  String strLoginId = "";
  String strLoginUserType = "";
  String strToken = '';
  String strUserID = '';
  bool strEditStatus = false;
  bool strCreateStatus = false;
  late var customerName = TextEditingController();

  var customerGroupListName = [
    'Select Customer Group',
  ];

  var customerGroupListId = [
    '99',
  ];

  var territoryList = ['Select Territory'];

  var terriotoryListId = ['99'];

  var unitListName = ['Type', 'Company', 'Individual'];

  var unitListId = ['99', '98', '97'];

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
    print(strToken);
    print(strUserID);

    strEditStatus = prefs.getBool('editStatus') ?? false;
    strCreateStatus = prefs.getBool('createStatus') ?? false;
    if (strEditStatus == true) {
      itemNumber = index?.toInt() ?? 0;
      customerName.text =
          customerList?.data?.response?[itemNumber].customerName ?? "";
      initialTerriotry =
          customerList?.data?.response?[itemNumber].territory ?? "";
      initialUnit =
          customerList?.data?.response?[itemNumber].customerType ?? "";
      initialCustomerGroup =
          customerList?.data?.response?[itemNumber].customerGroup ?? "";
      //  openingStock.text = itemListModel?.data?.response?[itemNumber].openingStock.toString()??'0';
    }
    getCustomerGroup();
    getTerritory();
  }

  Future<void> getCustomerGroup() async {
    dio.Dio dios = dio.Dio();
    dio.Response response = await dios.get(
      // BaseURL.getItemGroup+'Type=Role&PartyId='+strLoginId,
      BaseURL.getCustomerGroup + 'sid=' + strToken,
    );
    try {
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        customerGroupList = CustomerGroupDropdownModel.fromJson(response.data);
        setState(() {
          for (var i = 0; i < customerGroupList!.data!.response!.length; i++) {
            customerGroupListName
                .add(customerGroupList?.data?.response?[i].label ?? '');
            customerGroupListId
                .add(customerGroupList?.data?.response?[i].value ?? '');
          }
          _isLoading = false;
        });
      } else {
        setState(() {
          _isLoading = false;
        });
      }
    } on dio.DioError catch (e) {
      print(e.response?.data);
      print(e.response?.headers);
    }
  }

  Future<void> getTerritory() async {
    dio.Dio dios = dio.Dio();
    dio.Response response = await dios.get(
      // BaseURL.getItemGroup+'Type=Role&PartyId='+strLoginId,
      BaseURL.getTerriotry + 'sid=' + strToken,
    );
    try {
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        terriotryList = TerriotryListModel.fromJson(response.data);
        setState(() {
          for (var i = 0; i < terriotryList!.data!.response!.length; i++) {
            territoryList.add(terriotryList?.data?.response?[i].label ?? '');
            terriotoryListId.add(terriotryList?.data?.response?[i].value ?? '');
          }
          _isLoading = false;
        });
      } else {
        setState(() {
          _isLoading = false;
        });
      }
    } on dio.DioError catch (e) {
      print(e.response?.data);
      print(e.response?.headers);
    }
  }

  Future<void> CreateCustomerList() async {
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

    print(BaseURL.createCustomer);

    var body = {
      "sid": strToken,
      "user_id": strUserID,
      "data": {
        "customer_name": customerName.text,
        "customer_type": initialUnit,
        "customer_group": initialCustomerGroup,
        "territory": initialTerriotry,
        "company": "QSS Mobile App",
        "naming_series": "CUST-.YYYY.-"
      },
    };

    print(body);

    dio.Dio dios = dio.Dio();
    dio.Response response = await dios.post(BaseURL.createCustomer,
        data: jsonEncode(body),
        options: dio.Options(
          followRedirects: false,
          validateStatus: (status) {
            return status! < 500;
          },
        ));
    try {
      Navigator.pop(context);
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        Fluttertoast.showToast(
          msg: 'Customer is Created',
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
    } on dio.DioError catch (e) {
      print(e.response?.data);
      print(e.response?.headers);
    }
  }

  Future<void> updateCustomer() async {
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

    print(BaseURL.updateCustomer);

    var body = {
      "sid": strToken,
      "user_id": strUserID,
      "data": {
        "name": customerList?.data?.response?[itemNumber].name ?? "",
        "customer_name": customerName.text,
        "customer_type": initialUnit,
        "customer_group": initialCustomerGroup,
        "territory": initialTerriotry,
        "company": "QSS Mobile App",
        "naming_series": "CUST-.YYYY.-"
      },
    };

    print(body);

    dio.Dio dios = dio.Dio();
    dio.Response response = await dios.post(BaseURL.updateCustomer,
        data: jsonEncode(body),
        options: dio.Options(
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
          msg: 'List Update',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
        Navigator.of(context).pop();
      } else {
        Fluttertoast.showToast(
          msg: "Something went wrong",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
      }
    } on dio.DioError catch (e) {
      Navigator.pop(context);
      print(e.message);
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
    print(customerList?.data?.response?[itemNumber].name ?? "");

    var body = {
      "sid": strToken,
      "user_id": strUserID,
      "data": {
        "name": customerList?.data?.response?[itemNumber].name ?? "",
        "doctype": "Supplier",
      },
    };
    print(body);

    dio.Dio dios = dio.Dio();
    dio.Response response = await dios.delete(BaseURL.deleteItem,
        data: jsonEncode(body),
        options: dio.Options(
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
          msg: 'Customer Deleted',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
        Navigator.of(context).pop();
      } else {
        Fluttertoast.showToast(
          msg: "Cannot Delete Because Item Is Linked",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
      }
    } on dio.DioError catch (e) {
      Navigator.pop(context);
      print(e.message);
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
              'Customer',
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
                          // Container(
                          //   padding: EdgeInsets.symmetric(horizontal: 10),
                          //   decoration: BoxDecoration(
                          //       color: Colors.white,
                          //       border: Border.all(color: Colors.black38),
                          //       borderRadius:
                          //           BorderRadius.all(Radius.circular(3))),
                          //   margin: EdgeInsets.symmetric(horizontal: 0),
                          //   child: DropdownButtonHideUnderline(
                          //     child: DropdownButton(
                          //       isExpanded: true,
                          //       iconEnabledColor: Colors.white,
                          //       style: TextStyle(
                          //           color: Colors.black, fontSize: 16),
                          //       dropdownColor: Colors.white,
                          //       focusColor: Colors.black,
                          //       value: initialValue,
                          //       icon: Icon(
                          //         Icons.keyboard_arrow_down,
                          //         color: Colors.black,
                          //       ),
                          //       items: itemListName.map((String items) {
                          //         return DropdownMenuItem(
                          //             value: items, child: Text(items));
                          //       }).toList(),
                          //       onChanged: (String? newValue) {
                          //         setState(() {
                          //           initialValue = newValue ?? '';

                          //           for (int i = 0;
                          //               i < itemListName.length;
                          //               i++) {
                          //             if (initialValue == itemListName[i]) {
                          //               userTypeId = itemListId[i];
                          //             }
                          //           }
                          //           print(initialValue);
                          //           print(userTypeId);
                          //         });
                          //       },
                          //     ),
                          //   ),
                          // ),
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
                                value: initialUnit,
                                icon: Icon(
                                  Icons.keyboard_arrow_down,
                                  color: Colors.black,
                                ),
                                items: unitListName.map((String items) {
                                  return DropdownMenuItem(
                                      value: items, child: Text(items));
                                }).toList(),
                                onChanged: (String? newValue) {
                                  setState(() {
                                    initialUnit = newValue ?? '';

                                    for (int i = 0;
                                        i < unitListName.length;
                                        i++) {
                                      if (initialUnit == unitListName[i]) {
                                        unitId = unitListId[i];
                                      }
                                    }
                                    print(initialUnit);
                                    print(unitId);
                                  });
                                },
                              ),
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
                                    controller: customerName,
                                    decoration: InputDecoration(
                                        border: OutlineInputBorder(
                                            borderSide:
                                                BorderSide(color: kBlackColor)),
                                        labelText: 'Name'),
                                  ),
                                ),
                              ),
                              SizedBox(width: 10),
                              Expanded(
                                child: Container(
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(3))),
                                  margin: EdgeInsets.symmetric(horizontal: 0),
                                  child: DropdownSearch<String>(
                                    items: customerGroupListName,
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
                                        initialCustomerGroup = value.toString();
                                      });
                                    },
                                    selectedItem: initialCustomerGroup,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20.0),
                          Container(
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius:
                                    BorderRadius.all(Radius.circular(3))),
                            margin: EdgeInsets.symmetric(horizontal: 0),
                            child: DropdownSearch<String>(
                              items: territoryList,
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
                                  initialTerriotry = value.toString();
                                });
                              },
                              selectedItem: initialTerriotry,
                            ),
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
                                    'Create Customer',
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
                                    CreateCustomerList();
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
                                          updateCustomer();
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
