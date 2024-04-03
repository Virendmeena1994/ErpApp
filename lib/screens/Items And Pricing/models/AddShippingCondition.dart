
import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:erp_next_app/screens/Items%20And%20Pricing/models/ItemDetailGroupModel.dart';
import 'package:erp_next_app/screens/Items%20And%20Pricing/models/ItemGroupModel.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

import '../../../Helpers/constant.dart';


class AddShippingCondition extends StatefulWidget {
  List<Map<String, dynamic>> itemData = [];
  final int? index;
   AddShippingCondition({Key? key,required this.itemData,@required this.index}) : super(key: key);

  @override
  _AddShippingCondition createState() => _AddShippingCondition(this.itemData,this.index);
}

class _AddShippingCondition extends State<AddShippingCondition> {

  List<Map<String, dynamic>> itemData = [];
  int? index;
  _AddShippingCondition(this.itemData,this.index);

  late var fromVal = TextEditingController();
  late var toVal = TextEditingController();
  late var shipAmount = TextEditingController();

  String strToken='';
  String strUserID='';
  var itemNumber;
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
    strToken= prefs.getString('userToken')??'';
    strUserID= prefs.getString('strUserID')??'';
    strEditAddOn = prefs.getBool('editAddOn') ?? false;
    strCreateAddOn = prefs.getBool('createAddOn') ?? false;
    print(strToken);
    print(strUserID);
    itemNumber = index?.toInt() ?? 0;

    if (strEditAddOn == true) {

      fromVal.text = itemData[itemNumber]['from_value'];
      toVal.text = itemData[itemNumber]['to_value'];
      shipAmount.text = itemData[itemNumber]['shipping_amount'];

    }


    setState(() {

    });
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
            title:  Text('Shipping Condition',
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
                            height: 50,
                            child: TextField(
                              controller: fromVal,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide(color: kBlackColor)
                                  ),
                                  labelText: 'From Value'),
                            ),
                          ),

                          const SizedBox(height: 20.0),
                          Container(
                            height: 50,
                            child: TextField(
                              controller: toVal,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide(color: kBlackColor)
                                  ),
                                  labelText: 'To Value'),
                            ),
                          ),


                          const SizedBox(height: 20.0),
                          Container(
                            height: 100,
                            child: TextField(
                              controller: shipAmount,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide(color: kBlackColor)
                                  ),
                                  labelText: 'Shipping Amount'),
                            ),
                          ),
                          const SizedBox(height: 20.0),

                          Visibility(
                            child: Padding(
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
                                      if(i==index){
                                        (itemData[i]['from_value']=fromVal.text);
                                        (itemData[i]['to_value']=toVal.text);
                                        (itemData[i]['shipping_amount']=shipAmount.text);
                                      }
                                    }

                                    Navigator.pop(context);

                                  },
                                ),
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
