import 'dart:convert';

import 'package:date_format/date_format.dart';
import 'package:dio/dio.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:erp_next_app/Helpers/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/APIService.dart';
import '../../services/BaseURL.dart';
import '../Items And Pricing/models/CountryModel.dart';
import 'Model/PaymentTermModel.dart';


class CreatePaymentTerm extends StatefulWidget {
  final PaymentTermModel? paymentTermModel;
  final int? index;

  const CreatePaymentTerm({super.key,@required this.paymentTermModel, @required this.index});

  @override
  State<CreatePaymentTerm> createState() => _CreatePaymentTermState( this.paymentTermModel, this.index);
}

class _CreatePaymentTermState extends State<CreatePaymentTerm> {
  PaymentTermModel? paymentTermModel;
  int? index;

  _CreatePaymentTermState(this.paymentTermModel, this.index);

  late var PTName = TextEditingController();
  late var InvoicePort = TextEditingController();
  late var Desc = TextEditingController();
  late var CreditDays =TextEditingController();


  String strToken = '';
  String strCompany = '';
  String strUserID = '';
  bool strEditStatus = false;
  bool strCreateStatus = false;
  bool _isLoading=true;


  var DueDateListName = ['Due Date Based On','Day(s) after invoice date','Day(s) after the end of the invoice month','Month(s) after the end of the invoice month'];
  var DueDateListId = [
    '99',
  ];

  String initialDueDate = 'Due Date Based On';
  String DueDateId = '99';



  String initialUnit = 'Mode of Payment';
  String unitId = '99';

  var unitListName = [
    'Mode of Payment',
  ];

  var unitListId = [
    '99',
  ];

  var itemNumber;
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
    strCompany = prefs.getString('company') ?? '';
    strEditStatus = prefs.getBool('editStatus') ?? false;
    strCreateStatus = prefs.getBool('createStatus') ?? false;

    if (strEditStatus == true) {
      itemNumber = index?.toInt() ?? 0;
      PTName.text = paymentTermModel?.data?.response?[itemNumber].paymentTermName ?? "";
      initialDueDate = paymentTermModel?.data?.response?[itemNumber].dueDateBasedOn ?? "";
      initialUnit = paymentTermModel?.data?.response?[itemNumber].modeOfPayment ?? "";
      InvoicePort.text = paymentTermModel?.data?.response?[itemNumber].invoicePortion.toString() ?? "";
      CreditDays.text = paymentTermModel?.data?.response?[itemNumber].creditDays.toString() ?? "";
      Desc.text = paymentTermModel?.data?.response?[itemNumber].description ?? "";
      

    }

    print(strEditStatus);
    print(strCreateStatus);
    print(strToken);
    print(strUserID);
    print(strCompany);

    getModeofPayment();
    setState(() {});
  }


  CountryModel? countryModel;
  Future<void> getModeofPayment() async {
    print(BaseURL.getModeofPayment);
    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.getModeofPayment+'sid='+strToken,
        options: Options(
          followRedirects: false,
          validateStatus: (status) {
            return status! < 500;
          },
        )
    );
    try{
      print(response.data);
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
        "name": paymentTermModel?.data?.response?[itemNumber].name ?? "",
        "doctype": "Payment Term",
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
          msg: 'Payment Term Deleted',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
        Navigator.of(context).pop();
      } else {
        Fluttertoast.showToast(
          msg: "Cannot Delete Payment Term Is Linked",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
      }
    } on DioError catch (e) {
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

    print(BaseURL.updatePaymentTerm);

    var body = {
      "sid": strToken,
      "user_id": strUserID,
      "data": {
        "name": paymentTermModel?.data?.response?[itemNumber].name ?? "",
        //"payment_term_name": PTName.text,
        "invoice_portion":InvoicePort.text,
        "mode_of_payment":initialUnit,
        "due_date_based_on":initialDueDate,
        "credit_days":CreditDays.text,
        "description":Desc.text,
        "company": strCompany,
        // "links":ReferenceData,


      },
    };
    print(body);

    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.updatePaymentTerm,
        data: jsonEncode(body),
        options: Options(
          followRedirects: false,
          validateStatus: (status) {
            return status! < 500;
          },
        )
    );
    try {
      Navigator.pop(context);
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        Fluttertoast.showToast(
          msg: 'Payment Term Updated',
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




  Future<void> createGroup() async {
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

    print(BaseURL.createPaymentTerm);

    var body = {
      "sid": strToken,
      "user_id": strUserID,
      "data": {
        "name": paymentTermModel?.data?.response?[itemNumber].name ?? "",
        "payment_term_name": PTName.text,
        "invoice_portion":InvoicePort.text,
        "mode_of_payment":initialUnit,
        "due_date_based_on":initialDueDate,
        "credit_days":CreditDays.text,
        "description":Desc.text,
        "company": strCompany,
        // "links":ReferenceData,

      },
    };

    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.createPaymentTerm,
        data: jsonEncode(body),
        options: Options(
          followRedirects: false,
          validateStatus: (status) {
            return status! < 500;
          },
        )
    );
    try {
      Navigator.pop(context);
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        Fluttertoast.showToast(
          msg: 'Payment Term Created',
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
              'Create Payment Term',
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
                            top: 20.0, left: 20.0, right: 20.0, bottom: 20.0),
                        child: Column(children: [
                          Container(
                            height: 50,
                            child: TextField(
                              controller: PTName,
                              readOnly: strEditStatus,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide:
                                      BorderSide(color: kBlackColor)),
                                  labelText: 'Payment Term Name'),
                            ),
                          ),


                          const SizedBox(height: 20.0),


                          Container(
                            height: 50,
                            child: TextField(
                              controller: InvoicePort,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide:
                                      BorderSide(color: kBlackColor)),
                                  labelText: 'Invoice Portion (%)'),
                            ),
                          ),

                          const SizedBox(height: 20.0),

                    //Mode of Payment
                          Container(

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
                          value: initialDueDate,
                          icon: Icon(
                            Icons.keyboard_arrow_down,
                            color: Colors.black,
                          ),
                          items: DueDateListName.map((String items) {
                            return DropdownMenuItem(
                                value: items, child: Text(items));
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              initialDueDate = newValue ?? '';

                              for (int i = 0;
                              i < DueDateListName.length;
                              i++) {
                                if (DueDateListName == DueDateListName[i]) {
                                  DueDateId = DueDateListId[i];
                                }
                              }
                              print(initialDueDate);
                              print(DueDateId);
                            });
                          },
                        ),
                      ),
                    ),

                          SizedBox(height: 20,),

                          Container(
                            height: 50,
                            child: TextField(
                              controller: CreditDays,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide:
                                      BorderSide(color: kBlackColor)),
                                  labelText: 'Credit Days'),
                            ),
                          ),


                          const SizedBox(height: 20.0),

                          Container(
                            height: 50,
                            child: TextField(
                              controller: Desc,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide:
                                      BorderSide(color: kBlackColor)),
                                  labelText: 'Description'),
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
                                    'Create Payment Term',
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
                                    createGroup();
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
                                          updateItem();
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
