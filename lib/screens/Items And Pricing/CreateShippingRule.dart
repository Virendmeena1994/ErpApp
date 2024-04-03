
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:erp_next_app/screens/Accounts/CostCenterList.dart';
import 'package:erp_next_app/screens/Items%20And%20Pricing/models/AddShippingCondition.dart';
import 'package:erp_next_app/screens/Items%20And%20Pricing/models/CostCenterModel.dart';
import 'package:erp_next_app/screens/Items%20And%20Pricing/models/ShippingAccountModel.dart';
import 'package:erp_next_app/screens/Items%20And%20Pricing/models/ShippingConditionModel.dart';
import 'package:erp_next_app/screens/Items%20And%20Pricing/models/ShippingRuleModel.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:group_radio_button/group_radio_button.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Helpers/constant.dart';
import '../../helpers/APIService.dart';
import '../../services/BaseURL.dart';
import 'models/CountryModel.dart';

class CreateShippingRule extends StatefulWidget {
  final ShippingRuleModel? priceListModel;
  final int? index;
  const CreateShippingRule({Key? key,@required this.priceListModel,@required this.index}) : super(key: key);

  @override
  _CreateShippingRule createState() => _CreateShippingRule(this.priceListModel,this.index);
}

class _CreateShippingRule extends State<CreateShippingRule> {

  ShippingRuleModel? priceListModel;
  int? index;
  _CreateShippingRule(this.priceListModel,this.index);

  String initialValue = 'Cost Center';
  String userTypeId = '99';

  String initialUnit = 'Select Country';
  String unitId = '99';

  String initialAccount = 'Shipping Account';
  String accountId = '99';

  bool checkTerms=false;
  bool _isLoading=true;

  String strLoginId="";
  String strLoginUserType="";

