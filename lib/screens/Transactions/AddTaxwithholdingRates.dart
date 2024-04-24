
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
import '../Items And Pricing/models/ItemGroupModel.dart';
import '../Items And Pricing/models/ItemUnit.dart';

class AddTaxwithholdingRates extends StatefulWidget {
  List<Map<String, dynamic>> itemData = [];
  final int? index;

  AddTaxwithholdingRates({Key? key,required this.itemData, @required this.index}) : super(key: key);

  @override
  _AddTaxwithholdingRates createState() => _AddTaxwithholdingRates(this.itemData, this.index);
}

class _AddTaxwithholdingRates extends State<AddTaxwithholdingRates> {


  List<Map<String, dynamic>> itemData = [];
  int? index;

  _AddTaxwithholdingRates(this.itemData, this.index);
  DateTime selectedDate = DateTime.now();
  var transactionDate;
  String fromDate = 'From Date';
  String toDate = 'To Date';



  late var quantityController = TextEditingController();
  late var uomController = TextEditingController(text: "Nos");
  late var stockUom = TextEditingController(text: "Nos");
  late var conversionFactor = TextEditingController();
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
    strToken = prefs.getString('userToken') ?? '';
    strUserID = prefs.getString('strUserID') ?? '';
    strEditAddOn = prefs.getBool('editAddOn')??false;
    strCreateAddOn = prefs.getBool('createAddOn') ?? false;
    itemNumber = index?.toInt() ?? 0;

    /* if(strEditAddOn==true){
      initialValue=itemData[itemNumber]['t_warehouse'];
      initialUnit=itemData[itemNumber]['s_warehouse'];
      itemId=itemData[itemNumber]['item_code'];
      itemName.text=itemData[itemNumber]['item_name'];
      quantityController.text=itemData[itemNumber]['qty'].toString();
      initialUom=itemData[itemNumber]['uom'];
      stockUom.text=itemData[itemNumber]['stock_uom'];
      conversionFactor.text=itemData[itemNumber]['conversion_factor'].toString();
      strIsFinished=itemData[itemNumber]['is_finished_item'].toString();
      strIsScrap=itemData[itemNumber]['is_scrap_item'].toString();
      strIsProcess=itemData[itemNumber]['is_process_loss'].toString();

      if(strIsProcess=="1"){
       accountRadio="Is Process";
      }
      else if(strIsScrap=="1"){
        accountRadio="Is Scrap";
      }
      else if(strIsFinished=="1"){
        accountRadio="Is Finished";
      }
      else{
        accountRadio="Is Finished";
      }
    }

    getWarehouse();
    getItemCode();
    getUnits();*/
    setState(() {});
  }

  Future<void> _selectDate(BuildContext context, int status) async {
    final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: selectedDate,
        firstDate: DateTime(2015, 8),
        lastDate: DateTime(2101));
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
        transactionDate = formatDate(selectedDate, [yyyy, '-', mm, '-', dd]);
        print(transactionDate.toString());
        fromDate = transactionDate.toString();
        if (status == 1) {
          fromDate = transactionDate.toString();
        } else {
          toDate = transactionDate.toString();
        }
      });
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
            title:  Text('Taxwithholding Rates',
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
                          GestureDetector(
                            onTap: () {
                              _selectDate(context, 1);
                            },
                            child: Padding(
                              padding: EdgeInsets.only(right: 0),
                              child: Container(
                                height: 50,
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    border: Border.all(color: Colors.black38),
                                    borderRadius:
                                    BorderRadius.all(Radius.circular(3))),
                                margin: EdgeInsets.symmetric(horizontal: 0),
                                child: TextField(
                                  enabled: false,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.black,
                                    fontFamily: 'OpenSans',
                                    fontWeight: FontWeight.w700,
                                  ),
                                  decoration: InputDecoration(
                                      prefixIcon: Icon(Icons.date_range,
                                          color: kBlackColor),
                                      border: OutlineInputBorder(
                                          borderSide:
                                          BorderSide(color: appColor)),
                                      labelText: fromDate),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20.0),

                          GestureDetector(
                            onTap: () {
                              _selectDate(context, 2);
                            },
                            child: Padding(
                              padding: EdgeInsets.only(right: 0),
                              child: Container(
                                height: 50,
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    border: Border.all(color: Colors.black38),
                                    borderRadius:
                                    BorderRadius.all(Radius.circular(3))),
                                margin: EdgeInsets.symmetric(horizontal: 0),
                                child: TextField(
                                  enabled: false,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.black,
                                    fontFamily: 'OpenSans',
                                    fontWeight: FontWeight.w700,
                                  ),
                                  decoration: InputDecoration(
                                      prefixIcon: Icon(Icons.date_range,
                                          color: kBlackColor),
                                      border: OutlineInputBorder(
                                          borderSide:
                                          BorderSide(color: appColor)),
                                      labelText: toDate),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20.0),
                          Container(
                            height: 50,
                            child: TextField(
                              // controller: quantityController,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide(color: kBlackColor)
                                  ),
                                  labelText: 'Tax Withholding Rate'),
                            ),
                          ),

                          const SizedBox(height: 20.0),
                          Container(
                            height: 50,
                            child: TextField(
                              // controller: quantityController,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide(color: kBlackColor)
                                  ),
                                  labelText: 'Single Transaction Threshold'),
                            ),
                          ),

                          const SizedBox(height: 20.0),
                          Container(
                            height: 50,
                            child: TextField(
                              // controller: quantityController,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide(color: kBlackColor)
                                  ),
                                  labelText: 'Cumulative Transaction Threshold'),
                            ),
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

                                  for (int i = 0; i < itemData.length; i++) {
                                    if(i==index){
                                      (itemData[i]['from_date']='');
                                      (itemData[i]['to_date']='');
                                      (itemData[i]['rate']='0');
                                      (itemData[i]['single']="initialUom");
                                      (itemData[i]['cumulative']='Nos');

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
