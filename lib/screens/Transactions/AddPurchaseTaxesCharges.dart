
import 'package:date_format/date_format.dart';
import 'package:dio/dio.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../helpers/constant.dart';
import '../../services/BaseURL.dart';
import '../Accounts/models/ParentAccountListModel.dart';

class AddPurchaseTaxesCharges extends StatefulWidget {

  List<Map<String, dynamic>> itemDataPurchase = [];
  final int? index;

  AddPurchaseTaxesCharges({Key? key,required this.itemDataPurchase, @required this.index}) : super(key: key);

  @override
  _AddPurchaseTaxesCharges createState() => _AddPurchaseTaxesCharges(this.itemDataPurchase, this.index);
}

class _AddPurchaseTaxesCharges extends State<AddPurchaseTaxesCharges> {
  List<Map<String, dynamic>> itemDataPurchase = [];
  int? index;
  _AddPurchaseTaxesCharges(this.itemDataPurchase, this.index);


  String initialValue = 'Valuation and Total';
  String userTypeId = '99';

  String initialChargetype = 'Actual';
  String ChargetypeId = '99';

  String initialComp = 'Add';
  String compId = '99';

  var compListName = [
    'Add',
    'Deduct',
  ];

  var compListId = [
    '99',
    '98',
  ];

  var itemListName = [
    'Valuation and Total',
    'Valuation',
    'Total',
  ];

  var itemListId = [
    '99',
    '98',
    '97',
  ];

  var ChargetypeListName = [
    'Actual',
    'On Net Total',
    'On Previous Row Amount',
    'On Previous Row Total',
    'On Item Quantity',
  ];

  var ChargetypeListId = [
    '99',
    '98',
    '97',
    '96',
    '95',
  ];


  var parentAcctListName = [
    'Account Head',
  ];

  var parentAcctListId = [
    '99',
  ];

  String initialParentAcct = 'Account Head';
  String ParentAcctId = '99';
  ParentAccountListModel? shippingAccountModel;


  late var rate = TextEditingController();
  late var accountHead = TextEditingController();
  late var description = TextEditingController();
  late var Amount = TextEditingController();

