import 'dart:convert';
import 'package:erp_next_app/screens/Items%20And%20Pricing/models/ItemUnit.dart';
import 'package:date_format/date_format.dart';
import 'package:dio/dio.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:erp_next_app/screens/Stock%20Request/Models/MaterialRequestAddItemsModel.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../helpers/constant.dart';
import '../../services/BaseURL.dart';
import '../Items And Pricing/models/ItemGroupModel.dart';

class AddItemMaterial extends StatefulWidget {
  List<Map<String, dynamic>> itemData = [];
  final int? index;

  AddItemMaterial({Key? key, required this.itemData, @required this.index})
      : super(key: key);

  @override
  _AddItemMaterial createState() => _AddItemMaterial(this.itemData, this.index);
}

class _AddItemMaterial extends State<AddItemMaterial> {
  DateTime selectedDate = DateTime.now();
  var transactionDate;
  String fromDate = 'Required By';

  List<Map<String, dynamic>> itemData = [];
  int? index;

  _AddItemMaterial(this.itemData, this.index);

  late var itemName = TextEditingController();
  late var description = TextEditingController();
  late var quantity = TextEditingController();
  late var uom = TextEditingController();
  late var stockUom = TextEditingController();
  late var conversionFactor = TextEditingController();

  var itemNumber;
  ItemUnit? itemUnit;
  String strToken = '';
  String strUserID = '';

  String initialItem = '99';
  String itemId = 'Item Code';
  String initialWarehouse = 'Target Warehoue';
  String warehouseId = 'Item Code';
  String initialUom = 'UOM';
  String uomId = '99';

  bool _isLoading = true;

  var itemCodeName = [
    '99',
  ];

  var itemCodeListId = [
    'Item Code',
  ];

  var warehouseCodeName = [
    'Target Warehouse',
  ];

  var warehouseCodeListId = [
    '99',
  ];

  var uomCodeName = [
    'UOM',
  ];

  var uomCodeListId = [
    '99',
  ];
  ItemGroupModel? itemGroupModel;
  bool strEditAddOn = false;
  bool strCreateAddOn = false;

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
    strEditAddOn = prefs.getBool('editAddOn') ?? false;
    strCreateAddOn = prefs.getBool('createAddOn') ?? false;
    itemNumber = index?.toInt() ?? 0;


    getItemCode();
    getWarehouse();
    getUnits();



    if (strEditAddOn == true) {
      itemId = itemData[itemNumber]['item_code'];
      itemName.text = itemData[itemNumber]['item_name'];
      print(itemId);
      print(itemName.text);
      description.text = itemData[itemNumber]['description'];
      fromDate = itemData[itemNumber]['schedule_date'];
      quantity.text = itemData[itemNumber]['qty'].toString();
      uom.text = itemData[itemNumber]['uom'];
      stockUom.text = itemData[itemNumber]['stock_uom'];
      conversionFactor.text = itemData[itemNumber]['conversion_factor'].toString();
    }


