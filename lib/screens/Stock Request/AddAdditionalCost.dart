
import 'package:date_format/date_format.dart';
import 'package:dio/dio.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:group_radio_button/group_radio_button.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../helpers/constant.dart';
import '../../services/BaseURL.dart';
import '../Items And Pricing/models/ShippingAccountModel.dart';

class AddAdditionalCost extends StatefulWidget {
  List<Map<String, dynamic>> itemDataCost = [];
  final int? index;

   AddAdditionalCost({Key? key,required this.itemDataCost, @required this.index}) : super(key: key);

  @override
  _AddAdditionalCost createState() => _AddAdditionalCost(this.itemDataCost, this.index);
}

class _AddAdditionalCost extends State<AddAdditionalCost> {

  List<Map<String, dynamic>> itemDataCost = [];
  int? index;
  _AddAdditionalCost(this.itemDataCost, this.index);

  late var expenseAccount = TextEditingController(text: 'Direct Income - QMA');
  late var description = TextEditingController();
  late var amount = TextEditingController();
  late var currency = TextEditingController(text: 'INR');
  late var exchangeRate = TextEditingController();
  var itemNumber;
  String strToken = '';
  String strUserID = '';
  bool strEditAddOn=false;
  bool strCreateAddOn=false;
  ShippingAccountModel? shippingAccountModel;
  String initialAccount = 'Expense Account';
  String accountId = '99';

  var accountListName = [
    'Expense Account',
  ];

  var accountListId = [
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
    strEditAddOn = prefs.getBool('editAddOn')??false;
    strCreateAddOn = prefs.getBool('createAddOn') ?? false;
    itemNumber = index?.toInt() ?? 0;
    if(strEditAddOn==true){
      expenseAccount.text=itemDataCost[itemNumber]['expense_account'];
      currency.text=itemDataCost[itemNumber]['account_currency'];
      exchangeRate.text=itemDataCost[itemNumber]['exchange_rate'];
      description.text=itemDataCost[itemNumber]['description'];
      amount.text=itemDataCost[itemNumber]['amount'];
    }


    getAccount();
    setState(() {});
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
         // _isLoading = false;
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
            title:  Text('Additonal Cost',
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
                          SizedBox(height: 20),
                          Container(
                            height: 50,
                            child: TextField(
                              controller: amount,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide(color: kBlackColor)
                                  ),
                                  labelText: 'Amount'),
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
                                    controller: currency,
                                    readOnly: true,
                                    decoration: InputDecoration(
                                        border: OutlineInputBorder(
                                            borderSide: BorderSide(color: kBlackColor)
                                        ),
                                        labelText: 'Account Currency'),
                                  ),
                                ),
                              ),
                              SizedBox(width: 10),
                              Expanded(
                                child: Container(
                                  height: 50,
                                  child: TextField(
                                    controller: exchangeRate,
                                    decoration: InputDecoration(
                                        border: OutlineInputBorder(
                                            borderSide: BorderSide(color: kBlackColor)
                                        ),
                                        labelText: 'Exchange Rate'),
                                  ),
                                ),
                              ),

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
                                    controller: description,
                                    decoration: InputDecoration(
                                        border: OutlineInputBorder(
                                            borderSide: BorderSide(color: kBlackColor)
                                        ),
                                        labelText: 'Description'),
                                  ),
                                ),
                              ),
                            ],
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


                                  for (int i = 0; i < itemDataCost.length; i++) {
                                    if(i==index){
                                      (itemDataCost[i]['name']='');
                                      (itemDataCost[i]['expense_account']=initialAccount);
                                      (itemDataCost[i]['account_currency']=currency.text);
                                      (itemDataCost[i]['exchange_rate']=exchangeRate.text);
                                      (itemDataCost[i]['description']=description.text);
                                      (itemDataCost[i]['amount']=amount.text);
                                      (itemDataCost[i]['base_amount']='');
                                      (itemDataCost[i]['docstatus']=0);
                                      (itemDataCost[i]['doctype']='');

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
