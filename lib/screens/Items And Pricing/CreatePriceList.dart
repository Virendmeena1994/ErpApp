import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:erp_next_app/screens/Items%20And%20Pricing/models/CountriesModel.dart';
import 'package:erp_next_app/screens/Items%20And%20Pricing/models/CountryModel.dart';
import 'package:erp_next_app/screens/Items%20And%20Pricing/models/CurrencyModel.dart';
import 'package:erp_next_app/screens/Items%20And%20Pricing/models/PriceListModel.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../helpers/constant.dart';
import '../../services/BaseURL.dart';

import '../../helpers/APIService.dart';
import 'package:erp_next_app/screens/Items%20And%20Pricing/AddCountry.dart';

class CreatePriceListScreen extends StatefulWidget {
  final PriceListModel? priceListModel;
  final int? index;
  const CreatePriceListScreen(
      {Key? key, @required this.priceListModel, @required this.index})
      : super(key: key);

  @override
  _CreatePriceListScreen createState() =>
      _CreatePriceListScreen(this.priceListModel, this.index);
}

class _CreatePriceListScreen extends State<CreatePriceListScreen> {
  PriceListModel? priceListModel;
  int? index;
  _CreatePriceListScreen(this.priceListModel, this.index);

  String initialValue = 'Select Currency';
  String userTypeId = '99';

  String initialUnit = 'Select Country';
  String unitId = '99';
  CountriesModel? getCountryListModel;

  bool checkBuy = false;
  bool checkSale = false;
  bool checkNot = false;
  bool _isLoading = true;

  String strLoginId = "";
  String strLoginUserType = "";
  late var priceListName = TextEditingController();
  CurrencyModel? currencyModel;
  CountryModel? countryModel;
  var itemListName = [
    'Select Currency',
  ];

  var itemListId = [
    '99',
  ];

  var unitListName = [
    'Select Country',
  ];

  var unitListId = [
    '99',
  ];

  String strBuy = '0';
  String strSell = '0';
  String strUom = '0';
  String strToken = '';
  String strUserID = '';
  bool strEditStatus = false;
  bool strCreateStatus = false;
  var itemNumber;
  List<Map<String, dynamic>> itemData = [];
  List<DataRow> _rowList = [];

  @override
  void initState() {
    super.initState();
    getStringValuesSF();
  }

