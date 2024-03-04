import 'package:date_format/date_format.dart';
import 'package:dio/dio.dart' as dio;
import 'dart:convert';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:erp_next_app/screens/Accounts/models/SupplierGroupDropdownListModel.dart';
import 'package:erp_next_app/screens/Accounts/SupplierGroupList.dart';
import 'package:erp_next_app/screens/Accounts/models/SupplierGroupListModel.dart';
import 'package:erp_next_app/screens/Accounts/models/SupplierListModel.dart';
import 'package:erp_next_app/screens/Stock%20Request/AddItemMaterial.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../helpers/constant.dart';
import '../../services/BaseURL.dart';

class CreateSupplierGroup extends StatefulWidget {
  final SupplierGroupListModel? supplierGroupList;
  final int? index;

  const CreateSupplierGroup(
      {Key? key, @required this.supplierGroupList, @required this.index})
      : super(key: key);

  @override
  _CreateSupplierGroup createState() =>
      _CreateSupplierGroup(this.supplierGroupList, this.index);
}

class _CreateSupplierGroup extends State<CreateSupplierGroup> {
  SupplierGroupListModel? supplierGroupList;
  SupplierGroupDropdownListModel? parentsupplierGroupList;
  int? index;

  _CreateSupplierGroup(this.supplierGroupList, this.index);

  late var supplierGroupName = TextEditingController();

  String initialUnit = 'Parent Supplier Group';
  String unitId = '99';
  String strToken = '';
  String strUserID = '';
  bool strEditStatus = false;
  bool strCreateStatus = false;
  var itemNumber;

  String strLoginId = "";
  String strLoginUserType = "";
  bool _isLoading = true;

  var compListName = [
    'Select Company',
  ];

  var compListId = [
    '99',
  ];

  var unitListName = [
    'Parent Supplier Group',
  ];

  var unitListId = [
    '99',
  ];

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
      supplierGroupName.text =
          supplierGroupList?.data?.response?[itemNumber].supplierGroupName ??
              "";
      initialUnit =
          supplierGroupList?.data?.response?[itemNumber].parentSupplierGroup ??
              "";
    }
    getParrentSupplierGroup();
  }

  Future<void> getParrentSupplierGroup() async {
    dio.Dio dios = dio.Dio();
    dio.Response response = await dios.get(
      // BaseURL.getItemGroup+'Type=Role&PartyId='+strLoginId,
      BaseURL.getSupplierGroup +
          'sid=' +
          strToken +
          '&filters=[["is_group", "=", 1]]',
    );
    try {
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        parentsupplierGroupList =
            SupplierGroupDropdownListModel.fromJson(response.data);
        setState(() {
          for (var i = 0;
              i < parentsupplierGroupList!.data!.response!.length;
              i++) {
            unitListName
                .add(parentsupplierGroupList?.data?.response?[i].label ?? '');
            unitListId
                .add(parentsupplierGroupList?.data?.response?[i].value ?? '');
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

  Future<void> CreateSupplierList() async {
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

    print(BaseURL.createSupplierGroup);

    var body = {
      "sid": strToken,
      "user_id": strUserID,
      "data": {
        "supplier_group_name": supplierGroupName.text,
        "parent_supplier_group": initialUnit,
        "company": "QSS Mobile App",
      },
    };

    print(body);

    dio.Dio dios = dio.Dio();
    dio.Response response = await dios.post(BaseURL.createSupplierGroup,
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
          msg: 'Supplier Group is Created',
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

  Future<void> updateSupplierGroup() async {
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

    print(BaseURL.updateSupplierGroup);

    var body = {
      "sid": strToken,
      "user_id": strUserID,
      "data": {
        "name": supplierGroupList?.data?.response?[itemNumber].name ?? "",
        "supplier_group_name": supplierGroupName.text,
        "parent_supplier_group": initialUnit,
        "company": "QSS Mobile App",
      },
    };
    print(body);

    dio.Dio dios = dio.Dio();
    dio.Response response = await dios.post(BaseURL.updateSupplierGroup,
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
    print(supplierGroupList?.data?.response?[itemNumber].name ?? "");

    var body = {
      "sid": strToken,
      "user_id": strUserID,
      "data": {
        "name": supplierGroupList?.data?.response?[itemNumber].name ?? "",
        "doctype": "Supplier Group",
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
          msg: 'Supplier Deleted',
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
              'Supplier Group',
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
                              controller: supplierGroupName,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide:
                                          BorderSide(color: kBlackColor)),
                                  labelText: 'Supplier Group Name'),
                            ),
                          ),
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
                                });
                              },
                              selectedItem: initialUnit,
                            ),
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
                                    'Create Supplier Group',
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
                                    CreateSupplierList();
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
                                          updateSupplierGroup();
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
