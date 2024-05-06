
import 'package:date_format/date_format.dart';
import 'package:dio/dio.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Helpers/constant.dart';
import '../../services/BaseURL.dart';
import '../Accounts/models/ParentAccountListModel.dart';

class AddSalesTaxesCharges extends StatefulWidget {

  List<Map<String, dynamic>> itemDataSales = [];
  final int? index;

  AddSalesTaxesCharges({Key? key,required this.itemDataSales, @required this.index}) : super(key: key);

  @override
  _AddSalesTaxesCharges createState() => _AddSalesTaxesCharges(this.itemDataSales, this.index);
}

class _AddSalesTaxesCharges extends State<AddSalesTaxesCharges> {
  List<Map<String, dynamic>> itemDataSales = [];
  int? index;
  _AddSalesTaxesCharges(this.itemDataSales, this.index);

  late var type = TextEditingController();
  late var description = TextEditingController();
  late var rate = TextEditingController();
  late var Amount = TextEditingController();
  late var accountHead = TextEditingController();


  var itemNumber;
  String strToken = '';
  String strUserID = '';
  bool strEditAddOn=false;
  bool strCreateAddOn=false;
  String initialUnit = 'Type';
  String unitId = '99';
  var unitListName = [
    'Type',
    'Actual',
    'On Net Total',
    'On Previous Row Amount',
    'On Previous Row Total',
    'On Item Quantity',
  ];

  var unitListId = [
    '99',
    '98',
    '97',
    '96',
    '95',
    '94',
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

      description.text=itemDataSales[itemNumber]['description'];
      initialUnit=itemDataSales[itemNumber]['charge_type'];
      // accountHead.text=itemDataSales[itemNumber]['account_head'];
      initialParentAcct=itemDataSales[itemNumber]['account_head'];
      rate.text=itemDataSales[itemNumber]['rate'].toString();
      Amount.text=itemDataSales[itemNumber]['tax_amount'].toString();

    }


    getParentAcct();
    setState(() {});
  }

  Future<void> getParentAcct() async {
    print(BaseURL.getShippingAccount);
    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.getShippingAccount+'sid='+strToken+'&filters={ "company": "QSS Mobile App","disabled":"No"}',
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
            title:  Text('Sales Taxes and Charges',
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
                          SizedBox(height: 20),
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
                            visible: initialUnit!='Actual',
                            child: Container(
                              height: 50,
                              child: TextField(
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
                            visible: initialUnit=='Actual',
                            child: Container(
                              height: 50,
                              child: TextField(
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

                                  for (int i = 0; i < itemDataSales.length; i++) {
                                    if(i==index){
                                      (itemDataSales[i]['name']='');
                                      (itemDataSales[i]['sales_person']='');
                                      (itemDataSales[i]['account_currency']='INR');
                                      (itemDataSales[i]['charge_type']=initialUnit);
                                      (itemDataSales[i]['account_head']=initialParentAcct);
                                      (itemDataSales[i]['description']=description.text);
                                      (itemDataSales[i]['tax_amount']=Amount.text);
                                      (itemDataSales[i]['rate']=rate.text);
                                      (itemDataSales[i]['total']='0');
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