  void _addRow() {
    itemData.add({
      "country": "",
    });
    _rowList.clear();
    setState(() {
      for (int i = 0; i < itemData.length; i++) {
        _rowList.add(DataRow(cells: <DataCell>[
          DataCell(Center(child: Text(i.toString()))), //s sno
          DataCell(Center(child: Text(itemData[i]['country']))),
          // DataCell(Center(child: Text(itemData[i]['qty']))),
          // DataCell(Center(child: Text(itemData[i]['uom']))),
          // DataCell(Center(child: Text(itemData[i]['rate']))),
          // DataCell(Center(child: Text(itemData[i]['amount']))),
          DataCell(showEditIcon: true, onTap: () async {
            SharedPreferences prefs = await SharedPreferences.getInstance();
            prefs.setBool('editAddOn', false);
            prefs.setBool('createAddOn', true);

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => AddCountry(itemData: itemData, index: i),
              ),
            ).then((value) {
              setState(() {
                updateLists(i);
              });
            });
          }, Center(child: Text('Edit'))),
        ]));
      }
      print(_rowList.length);
    });
  }

  updateLists(int position) {
    print(itemData);

    setState(() {
      _rowList.clear();
      for (int i = 0; i < itemData.length; i++) {
        _rowList.add(DataRow(cells: <DataCell>[
          DataCell(Center(child: Text(i.toString()))), //s sno
          DataCell(Center(child: Text(itemData[i]['country']))),
          // DataCell(Center(child: Text(itemData[i]['qty']))),
          // DataCell(Center(child: Text(itemData[i]['uom']))),
          // DataCell(Center(child: Text(itemData[i]['rate']))),
          // DataCell(Center(child: Text(itemData[i]['amount']))),
          DataCell(showEditIcon: true, onTap: () async {
            SharedPreferences prefs = await SharedPreferences.getInstance();
            prefs.setBool('editAddOn', true);
            prefs.setBool('createAddOn', false);

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => AddCountry(itemData: itemData, index: i),
              ),
            ).then((value) {
              setState(() {
                updateLists(i);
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
    strEditStatus = prefs.getBool('editStatus') ?? false;
    strCreateStatus = prefs.getBool('createStatus') ?? false;
    if (strEditStatus == true) {
      itemNumber = index?.toInt() ?? 0;
      priceListName.text =
          priceListModel?.data?.response?[itemNumber].priceListName ?? "";
      if (priceListModel?.data?.response?[itemNumber].buying == 1) {
        checkBuy = true;
      } else {
        checkBuy = false;
      }

      if (priceListModel?.data?.response?[itemNumber].selling == 1) {
        checkSale = true;
      } else {
        checkSale = false;
      }

      if (priceListModel?.data?.response?[itemNumber].priceNotUomDependent ==
          1) {
        checkNot = true;
      } else {
        checkNot = false;
      }
      initialValue = priceListModel?.data?.response?[itemNumber].currency ?? "";
      //  openingStock.text = itemListModel?.data?.response?[itemNumber].openingStock.toString()??'0';
      getCountryTable();
    }
    getCurrency();

    setState(() {});
  }

  Future<void> getCountryTable() async {
    APIService service = APIService();
    String forname = 'Price List';

    Response response = await service.getDataItem(strToken, strUserID, forname,
        priceListModel?.data?.response?[itemNumber].priceListName ?? '');
    try {
      getCountryListModel = CountriesModel.fromJson(response.data);
      //Navigator.pop(context);
      setState(() {
        //  print(response.data);
        print('Check Length');
        print(getCountryListModel?.data?.response?.countries?.length);
        if (getCountryListModel?.data?.response?.countries?.length != 0 &&
            getCountryListModel?.data?.response?.countries?.length != null) {
          int num = getCountryListModel?.data?.response?.countries?.length ?? 0;

          for (int i = 0; i < num; i++) {
            itemData.add({
              "country":
                  getCountryListModel?.data?.response?.countries?[i].country ??
                      ''
            });
          }

          _rowList.clear();
          setState(() {
            for (int i = 0; i < itemData.length; i++) {
              _rowList.add(DataRow(cells: <DataCell>[
                DataCell(Center(child: Text(i.toString()))), //s sno
                DataCell(Center(child: Text(itemData[i]['country']))),

                DataCell(showEditIcon: true, onTap: () async {
                  SharedPreferences prefs =
                      await SharedPreferences.getInstance();
                  prefs.setBool('editAddOn', true);
                  prefs.setBool('createAddOn', false);

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          AddCountry(itemData: itemData, index: i),
                    ),
                  ).then((value) {
                    setState(() {
                      updateLists(i);
                    });
                  });
                }, Center(child: Text('Edit'))),
              ]));
            }
            print(_rowList.length);
          });
        } else {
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
        "name": priceListModel?.data?.response?[itemNumber].priceListName ?? "",
        "doctype": "Price List",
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
          msg: 'List Deleted',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
        Navigator.of(context).pop();
      } else {
        Fluttertoast.showToast(
          msg: "Cannot Delete Because List Is Linked",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
      }
    } on DioError catch (e) {
      Navigator.pop(context);
      print(e.message);
    }
  }

  Future<void> updateList() async {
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

    print(BaseURL.updatePriceList);
    if (checkBuy == true) {
      strBuy = '1';
    }
    if (checkSale == true) {
      strSell = '1';
    }
    if (checkNot == true) {
      strUom = '1';
    }

    var body = {
      "sid": strToken,
      "user_id": strUserID,
      "data": {
        "name": priceListName.text,
        "price_list_name": priceListName.text,
        "currency": initialValue,
        "enabled": "1",
        "buying": strBuy,
        "selling": strSell,
        "price_not_uom_dependent": strUom,
        "countries": itemData
      },
    };
    print(body);

    Dio dio = Dio();
    Response response = await dio.post(BaseURL.updatePriceList,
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
    } on DioError catch (e) {
      Navigator.pop(context);
      print(e.message);
    }
  }

  Future<void> createList() async {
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

    if (checkBuy == true) {
      strBuy = '1';
    }
    if (checkSale == true) {
      strSell = '1';
    }
    if (checkNot == true) {
      strUom = '1';
    }
    /* "countries": []*/
    var body = {
      "sid": strToken,
      "user_id": strUserID,
      "data": {
        "price_list_name": priceListName.text,
        "currency": initialValue,
        "enabled": "1",
        "buying": strBuy,
        "selling": strSell,
        "price_not_uom_dependent": strUom,
        "countries": itemData
      }
    };
    print(BaseURL.createPriceList);
    print(body.toString());
    Dio dio = Dio();
    Response response = await dio.post(BaseURL.createPriceList,
        data: jsonEncode(body),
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
          msg: 'Price List Created',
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

  Future<void> getCurrency() async {
    print(BaseURL.getCurrencynew);
    Dio dio = Dio();
    Response response =
        await dio.post(BaseURL.getCurrencynew + 'sid=' + strToken,
            options: Options(
              followRedirects: false,
              validateStatus: (status) {
                return status! < 500;
              },
            ));
    try {
      print(response.data);
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        currencyModel = CurrencyModel.fromJson(response.data);
        setState(() {
          for (var i = 0; i < currencyModel!.data!.response!.length; i++) {
            itemListName.add(currencyModel?.data?.response?[i].label ?? '');
            itemListId.add(currencyModel?.data?.response?[i].value ?? '');
          }
          _isLoading = false;
        });
      } else {
        setState(() {
          _isLoading = false;
        });
      }
    } on DioError catch (e) {
      print(e.response?.data);
      print(e.response?.headers);
    }
  }

  Future<void> getCountry() async {
    print(BaseURL.getCountry);
    Dio dio = Dio();
    Response response = await dio.post(BaseURL.getCountry + 'sid=' + strToken,
        options: Options(
          followRedirects: false,
          validateStatus: (status) {
            return status! < 500;
          },
        ));
    try {
      print(response.data);
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        countryModel = CountryModel.fromJson(response.data);
        setState(() {
          for (var i = 0; i < countryModel!.data!.response!.length; i++) {
            unitListName.add(countryModel?.data?.response?[i].label ?? '');
            unitListId.add(countryModel?.data?.response?[i].value ?? '');
          }
          _isLoading = false;
        });
      } else {
        setState(() {
          _isLoading = false;
        });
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
              'Create Price',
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
                              controller: priceListName,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide:
                                          BorderSide(color: kBlackColor)),
                                  labelText: 'Price List Name'),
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
                              items: itemListName,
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
                                  initialValue = value.toString();
                                });
                              },
                              selectedItem: initialValue,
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
                                        'Country',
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
                                                label: Text('Country'),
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
                                            rows: _rowList)), //Text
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
                                                  _addRow();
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
                                                primary: Colors.grey,
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(25),
                                                ),
                                              ),
                                              onPressed: () {
                                                setState(() {
                                                  if (_rowList.isNotEmpty) {
                                                    // Remove the last row from both _rowList and itemData
                                                    _rowList.removeLast();
                                                    itemData.removeLast();
                                                  }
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

                          // Container(

                          //   decoration: BoxDecoration(
                          //       color: Colors.white,

                          //       borderRadius: BorderRadius.all(Radius.circular(3))
                          //   ),
                          //   margin: EdgeInsets.symmetric(horizontal: 0),
                          //   child: DropdownSearch<String>(
                          //     items: unitListName,
                          //     popupProps: PopupProps.menu(
                          //       showSearchBox: true,
                          //     ),
                          //     dropdownButtonProps: DropdownButtonProps(color: Colors.black,),
                          //     dropdownDecoratorProps: DropDownDecoratorProps(
                          //       textAlignVertical: TextAlignVertical.center,

                          //     ),
                          //     onChanged: (value) {
                          //       setState(() {
                          //         initialUnit = value.toString();
                          //       });
                          //     },
                          //     selectedItem: initialUnit,
                          //   ),
                          // ),
                          const SizedBox(height: 20.0),

                          Column(
                            children: [
                              CheckboxListTile(
                                checkColor: Colors.white,
                                contentPadding: EdgeInsets.zero,
                                title: Text(
                                  "Buying",
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.black,
                                    fontFamily: 'Mulish',
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                value: checkBuy,
                                onChanged: (newValue) {
                                  setState(() {
                                    checkBuy = newValue ?? true;
                                  });
                                },
                                controlAffinity: ListTileControlAffinity
                                    .leading, //  <-- leading Checkbox
                              ),
                              CheckboxListTile(
                                checkColor: Colors.white,
                                contentPadding: EdgeInsets.zero,
                                title: Text(
                                  "Selling",
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.black,
                                    fontFamily: 'Mulish',
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                value: checkSale,
                                onChanged: (newValue) {
                                  setState(() {
                                    checkSale = newValue ?? true;
                                  });
                                },
                                controlAffinity: ListTileControlAffinity
                                    .leading, //  <-- leading Checkbox
                              ),
                              CheckboxListTile(
                                checkColor: Colors.white,
                                contentPadding: EdgeInsets.zero,
                                title: Text(
                                  "Price Not UOM Dependent",
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.black,
                                    fontFamily: 'Mulish',
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                value: checkNot,
                                onChanged: (newValue) {
                                  setState(() {
                                    checkNot = newValue ?? true;
                                  });
                                },
                                controlAffinity: ListTileControlAffinity
                                    .leading, //  <-- leading Checkbox
                              ),
                            ],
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
                                    'Create Price List',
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
                                    createList();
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
                                          updateList();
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
