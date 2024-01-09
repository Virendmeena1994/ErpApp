
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:erp_next_app/screens/Items%20And%20Pricing/models/ItemAlternateModal.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../helpers/APIService.dart';
import '../../helpers/constant.dart';
import '../../services/BaseURL.dart';
import 'models/ItemGroupModel.dart';

class CreateItemAlternate extends StatefulWidget {
  final ItemAlternateModel? priceListModel;
  final int? index;

  const CreateItemAlternate({Key? key,@required this.priceListModel,@required this.index}) : super(key: key);

  @override
  _CreateItemAlternate createState() => _CreateItemAlternate(this.priceListModel,this.index);
}

class _CreateItemAlternate extends State<CreateItemAlternate> {


  ItemAlternateModel? priceListModel;
  int? index;
  _CreateItemAlternate(this.priceListModel,this.index);
  late var itemName = TextEditingController();
  late var alternateItemName = TextEditingController();
  bool strEditStatus=false;
  bool strCreateStatus=false;
  var itemNumber;
  String strToken='';
  String strUserID='';
  int? strMaintainStock;

  String initialValue = '99';
  String userTypeId = 'Item Code';

  String initialUnit = '99';
  String unitId = 'Alternate Item Code';
  var itemListName = [
    '99',
  ];

  var itemListId = [
    'Item Code',
  ];

  var unitListName = [
    'Alternate Item Code',

  ];

  var unitListId = [
    '99',
  ];

