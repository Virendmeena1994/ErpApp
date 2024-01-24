
import 'package:date_format/date_format.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../helpers/constant.dart';
import '../../services/BaseURL.dart';

class AddDeliveryNoteCharges extends StatefulWidget {

  List<Map<String, dynamic>> itemDataCost = [];
  final int? index;

   AddDeliveryNoteCharges({Key? key,required this.itemDataCost, @required this.index}) : super(key: key);

  @override
  _AddDeliveryNoteCharges createState() => _AddDeliveryNoteCharges(this.itemDataCost, this.index);
}

class _AddDeliveryNoteCharges extends State<AddDeliveryNoteCharges> {
  List<Map<String, dynamic>> itemDataCost = [];
  int? index;
  _AddDeliveryNoteCharges(this.itemDataCost, this.index);

  late var type = TextEditingController();
  late var description = TextEditingController();
  late var accountHead = TextEditingController(text: 'INR');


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

      description.text=itemDataCost[itemNumber]['description'];
      type.text=itemDataCost[itemNumber]['type'];
      accountHead.text=itemDataCost[itemNumber]['account_head'];

    }


    // getItemCode();
    setState(() {});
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
            title:  Text('Taxes and Charges',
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
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,

                            children: [
                              Expanded(
                                child: Container(
                                  height: 50,
                                  child: TextField(
                                    controller: type,
                                    decoration: InputDecoration(
                                        border: OutlineInputBorder(
                                            borderSide: BorderSide(color: kBlackColor)
                                        ),
                                        labelText: 'Type'),
                                  ),
                                ),
                              ),
                              SizedBox(width: 10),
                              Expanded(child:  Container(
                                height: 50,
                                child: TextField(
                                  controller: accountHead,
                                  decoration: InputDecoration(
                                      border: OutlineInputBorder(
                                          borderSide: BorderSide(color: kBlackColor)
                                      ),
                                      labelText: 'Account Head'),
                                ),
                              ))

                            ],
                          ),
                          const SizedBox(height: 20.0),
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

                                  for (int i = 0; i < itemDataCost.length; i++) {
                                    if(i==index){
                                      (itemDataCost[i]['name']='');
                                      (itemDataCost[i]['sales_person']='');
                                      (itemDataCost[i]['account_currency']='INR');
                                      (itemDataCost[i]['type']=type.text);
                                      (itemDataCost[i]['account_head']=accountHead.text);
                                      (itemDataCost[i]['description']=description.text);
                                      (itemDataCost[i]['amount']='0');
                                      (itemDataCost[i]['rate']='0');
                                      (itemDataCost[i]['total']='0');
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