 // UserTypeModel? userTypeModel;
  var itemListName = [
    'Cost Center',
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

  var accountListName = [
    'Shipping Account',
  ];

  var accountListId = [
    '99',
  ];



  int _stackIndex = 0;


  String _verticalGroupValue = "Selling";

  final _status = ["Selling", "Buying"];

  String accountRadio = "Fixed";

  final account_tatus = ["Fixed", "Net Total","Net Weight"];
  late var ruleName = TextEditingController();
  late var shippingAmount = TextEditingController();
  bool strShipAmount=true;
  bool strShipCondition=false;

  String strBuy='0';
  String strSell='0';
  String strUom='0';
  String strToken='';
  String strUserID='';
  bool strEditStatus=false;
  bool strCreateStatus=false;
  var itemNumber;
  CountryModel? countryModel;
  CostCenterModel? costCenterModel;
  ShippingAccountModel? shippingAccountModel;
  ShippingConditionModel? shippingConditionModel;
  List<DataRow> _rowListCondition = [];
  List<Map<String, dynamic>> itemData = [];
  @override
  void initState() {
    super.initState();
    getStringValuesSF();

  }


  void _addRowCondition() {
    // Built in Flutter Method.
    setState(() {



      itemData.add({
        "from_value": "",
        "to_value": "",
        "shipping_amount": "",
      });

      _rowListCondition.clear();
      setState(() {
        for (int i = 0; i < itemData.length; i++) {
          _rowListCondition.add(DataRow(cells: <DataCell>[
            DataCell(Center(child: Text(i.toString()))), //s sno
            DataCell(Center(child: Text(itemData[i]['from_value']))),
            DataCell(Center(child: Text(itemData[i]['to_value']))),
            DataCell(Center(child: Text(itemData[i]['shipping_amount']))),
            DataCell(showEditIcon: true, onTap: () async {
              SharedPreferences prefs = await SharedPreferences.getInstance();
              prefs.setBool('editAddOn', false);
              prefs.setBool('createAddOn', true);

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      AddShippingCondition(itemData: itemData, index: i),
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

    });
  }
  updateList(int position) {
    print(itemData);

    setState(() {
      _rowListCondition.clear();
      for (int i = 0; i < itemData.length; i++) {
        _rowListCondition.add(DataRow(cells: <DataCell>[
          DataCell(Center(child: Text(i.toString()))), //s sno
          DataCell(Center(child: Text(itemData[i]['from_value']))),
          DataCell(Center(child: Text(itemData[i]['to_value']))),
          DataCell(Center(child: Text(itemData[i]['shipping_amount']))),
          DataCell(showEditIcon: true, onTap: () async {

            SharedPreferences prefs = await SharedPreferences.getInstance();
            prefs.setBool('editAddOn', true);
            prefs.setBool('createAddOn', false);
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    AddShippingCondition(itemData: itemData, index: i),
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
  getStringValuesSF() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    //Return String
    strToken= prefs.getString('userToken')??'';
    strUserID= prefs.getString('strUserID')??'';
    strEditStatus= prefs.getBool('editStatus')??false;
    strCreateStatus= prefs.getBool('createStatus')??false;
    if(strEditStatus==true){

      itemNumber = index?.toInt() ?? 0;
      initialAccount = priceListModel?.data?.response?[itemNumber].account??"";
      initialValue = priceListModel?.data?.response?[itemNumber].costCenter??"";
      ruleName.text = priceListModel?.data?.response?[itemNumber].label??"";
      shippingAmount.text = priceListModel?.data?.response?[itemNumber].shippingAmount.toString()??"";
      _verticalGroupValue = priceListModel?.data?.response?[itemNumber].shippingRuleType??"";
      accountRadio = priceListModel?.data?.response?[itemNumber].calculateBasedOn??"";
      print("Virend  "+accountRadio);

      if(accountRadio=='Fixed'){

        strShipAmount=true;
        strShipCondition=false;

      }
      else{
        strShipAmount=false;
        strShipCondition=true;

      }
      if(accountRadio=="Net Weight"||accountRadio=="Net Total"){
        getItemId();
      }

    }

    getCountry();
    getCostCenter();
    getAccount();
    setState(() {

    });
  }
  Future<void> getItemId() async {

    APIService service=APIService();
    String forname='Shipping Rule';
    Response response= await service.getDataItem(strToken, strUserID,forname,priceListModel?.data?.response?[itemNumber].name??'');
    try {
      shippingConditionModel = ShippingConditionModel.fromJson(response.data);
      //Navigator.pop(context);
      setState(() {
        //  print(response.data);
        print('Check Length');
        print(shippingConditionModel?.data?.response?.conditions?.length);
        if(shippingConditionModel?.data?.response?.conditions?.length!=0&&shippingConditionModel?.data?.response?.conditions?.length!=null){
          _isLoading = false;
          int num=shippingConditionModel?.data?.response?.conditions?.length??0;
          for(int i=0;i<num;i++){

            itemData.add({
              "from_value": shippingConditionModel?.data?.response?.conditions?[i].fromValue.toString()??'',
              "to_value": shippingConditionModel?.data?.response?.conditions?[i].toValue.toString()??'',
              "shipping_amount": shippingConditionModel?.data?.response?.conditions?[i].shippingAmount.toString(),
            });
          }

          _rowListCondition.clear();
          setState(() {
            for (int i = 0; i < itemData.length; i++) {
              _rowListCondition.add(DataRow(cells: <DataCell>[
                DataCell(Center(child: Text(i.toString()))), //s sno
                DataCell(Center(child: Text(itemData[i]['from_value']))),
                DataCell(Center(child: Text(itemData[i]['to_value']))),
                DataCell(Center(child: Text(itemData[i]['shipping_amount']))),
                DataCell(showEditIcon: true, onTap: () async {
                  SharedPreferences prefs = await SharedPreferences.getInstance();
                  prefs.setBool('editAddOn', true);
                  prefs.setBool('createAddOn', false);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          AddShippingCondition(itemData: itemData, index: i),
                    ),
                  ).then((value) {
                    setState(() {
                      updateList(i);
                    });
                  });
                }, Center(child: Text('Edit'))),
              ]));
            }
            print(_rowListCondition.length);
          });
        }
        else{
          _isLoading = false;
          //itemNotFound = false;
        }

      });

    } on DioError catch (e) {
      print(e.response?.data);
      print(e.response?.headers);
    }
  }
  Future<void> getCountry() async {
    print(BaseURL.getCountry);
    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.getCountry+'sid='+strToken,
        options: Options(
          followRedirects: false,
          validateStatus: (status) {
            return status! < 500;
          },
        )
    );
    try{
     // print(response.data);
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        countryModel = CountryModel.fromJson(response.data);
        setState(() {
          for(var i=0;i<countryModel!.data!.response!.length;i++){
            unitListName.add(countryModel?.data?.response?[i].label??'');
            unitListId.add(countryModel?.data?.response?[i].value??'');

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

  Future<void> getCostCenter() async {
    print(BaseURL.getCostCenter);
    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.getCostCenter+'sid='+strToken,
        options: Options(
          followRedirects: false,
          validateStatus: (status) {
            return status! < 500;
          },
        )
    );
    try{
    //  print(response.data);
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        costCenterModel = CostCenterModel.fromJson(response.data);
        setState(() {
          for(var i=0;i<costCenterModel!.data!.response!.length;i++){
            itemListName.add(costCenterModel?.data?.response?[i].label??'');
            itemListId.add(costCenterModel?.data?.response?[i].value??'');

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

  Future<void> getAccount() async {
    print(BaseURL.getShippingAccount);
    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.getShippingAccount+'sid='+strToken,
        options: Options(
          followRedirects: false,
          validateStatus: (status) {
            return status! < 500;
          },
        )
    );
    try{
     // print(response.data);
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        shippingAccountModel = ShippingAccountModel.fromJson(response.data);
        setState(() {
          for(var i=0;i<shippingAccountModel!.data!.response!.length;i++){
            accountListName.add(shippingAccountModel?.data?.response?[i].label??'');
            accountListId.add(shippingAccountModel?.data?.response?[i].value??'');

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

  Future<void> createRule() async {
    String strShipAmount="";
    if(accountRadio=='Fixed'){

       strShipAmount=shippingAmount.text;

    }
    else{
      strShipAmount="0";

    }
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
        "label": ruleName.text,
        "disabled": "0",
        "shipping_rule_type": _verticalGroupValue,
        "company": "QSS Mobile App",
        "account": initialAccount,
        "cost_center": initialValue,
        "calculate_based_on": accountRadio,
        "shipping_amount":strShipAmount,
        "conditions": itemData
       /* "conditions": [
          {
            "from_value": "1.0",
            "to_value": "100.0",
            "shipping_amount": "10.0"
          },
          {
            "from_value": "101.0",
            "to_value": "500.0",
            "shipping_amount": "200.0"
          }
        ]*/
      }
    };
    print(BaseURL.createShippingRule);
    print(body.toString());

    Dio dio = Dio();
    Response response = await dio.post(
      BaseURL.createShippingRule,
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
          msg: 'Shipping Rule Created',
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

    print(BaseURL.deleteItem);

    var body =  {
      "sid": strToken,
      "user_id": strUserID,
      "data":
      {
        "name": priceListModel?.data?.response?[itemNumber].label??"",
        "doctype": "Shipping Rule",
      },

    };
    print(body);

    Dio dio = Dio();
    Response response = await dio.delete(
        BaseURL.deleteItem,
        data:jsonEncode(body),
        options: Options(
          followRedirects: false,
          validateStatus: (status) {
            return status! < 500;
          },
        )
    );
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
    }
    on DioError catch (e) {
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
    String strShipAmount="";
    if(accountRadio=='Fixed'){

      strShipAmount=shippingAmount.text;

    }
    else{
      strShipAmount="0";

    }
    var body =  {
      "sid": strToken,
      "user_id":strUserID,
      "data":{
        "name": priceListModel?.data?.response?[itemNumber].name??"",
        "label": ruleName.text,
        "disabled": "0",
        "shipping_rule_type": _verticalGroupValue,
        "company": "QSS Mobile App",
        "account": initialAccount,
        "cost_center": initialValue,
        "calculate_based_on": accountRadio,
        "shipping_amount": strShipAmount,
        "conditions": itemData

      }

    };
    print(body);

    Dio dio = Dio();
    Response response = await dio.post(
      BaseURL.updateShippingRule,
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
          msg: 'Shipping Rule Updated',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
        Navigator.of(context).pop();
      } else {
        Fluttertoast.showToast(
          msg: response.data['exc_type']+": "+resData['message'],
          toastLength: Toast.LENGTH_LONG,
          gravity: ToastGravity.BOTTOM,
        );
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
            title:  Text('Create Rule',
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
                              controller: ruleName,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide(color: kBlackColor)
                                  ),
                                  labelText: 'Shipping Rule'),
                            ),
                          ),



                          const SizedBox(height: 10.0),


                          RadioGroup<String>.builder(
                            direction: Axis.horizontal,
                            groupValue: _verticalGroupValue,
                            activeColor: Colors.black,
                            horizontalAlignment: MainAxisAlignment.spaceEvenly,
                            onChanged: (value) => setState(() {
                              _verticalGroupValue = value ?? '';
                            }),
                            items: _status,
                            textStyle: const TextStyle(
                              fontSize: 15,
                              color: Colors.black,
                            ),
                            itemBuilder: (item) => RadioButtonBuilder(
                              item,
                            ),
                          ),
                          const SizedBox(height: 10.0),



                         /* Container(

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
                          ),*/

                          const SizedBox(height: 20.0),

                          Container(

                            decoration: BoxDecoration(
                                color: Colors.white,

                                borderRadius: BorderRadius.all(Radius.circular(3))
                            ),
                            margin: EdgeInsets.symmetric(horizontal: 0),
                            child: DropdownSearch<String>(
                              items: accountListName,
                              popupProps: PopupProps.menu(
                                showSearchBox: true,
                              ),
                              dropdownButtonProps: DropdownButtonProps(color: Colors.black,),
                              dropdownDecoratorProps: DropDownDecoratorProps(
                                textAlignVertical: TextAlignVertical.center,

                              ),
                              onChanged: (value) {
                                setState(() {
                                  initialAccount = value.toString();
                                });
                              },
                              selectedItem: initialAccount,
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
                              items: itemListName,
                              popupProps: PopupProps.menu(
                                showSearchBox: true,
                              ),
                              dropdownButtonProps: DropdownButtonProps(color: Colors.black,),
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
                          const SizedBox(height: 10.0),

                          RadioGroup<String>.builder(
                            direction: Axis.vertical,
                            groupValue: accountRadio,
                            activeColor: Colors.black,
                            horizontalAlignment: MainAxisAlignment.spaceBetween,
                            onChanged: (value) => setState(() {
                              accountRadio = value ?? '';
                              if(accountRadio=='Fixed'){

                                strShipAmount=true;
                                strShipCondition=false;

                              }
                              else{
                                strShipAmount=false;
                                strShipCondition=true;

                              }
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

                          Visibility(
                            visible: strShipAmount,
                            child: Container(
                              height: 50,
                              child: TextField(
                                controller: shippingAmount,
                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(
                                    border: OutlineInputBorder(
                                        borderSide: BorderSide(color: appColor)
                                    ),
                                    labelText: 'Shipping Amount'),
                              ),
                            ),
                          ),

                          const SizedBox(height: 20.0),



                          Visibility(
                            visible: strShipCondition,
                            child: Card(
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
                                          'Shipping Rule Conditions',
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
                                                  label: Text('From Value'),
                                                ),

                                                DataColumn(
                                                  label: Text('To Value'),
                                                ),
                                                DataColumn(
                                                  label: Container(
                                                    child: Text('Amount'),
                                                  ),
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
                                              rows: _rowListCondition)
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
                                                    _addRowCondition();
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
                                                    _rowListCondition.removeLast();
                                                    itemData.removeLast();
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
                                        borderRadius: BorderRadius.circular(25)),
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