  ItemGroupModel? itemGroupModel;
  bool checkTerms=false;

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
      userTypeId = priceListModel?.data?.response?[itemNumber].itemCode??"";
      unitId = priceListModel?.data?.response?[itemNumber].alternativeItemCode??"";
      itemName.text = priceListModel?.data?.response?[itemNumber].itemName??"";
      alternateItemName.text = priceListModel?.data?.response?[itemNumber].alternativeItemName??"";
      if(priceListModel?.data?.response?[itemNumber].two_way==0){
        checkTerms=false;
      }
      else{
        checkTerms=true;
      }
    }

    getItemCode();
    getItemAlternateCode();
    setState(() {

    });
  }

  Future<void> getItemCode() async {

    Dio dio = Dio();
    Response response = await dio.get(
      // BaseURL.getItemGroup+'Type=Role&PartyId='+strLoginId,
      BaseURL.getItemCode+'sid='+strToken+'&filters=[["allow_alternative_item", "=", 1]]',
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
         // _isLoading = false;
        });
      } else {
        setState(() {
         // _isLoading = false;
        });
      }
    }
    on DioError catch (e) {
      print(e.response?.data);
      print(e.response?.headers);
    }

  }

  Future<void> getItemAlternateCode() async {

    Dio dio = Dio();
    Response response = await dio.get(
      // BaseURL.getItemGroup+'Type=Role&PartyId='+strLoginId,
      BaseURL.getItemCode+'sid='+strToken,
    );
    try{
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        itemGroupModel = ItemGroupModel.fromJson(response.data);
        setState(() {
          for(var i=0;i<itemGroupModel!.data!.response!.length;i++){
            unitListName.add(itemGroupModel?.data?.response?[i].label??'');
            unitListId.add(itemGroupModel?.data?.response?[i].value??'');

          }
          // _isLoading = false;
        });
      } else {
        setState(() {
          // _isLoading = false;
        });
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


    var body =  {

      "sid": strToken,
      "user_id": strUserID,
      "data":{
     //   "item_code": itemCode.text,
        "item_code": userTypeId,
        "alternative_item_code": unitId,
        "company": "QSS Mobile App",
        "two_way": strMaintainStock
      }
    };
    print(BaseURL.createItemAlternate);
    print(body.toString());

    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.createItemAlternate,
        data:jsonEncode(body),
        options: Options(
          followRedirects: false,
          validateStatus: (status) {
            return status! < 500;
          },
        )
    );
    try{

      Navigator.pop(context);
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        Fluttertoast.showToast(
          msg: 'Item Alternate Created',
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
    }
    on DioError catch (e) {
      print(e.response?.data);
      print(e.response?.headers);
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

    print(BaseURL.updateItemAlternate);

    var body =  {
      "sid": strToken,
      "user_id":strUserID,
      "data": {
        "name": priceListModel?.data?.response?[itemNumber].name??"",
        "item_code": userTypeId,
        "alternative_item_code": unitId,
        "company": "QSS Mobile App",
        "two_way": strMaintainStock

      }
    };
    print(body);

    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.updateItemAlternate,
        data:jsonEncode(body),
        options: Options(
          followRedirects: false,
          validateStatus: (status) {
            return status! < 500;
          },
        )
    );
    try{

      Navigator.pop(context);
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        Fluttertoast.showToast(
          msg: 'Item Alternate Updated',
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
    }
    on DioError catch (e) {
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

    APIService service=APIService();
    String forname='Item Alternative';
    Response response= await service.deleteData(strToken, strUserID,forname,priceListModel?.data?.response?[itemNumber].name??"");
    try{
      var resData = response.data['data'];
      print(resData);
      var strStatus = resData['status'];
      var strMessage = resData['message'];
      print(strStatus);
      print(strMessage);
      Navigator.pop(context);
      if (strStatus == 'Success') {
        Fluttertoast.showToast(
          msg: 'Item Deleted',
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
    }
    on DioError catch (e) {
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
            title:  Text('Create Item Alternative',
              style: TextStyle(
                  fontSize: 20,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Roboto'),
            ),

          ),
          body: Stack(
            children: <Widget>[



              Padding(padding: EdgeInsets.only(top: 50),
                child: SingleChildScrollView(

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [

                      Padding(
                        padding: EdgeInsets.only(top: 20.0,left: 20.0,right: 20.0,bottom: 20.0),
                        child: Column(children: [

                          Container(

                            decoration: BoxDecoration(
                                color: Colors.white,

                                borderRadius: BorderRadius.all(Radius.circular(3))
                            ),
                            margin: EdgeInsets.symmetric(horizontal: 0),
                            child: DropdownSearch<String>(
                              items: itemListId,
                              popupProps: PopupProps.menu(
                                showSearchBox: true,
                              ),
                              dropdownButtonProps: DropdownButtonProps(color: Colors.black,),
                              dropdownDecoratorProps: DropDownDecoratorProps(
                                textAlignVertical: TextAlignVertical.center,

                              ),
                              onChanged: (value) {
                                setState(() {
                                  userTypeId = value.toString();
                                 for(int i=0;i<itemListId.length;i++){
                                    if(userTypeId==itemListId[i]){
                                      initialValue=itemListName[i];
                                      itemName.text=initialValue;
                                    }
                                  }
                                });
                              },
                             // selectedItem: initialValue=userTypeId,
                              selectedItem: userTypeId,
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
                                      borderSide: BorderSide(color: kBlackColor)
                                  ),
                                  labelText: 'Item Name'),
                            ),
                          ),
                          const SizedBox(height: 20.0),
                          Container(

                            decoration: BoxDecoration(
                                color: Colors.white,

                                borderRadius: BorderRadius.all(Radius.circular(3))
                            ),
                            margin: EdgeInsets.symmetric(horizontal: 0),
                            child: DropdownSearch<String>(
                              items: unitListId,
                              popupProps: PopupProps.menu(
                                showSearchBox: true,
                              ),
                              dropdownButtonProps: DropdownButtonProps(color: Colors.black,),
                              dropdownDecoratorProps: DropDownDecoratorProps(
                                textAlignVertical: TextAlignVertical.center,

                              ),
                              onChanged: (value) {
                                setState(() {

                                  unitId = value.toString();
                                  for(int i=0;i<unitListId.length;i++){
                                    if(unitId==unitListId[i]){
                                      initialUnit=unitListName[i];
                                      alternateItemName.text=initialUnit;
                                    }
                                  }
                                });
                              },
                              selectedItem: unitId,
                            ),
                          ),
                          const SizedBox(height: 20.0),
                          Container(
                            height: 50,
                            child: TextField(
                              readOnly: true,
                              controller: alternateItemName,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide(color: kBlackColor)
                                  ),
                                  labelText: 'Alternate Item Name'),
                            ),
                          ),
                          const SizedBox(height: 20.0),


                          Padding(
                              padding: const EdgeInsets.only(right: 0),
                              child: CheckboxListTile(
                                checkColor:Colors.white,
                                contentPadding: EdgeInsets.zero,
                                title: Text(
                                  "Is Two Way",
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
                                        deleteItem();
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