    setState(() {});
  }

  Future<void> getItemCode() async {
    Dio dio = Dio();
    Response response = await dio.get(
      // BaseURL.getItemGroup+'Type=Role&PartyId='+strLoginId,
      BaseURL.getItemCode + 'sid=' + strToken,
    );
    try {
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        itemGroupModel = ItemGroupModel.fromJson(response.data);
        setState(() {
          for (var i = 0; i < itemGroupModel!.data!.response!.length; i++) {
            itemCodeName.add(itemGroupModel?.data?.response?[i].label ?? '');
            itemCodeListId.add(itemGroupModel?.data?.response?[i].value ?? '');
          }
        });
      } else {
        setState(() {});
      }
    } on DioError catch (e) {
      print(e.response?.data);
      print(e.response?.headers);
    }
  }

  Future<void> getUnits() async {
    Dio dio = Dio();
    Response response = await dio.get(
      // BaseURL.getItemGroup+'Type=Role&PartyId='+strLoginId,
      BaseURL.getUnits + 'sid=' + strToken,
    );
    try {
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        itemUnit = ItemUnit.fromJson(response.data);
        setState(() {
          for (var i = 0; i < itemUnit!.data!.response!.length; i++) {
            uomCodeName.add(itemUnit?.data?.response?[i].label ?? '');
            uomCodeListId.add(itemUnit?.data?.response?[i].value ?? '');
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

  Future<void> getWarehouse() async {
    Dio dio = Dio();
    Response response = await dio.get(
      // BaseURL.getItemGroup+'Type=Role&PartyId='+strLoginId,
      BaseURL.getWareHouse + 'sid=' + strToken,
    );
    try {
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        itemGroupModel = ItemGroupModel.fromJson(response.data);
        setState(() {
          for (var i = 0; i < itemGroupModel!.data!.response!.length; i++) {
            warehouseCodeName
                .add(itemGroupModel?.data?.response?[i].label ?? '');
            warehouseCodeListId
                .add(itemGroupModel?.data?.response?[i].value ?? '');
          }
        });
      } else {
        setState(() {});
      }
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
        // transactionDate = formatDate(selectedDate, [dd, '/', mm, '/', yyyy]);
        transactionDate = formatDate(selectedDate, [yyyy, '-', mm, '-', dd]);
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

  Future<void> gettingItemValues() async {
    Dio dio = Dio();
    Response response = await dio.get(
      BaseURL.getItemsIds +
          'sid=' +
          strToken +
          '&doctype=Item' +
          '&name=' +
          itemId,
    );

    // Check if the request was successful (status code 200)
    if (response.statusCode == 200) {
      // Parse the JSON data
      Map<String, dynamic> responseData = response.data;

      // Extract values from the response and assign them to variables
    //  itemName.text = responseData['data']['response']['name'];
      itemName.text = responseData['data']['response']['item_name'];
      conversionFactor.text = responseData['data']['response']['uoms'][0]
              ['conversion_factor']
          .toString();
      stockUom.text = responseData['data']['response']['stock_uom'];
      initialUom = responseData['data']['response']['stock_uom'];
      initialWarehouse = responseData['data']['response']["item_defaults"][0]
          ['default_warehouse'];
      print(initialUom);
      print("lol" + initialWarehouse);

      quantity.text = '1';
      setState(() {

      });
      // print(responseData['data']['response']['name']);
      // Now, you can use these variables as needed
      // print('Item Name:' itemName.text);
      // print('UOM: $uom');
      // print('Stock UOM: $stockUom');
      // print('Conversion Factor: $conversionFactor');
    } else {
      // Handle the case where the request was not successful
      print('Request failed with status code: ${response.statusCode}');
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
              'Edit Item',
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
                          Container(
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius:
                                    BorderRadius.all(Radius.circular(3))),
                            margin: EdgeInsets.symmetric(horizontal: 0),
                            child: DropdownSearch<String>(
                              items: itemCodeListId,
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
                                  itemId = value.toString();
                                  for (int i = 0;
                                      i < itemCodeListId.length;
                                      i++) {
                                    if (itemId == itemCodeListId[i]) {
                                      initialItem = itemCodeName[i];
                                    }
                                  }

                                  print(initialItem);
                                  print(itemId);

                                  gettingItemValues();
                                });
                              },
                              selectedItem: itemId,
                            ),
                          ),
                          const SizedBox(height: 20.0),
                          Container(
                            height: 50,
                            child: TextField(
                              readOnly: true,
                              controller: itemName,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide:
                                          BorderSide(color: kBlackColor)),
                                  labelText: 'Item Name'),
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
                                      labelText: fromDate),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20.0),
                          Container(
                            height: 50,
                            child: TextField(
                              controller: description,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide:
                                          BorderSide(color: kBlackColor)),
                                  labelText: 'Description'),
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
                                    controller: quantity,
                                    decoration: InputDecoration(
                                        border: OutlineInputBorder(
                                            borderSide:
                                                BorderSide(color: kBlackColor)),
                                        labelText: 'Quantity'),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Container(
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(3))),
                                  margin: EdgeInsets.symmetric(horizontal: 0),
                                  child: DropdownSearch<String>(
                                    items: uomCodeName,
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
                                        initialUom = value.toString();
                                      });
                                    },
                                    selectedItem: initialUom,
                                  ),
                                ),
                              ),

                              // Expanded(
                              //     child: Container(
                              //   height: 50,
                              //   child: TextField(
                              //     controller: uom,
                              //     decoration: InputDecoration(
                              //         border: OutlineInputBorder(
                              //             borderSide:
                              //                 BorderSide(color: kBlackColor)),
                              //         labelText: 'UOM'),
                              //   ),
                              // ))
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
                                    controller: stockUom,
                                    readOnly: true,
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
                                  controller: conversionFactor,
                                  readOnly: true,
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
                          Container(
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius:
                                    BorderRadius.all(Radius.circular(3))),
                            margin: EdgeInsets.symmetric(horizontal: 0),
                            child: DropdownSearch<String>(
                              items: warehouseCodeName,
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
                                  initialWarehouse = value.toString();
                                });
                              },
                              selectedItem: initialWarehouse,
                            ),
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
                                onPressed: () {
                                  for (int i = 0; i < itemData.length; i++) {
                                    if (i == index) {
                                      (itemData[i]['item_code'] = itemId);
                                      (itemData[i]['item_name'] =
                                          itemName.text);
                                      (itemData[i]['schedule_date'] = fromDate);
                                      (itemData[i]['description'] =
                                          description.text);
                                      (itemData[i]['qty'] = quantity.text);
                                      (itemData[i]['warehouse'] =
                                          'Finished Goods - QMA');
                                      // (itemData[i]['uom']=uom.text);
                                      (itemData[i]['uom'] = 'Nos');
                                      // (itemData[i]['stock_uom']=stockUom.text);
                                      (itemData[i]['stock_uom'] = 'Nos');
                                      (itemData[i]['conversion_factor'] =
                                          conversionFactor.text);
                                    }
                                  }

                                  Navigator.pop(context);
                                },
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
