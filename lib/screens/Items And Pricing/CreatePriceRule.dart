import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:erp_next_app/screens/Items%20And%20Pricing/models/PriceRuleModel.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:group_radio_button/group_radio_button.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Helpers/constant.dart';
import '../../services/BaseURL.dart';

class CreatePriceRule extends StatefulWidget {
  final PricingRuleModel? priceListModel;
  final int? index;

  const CreatePriceRule(
      {Key? key, @required this.priceListModel, @required this.index})
      : super(key: key);

  @override
  _CreatePriceRule createState() =>
      _CreatePriceRule(this.priceListModel, this.index);
}

class _CreatePriceRule extends State<CreatePriceRule> {
  PricingRuleModel? priceListModel;
  int? index;
  _CreatePriceRule(this.priceListModel, this.index);

  String initialValue = 'Apply On';
  String userTypeId = '99';

  String initialUnit = 'Product';
  String unitId = '99';
  bool checkTerms = false;
  bool _isLoading = true;

  String strLoginId = "";
  String strLoginUserType = "";

  var itemListName = [
    'Apply On',
    'Item Code',
    'Item Group',
    'Brand',
    'Transaction',
  ];

  var itemListId = [
    '99',
    '98',
    '97',
    '96',
    '95',
  ];

  var unitListName = [
    'Product',
    'Price',
  ];

  var unitListId = [
    '99',
    '98',
  ];

  late var ruleName = TextEditingController();
  bool strEditStatus = false;
  bool strCreateStatus = false;
  var itemNumber;
  String strToken = '';
  String strUserID = '';
  var bodyCreate;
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
    if (strEditStatus == true) {
      itemNumber = index?.toInt() ?? 0;
      initialValue = priceListModel?.data?.response?[itemNumber].applyOn ?? "";
      initialUnit =
          priceListModel?.data?.response?[itemNumber].priceOrProductDiscount ??
              "";
      ruleName.text = priceListModel?.data?.response?[itemNumber].title ?? "";
    }

