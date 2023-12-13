
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:erp_next_app/screens/Items%20And%20Pricing/models/ItemUnit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../helpers/constant.dart';
import '../../services/BaseURL.dart';
import 'models/ItemGroupModel.dart';
import 'models/ItemListModel.dart';

class CreateItemScreen extends StatefulWidget {
  final ItemListModel? itemListModel;
   final int? index;
  const CreateItemScreen({Key? key,@required this.itemListModel,@required this.index}) : super(key: key);

  @override
  _CreateItemScreen createState() => _CreateItemScreen(this.itemListModel,this.index);
}

class _CreateItemScreen extends State<CreateItemScreen> {
  ItemListModel? itemListModel;
  int? index;
  _CreateItemScreen(this.itemListModel,this.index);
  String? initialValue='Select Group';
  String userTypeId = '99';

  String initialUnit = 'Select Unit';
  String unitId = '99';
  bool checkTerms=false;
  int? strMaintainStock;
  bool _isLoading=true;

  String strLoginId="";
  String strLoginUserType="";

  ItemGroupModel? itemGroupModel;
  ItemUnit? itemUnit;

  late var itemName = TextEditingController();
  late var openingStock = TextEditingController();




  var itemListName = [
  'Select Group',
  ];

  var itemListId = [
    '99',
  ];

  var unitListName = [
    'Select Unit',
  ];

  var unitListId = [
    '99',
  ];


