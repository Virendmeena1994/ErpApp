import 'package:dio/dio.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:erp_next_app/screens/Transactions/Model/ItemTaxTemplateModel.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Helpers/constant.dart';
import '../../helpers/APIService.dart';
import '../../services/BaseURL.dart';
import '../Accounts/models/ParentAccountListModel.dart';

class AddTaxRates extends StatefulWidget {
  List<Map<String, dynamic>> itemDataTaxRates = [];
  final int? index;
  AddTaxRates({super.key,required this.itemDataTaxRates,@required this.index});

  @override
  State<AddTaxRates> createState() => _AddTaxRatesState(this.itemDataTaxRates,this.index);
}

class _AddTaxRatesState extends State<AddTaxRates> {

  List<Map<String, dynamic>> itemDataTaxRates = [];
  int? index;
  _AddTaxRatesState(this.itemDataTaxRates,this.index);

  late var TaxRate =TextEditingController();

  String strToken = '';
  String strCompany = '';
  String strUserID = '';
  bool strEditStatus = false;
  bool strCreateStatus = false;
  var itemNumber;
  bool strEditAddOn = false;
  bool strCreateAddOn = false;
  bool _isLoading = false;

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
    strEditAddOn = prefs.getBool('editAddOn') ?? false;
    strCreateAddOn = prefs.getBool('createAddOn') ?? false;


    if (strEditAddOn == true) {
      itemNumber = index?.toInt() ?? 0;
      initialUnit = itemDataTaxRates[itemNumber]['tax_type'];
      TaxRate.text = itemDataTaxRates[itemNumber]['tax_rate'].toString() ;


    }
    getAccount();
    //getLinkName(initialListDocumentType);
    setState(() {});
  }
  String initialUnit = 'Tax';
  String unitId = '99';

  var unitListName = [
    'Tax',
  ];

  var unitListId = [
    '99',
  ];

  ParentAccountListModel? shippingAccountModel;
  Future<void> getAccount() async {
    print(BaseURL.getShippingAccount);
    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.getShippingAccount+'sid='+strToken+'&filters={"is_group":0,"account_type":["in",["Tax","Chargeable","Income Account","Expense Account","Expenses included In Valuation"]],"company":"QSS Mobile App"}',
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
            unitListName.add(shippingAccountModel?.data?.response?[i].label??'');
            unitListId.add(shippingAccountModel?.data?.response?[i].value??'');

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
          title: Text('Tax Rates',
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
                      padding: EdgeInsets.only(
                          top: 20.0, left: 20.0, right: 20.0, bottom: 20.0),
                      child: Column(children: [
                        //DocumentType
                        Container(

                          decoration: BoxDecoration(
                              color: Colors.white,

                              borderRadius: BorderRadius.all(Radius.circular(3))
                          ),
                          margin: EdgeInsets.symmetric(horizontal: 0),
                          child:
                          DropdownSearch<String>(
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
                        ),
                        const SizedBox(height: 20.0),

                        Container(
                          height: 50,
                          child: TextField(
                            controller: TaxRate,
                            keyboardType: TextInputType.numberWithOptions(),
                            decoration: InputDecoration(
                                border: OutlineInputBorder(
                                    borderSide: BorderSide(color: kBlackColor)
                                ),
                                labelText: 'Tax Rate'),
                          ),
                        ),

                        SizedBox(height: 20,),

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
                                for (int i = 0; i < itemDataTaxRates.length; i++) {
                                  if (i == index) {
                                    // (itemDataTaxRates[i]['Company'] =
                                    // 'QSS Mobile App');
                                    (itemDataTaxRates[i]['tax_type'] = initialUnit);
                                    // (itemDataTaxRates[i]['link_doctype']=LinkDocumentType.text);
                                    // (itemDataTaxRates[i]['link_name'] = LinkName.text);
                                    (itemDataTaxRates[i]['tax_rate'] = TaxRate.text);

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
        ),
      ),
    );
  }

}