    setState(() {});
  }

  Future<void> createRule() async {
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

    if (initialValue == 'Item Code') {
      bodyCreate = {
        "sid": strToken,
        "user_id": strUserID,
        "data": {
          "title": ruleName.text,
          "disable": "0",
          "apply_on": initialValue,
          "price_or_product_discount": initialUnit,
          "selling": 1,
          "buying": 0,
          "company": "QSS Mobile App",
          "items": [
            {"idx": 1, "item_code": "002", "uom": "Nos"}
          ]
        }
      };
    }

    if (initialValue == 'Item Group') {
      bodyCreate = {
        "sid": strToken,
        "user_id": strUserID,
        "data": {
          "title": ruleName.text,
          "disable": "0",
          "apply_on": initialValue,
          "price_or_product_discount": initialUnit,
          "selling": 1,
          "buying": 0,
          "company": "QSS Mobile App",
          "item_groups": [
            {"idx": 1, "item_group": "All Item Groups"}
          ]
        }
      };
    }

    if (initialValue == 'Brand') {
      bodyCreate = {
        "sid": strToken,
        "user_id": strUserID,
        "data": {
          "title": ruleName.text,
          "disable": "0",
          "apply_on": initialValue,
          "price_or_product_discount": initialUnit,
          "selling": 1,
          "buying": 0,
          "company": "QSS Mobile App",
          "brands": [
            {"idx": 1, "brand": "Start-8"}
          ]
        }
      };
    }

    if (initialValue == 'Transaction') {
        bodyCreate = {
          "sid": strToken,
          "user_id": strUserID,
          "data": {
            "title": ruleName.text,
            "disable": "0",
            "apply_on": initialValue,
            "price_or_product_discount": initialUnit,
            "selling": 1,
            "buying": 0,
            "company": "QSS Mobile App",
            "items": [
              {"idx": 1, "item_code": "002", "uom": "Nos"}
            ]
          }
        };

    }
    print(BaseURL.createPriceRule);
    print(bodyCreate.toString());

    Dio dio = Dio();
    Response response = await dio.post(BaseURL.createPriceRule,
        data: jsonEncode(bodyCreate),
        options: Options(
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
          msg: 'Price Rule Created',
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
        "name": priceListModel?.data?.response?[itemNumber].name ?? "",
        "doctype": "Pricing Rule",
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
          msg: 'Rule Deleted',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
        Navigator.of(context).pop();
      } else {
        Fluttertoast.showToast(
          msg: "Cannot Delete Because Rule Is Linked",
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

    print(BaseURL.updateShippingRule);
    if (initialValue == 'Item Code') {
      bodyCreate = {
        "sid": strToken,
        "user_id": strUserID,
        "data": {
          "name": priceListModel?.data?.response?[itemNumber].name ?? "",
          "title": ruleName.text,
          "disable": "0",
          "apply_on": initialValue,
          "price_or_product_discount": initialUnit,
          "selling": 1,
          "buying": 0,
          "company": "QSS Mobile App",
          "items": [
            {"idx": 1, "item_code": "002", "uom": "Nos"}
          ]
        }
      };
    }

    if (initialValue == 'Item Group') {
      bodyCreate = {
        "sid": strToken,
        "user_id": strUserID,
        "data": {
          "name": priceListModel?.data?.response?[itemNumber].name ?? "",
          "title": ruleName.text,
          "disable": "0",
          "apply_on": initialValue,
          "price_or_product_discount": initialUnit,
          "selling": 1,
          "buying": 0,
          "company": "QSS Mobile App",
          "item_groups": [
            {"idx": 1, "item_group": "All Item Groups"}
          ]
        }
      };
    }

    if (initialValue == 'Brand') {
      bodyCreate = {
        "sid": strToken,
        "user_id": strUserID,
        "data": {
          "name": priceListModel?.data?.response?[itemNumber].name ?? "",
          "title": ruleName.text,
          "disable": "0",
          "apply_on": initialValue,
          "price_or_product_discount": initialUnit,
          "selling": 1,
          "buying": 0,
          "company": "QSS Mobile App",
          "brands": [
            {"idx": 1, "brand": "Start-8"}
          ]
        }
      };
    }

    if (initialValue == 'Transaction') {
      bodyCreate = {
        "sid": strToken,
        "user_id": strUserID,
        "data": {
          "name": priceListModel?.data?.response?[itemNumber].name ?? "",
          "title": ruleName.text,
          "disable": "0",
          "apply_on": initialValue,
          "price_or_product_discount": initialUnit,
          "selling": 1,
          "buying": 0,
          "company": "QSS Mobile App",
          "items": [
            {"idx": 1, "item_code": "002", "uom": "Nos"}
          ]
        }
      };

    }
  /*  var body = {
      "sid": strToken,
      "user_id": strUserID,
      "data": {
        "name": priceListModel?.data?.response?[itemNumber].name ?? "",
        "title": ruleName.text,
        "apply_on": initialValue,
        "price_or_product_discount": initialUnit,
        "selling": 1,
        "buying": 0,
        "company": "QSS Mobile App"
      }
    };*/
    print(bodyCreate);

    Dio dio = Dio();
    Response response = await dio.post(BaseURL.updatePriceRule,
        data: jsonEncode(bodyCreate),
        options: Options(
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
          msg: 'Price Rule Updated',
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
              'Create Pricing Rule',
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
                            height: 50,
                            child: TextField(
                              controller: ruleName,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide:
                                          BorderSide(color: kBlackColor)),
                                  labelText: 'Price Rule'),
                            ),
                          ),
                          const SizedBox(height: 10.0),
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
                          /* Container(
                            height: 50,
                            child: TextField(

                              keyboardType: TextInputType.phone,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide(color: appColor)
                                  ),
                                  labelText: 'INR'),
                            ),
                          ),
                          const SizedBox(height: 20.0),
*/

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
                                    'Create Rule',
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
                                    createRule();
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