  String strToken='';
  String strUserID='';
  bool strEditStatus=false;
  bool strCreateStatus=false;
  var itemNumber;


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
      itemName.text = itemListModel?.data?.response?[itemNumber].itemName??"";
      initialValue = itemListModel?.data?.response?[itemNumber].itemGroup??"";
      initialUnit = itemListModel?.data?.response?[itemNumber].stockUom??"";
      if(itemListModel?.data?.response?[itemNumber].isStockItem==1){
        checkTerms=true;
      }
      else{
        checkTerms=false;
      }
      initialUnit = itemListModel?.data?.response?[itemNumber].stockUom??"";
      openingStock.text = itemListModel?.data?.response?[itemNumber].openingStock.toString()??'0';
    }

    getItemGroup();
    getUnits();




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

    print(BaseURL.updateItem);

    var body =  {
      "sid": strToken,
      "data":
      {
        "name": itemListModel?.data?.response?[itemNumber].name??"",
        "item_name": itemName.text,
        "item_group": initialValue,
        "stock_uom": initialUnit,
       /* "is_stock_item": strMaintainStock,*/
        "is_stock_item": 1,
        "opening_stock": openingStock.text,
        "company": "QSS Mobile App"
      },

    };
    print(body);

    Dio dio = Dio();
    Response response = await dio.post(
      BaseURL.updateItem,
      data:jsonEncode(body),
    );
    try{

      Navigator.pop(context);
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        Fluttertoast.showToast(
          msg: 'Item Updated',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
      } else {

      }
    }
    on DioError catch (e) {
      print(e.response?.data);
      print(e.response?.headers);
    }

  }

  Future<void> createItem() async {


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

    print(BaseURL.createItem);

    var body =  {
      "sid": strToken,
      "data":
      {
        "item_name": itemName.text,
        "item_group": initialValue,
        "stock_uom": initialUnit,
        "company": "QSS Mobile App",
      },

    };

    Dio dio = Dio();
    Response response = await dio.post(
      BaseURL.createItem,
      data:jsonEncode(body),
    );
    try{

      Navigator.pop(context);
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        Fluttertoast.showToast(
          msg: 'Item Created',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
      } else {

      }
    }
    on DioError catch (e) {
      print(e.response?.data);
      print(e.response?.headers);
    }

  }

  Future<void> getItemGroup() async {

    Dio dio = Dio();
    Response response = await dio.get(
     // BaseURL.getItemGroup+'Type=Role&PartyId='+strLoginId,
      BaseURL.getItemGroup+'sid='+strToken,
    );
    try{
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        itemGroupModel = ItemGroupModel.fromJson(response.data);
        setState(() {
          for(var i=0;i<itemGroupModel!.data!.response!.length;i++){
            itemListName.add(itemGroupModel?.data?.response?[i].label??'');
            itemListId.add(itemGroupModel?.data?.response?[i].value??'');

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

  Future<void> getUnits() async {

    Dio dio = Dio();
    Response response = await dio.get(
      // BaseURL.getItemGroup+'Type=Role&PartyId='+strLoginId,
      BaseURL.getUnits+'sid='+strToken,
    );
    try{
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        itemUnit = ItemUnit.fromJson(response.data);
        setState(() {
          for(var i=0;i<itemUnit!.data!.response!.length;i++){
            unitListName.add(itemUnit?.data?.response?[i].label??'');
            unitListId.add(itemUnit?.data?.response?[i].value??'');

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
  @override
  Widget build(BuildContext context) {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: []);
    return Scaffold(
      body: Scaffold(
          appBar: AppBar(
            toolbarHeight: 60,
            elevation: 0,
            centerTitle: true,
            backgroundColor:kBlackColor,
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
            title:  Text('Create Item',
              style: TextStyle(
                  fontSize: 20,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Roboto'),
            ),

          ),
          body: Stack(
            children: <Widget>[



              Padding(padding: EdgeInsets.only(top: 0),
                child: SingleChildScrollView(

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [

                      Padding(
                        padding: EdgeInsets.only(top: 20.0,left: 20.0,right: 20.0,bottom: 20.0),
                        child: Column(children: [

                          Container(
                            height: 50,
                            child: TextField(
                              controller: itemName,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide(color: kBlackColor)
                                  ),
                                  labelText: 'Item Name'),
                            ),
                          ),

                          const SizedBox(height: 20.0),

                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 10),
                            decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(color:Colors.black38),
                                borderRadius: BorderRadius.all(Radius.circular(3))
                            ),
                            margin: EdgeInsets.symmetric(horizontal: 0),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton(
                                isExpanded: true,
                                iconEnabledColor: Colors.white,
                                style: TextStyle(color: Colors.black, fontSize: 16),
                                dropdownColor: Colors.white,
                                focusColor: Colors.black,
                                value: initialValue,
                                icon: Icon(Icons.keyboard_arrow_down,color: Colors.black,),
                                items: itemListName.map((String items) {
                                  return DropdownMenuItem(value: items, child: Text(items));
                                }).toList(),

                                onChanged: (String? newValue) {
                                  setState(() {
                                    initialValue = newValue??'';

                                    for(int i=0;i<itemListName.length;i++){
                                      if(initialValue==itemListName[i]){
                                        userTypeId=itemListId[i];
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
                                border: Border.all(color:Colors.black38),
                                borderRadius: BorderRadius.all(Radius.circular(3))
                            ),
                            margin: EdgeInsets.symmetric(horizontal: 0),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton(
                                isExpanded: true,
                                iconEnabledColor: Colors.white,
                                style: TextStyle(color: Colors.black, fontSize: 16),
                                dropdownColor: Colors.white,
                                focusColor: Colors.black,
                                value: initialUnit,
                                icon: Icon(Icons.keyboard_arrow_down,color: Colors.black,),
                                items: unitListName.map((String items) {
                                  return DropdownMenuItem(value: items, child: Text(items));
                                }).toList(),
                                onChanged: (String? newValue) {
                                  setState(() {
                                    initialUnit = newValue??'';

                                    for(int i=0;i<unitListName.length;i++){
                                      if(initialUnit==unitListName[i]){
                                        unitId=unitListId[i];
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
                          Container(
                            height: 50,
                            child: TextField(
                                   controller: openingStock,
                              keyboardType: TextInputType.phone,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide(color: appColor)
                                  ),
                                  labelText: 'Opening Stock'),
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
                                  labelText: 'Selling Price'),
                            ),
                          ),
                          const SizedBox(height: 10.0),*/

                          Padding(
                            padding: const EdgeInsets.only(right: 0),
                            child: CheckboxListTile(
                              checkColor:Colors.white,
                              contentPadding: EdgeInsets.zero,
                              title: Text(
                                "Maintain Stock",
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.black,
                                  fontFamily: 'Roboto',
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                              value: checkTerms,
                              onChanged: (newValue) {
                                setState(() {
                                  checkTerms = newValue ?? true;
                                  if(checkTerms==true){
                                    strMaintainStock=1;
                                  }
                                  else{
                                    strMaintainStock=0;
                                  }
                                });
                              },
                              controlAffinity: ListTileControlAffinity
                                  .leading, //  <-- leading Checkbox
                            )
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
                                    'Create Item',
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
                                        borderRadius: BorderRadius.circular(10)),
                                  ),
                                  onPressed: () {
                                    createItem();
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
                                          updateItem();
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

                                        });

                                      },
                                    ),
                                  ),
                                ),

                              ],
                            ),
                          )
                        ]
                        ),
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