  var itemNumber;
  String strToken = '';
  String strUserID = '';
  bool strEditAddOn=false;
  bool strCreateAddOn=false;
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
    strEditAddOn = prefs.getBool('editAddOn')??false;
    strCreateAddOn = prefs.getBool('createAddOn') ?? false;
    itemNumber = index?.toInt() ?? 0;
    if(strEditAddOn==true){
      initialValue=itemDataPurchase[itemNumber]['category'];
      initialComp=itemDataPurchase[itemNumber]['add_deduct_tax'];
      initialChargetype=itemDataPurchase[itemNumber]['charge_type'];
      // accountHead.text=itemDataPurchase[itemNumber]['account_head'];
      initialParentAcct=itemDataPurchase[itemNumber]['account_head'];
      description.text=itemDataPurchase[itemNumber]['description'];
      rate.text=itemDataPurchase[itemNumber]['rate'].toString();
      Amount.text=itemDataPurchase[itemNumber]['tax_amount'].toString();

    }
    getParentAcct();
    setState(() {});
  }
  Future<void> getParentAcct() async {
    print(BaseURL.getShippingAccount);
    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.getShippingAccount+'sid='+strToken+'&filters={ "company": "QSS Mobile App"}',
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
        shippingAccountModel = ParentAccountListModel.fromJson(response.data);
        setState(() {
          for(var i=0;i<shippingAccountModel!.data!.response!.length;i++){
            parentAcctListName.add(shippingAccountModel?.data?.response?[i].label??'');
            parentAcctListId.add(shippingAccountModel?.data?.response?[i].value??'');

          }
          //  _isLoading = false;
        });
      } else {
        setState(() {
          //  _isLoading = false;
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
            title:  Text('Purchase Taxes and Charges',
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
                        padding: EdgeInsets.only(top: 10.0,left: 20.0,right: 20.0,bottom: 20.0),
                        child: Column(children: [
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
                                    if ((initialValue == 'Valuation' || initialValue == 'Valuation and Total') &&
                                        initialComp == 'Deduct') {
                                      // Reset the selection to 'Add' or the initial value
                                      initialComp = 'Add'; // or you can use initialComp = initialComp;
                                      compId = '99'; // or you can use the corresponding ID


                                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                                          content: Text(
                                              'Cannot select \'Deduct\' when category is for \'Valuation\' or \'Valuation and Total\'')
                                      ));
                                    }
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

                                    if ((initialValue == 'Valuation' || initialValue == 'Valuation and Total') &&
                                        initialComp == 'Deduct') {
                                      // Reset the selection to 'Add' or the initial value
                                      initialComp = 'Add'; // or you can use initialComp = initialComp;
                                      compId = '99'; // or you can use the corresponding ID


                                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                                          content: Text(
                                              'Cannot select \'Deduct\' when category is for \'Valuation\' or \'Valuation and Total\'')
                                      ));
                                    }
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
                                value: initialChargetype,
                                icon: Icon(
                                  Icons.keyboard_arrow_down,
                                  color: Colors.black,
                                ),
                                items: ChargetypeListName.map((String items) {
                                  return DropdownMenuItem(
                                      value: items, child: Text(items));
                                }).toList(),
                                onChanged: (String? newValue) {
                                  setState(() {
                                    initialChargetype = newValue ?? '';

                                    for (int i = 0;
                                    i < ChargetypeListName.length;
                                    i++) {
                                      if (ChargetypeListName == ChargetypeListName[i]) {
                                        ChargetypeId = ChargetypeListId[i];
                                      }
                                    }
                                    print(initialChargetype);
                                    print(ChargetypeId);
                                  });
                                },
                              ),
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
                              items: parentAcctListName,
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
                                  initialParentAcct = value.toString();
                                });
                              },
                              selectedItem: initialParentAcct,
                            ),
                          ),
                          const SizedBox(height: 20.0),

                          Visibility(
                            visible: initialChargetype!='Actual',
                            child: Container(
                              height: 50,
                              child: TextField(
                                //readOnly: initialChargetype!='Actual',
                                controller: rate,
                                decoration: InputDecoration(
                                    border: OutlineInputBorder(
                                        borderSide: BorderSide(color: kBlackColor)
                                    ),
                                    labelText: 'Rate'),
                              ),
                            ),
                          ),


                          Visibility(
                            visible: initialChargetype=='Actual',
                            child: Container(
                              height: 50,
                              child: TextField(
                                //readOnly: initialChargetype=='Actual',
                                controller: Amount,
                                decoration: InputDecoration(
                                    border: OutlineInputBorder(
                                        borderSide:
                                        BorderSide(color: kBlackColor)),
                                    labelText: 'Amount'),
                              ),
                            ),
                          ),

                          SizedBox(height: 20,),
                          Container(
                            height: 100,
                            child: TextField(
                              controller: description,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide(color: kBlackColor)
                                  ),
                                  labelText: 'Description'),
                            ),
                          ),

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

                                  for (int i = 0; i < itemDataPurchase.length; i++) {
                                    if(i==index){
                                      (itemDataPurchase[i]['name']='');
                                     // (itemDataPurchase[i]['type']=initialValue);
                                      (itemDataPurchase[i]['category']=initialValue);
                                      (itemDataPurchase[i]['add_deduct_tax']=initialComp);
                                      (itemDataPurchase[i]['description']=description.text);
                                      (itemDataPurchase[i]['rate']=rate.text);
                                      (itemDataPurchase[i]['charge_type']=initialChargetype);
                                      (itemDataPurchase[i]['account_head']=initialParentAcct);
                                      (itemDataPurchase[i]['tax_amount']=Amount.text);
                                      (itemDataPurchase[i]['total']="0");

                                    }
                                  }

                                  Navigator.pop(context);


                                },
                              ),
                            ),
                          ),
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