import 'package:dio/dio.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:erp_next_app/screens/Transactions/Model/FiscalYearDropdownModel.dart';
import 'package:erp_next_app/screens/Transactions/Model/MonthlyDistributionModel.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Helpers/constant.dart';
import '../../helpers/APIService.dart';
import '../../services/BaseURL.dart';

class AddMonthlyDistPercent extends StatefulWidget {
  List<Map<String, dynamic>> MonthDistData = [];
  final int? index;
  AddMonthlyDistPercent({super.key,required this.MonthDistData,@required this.index});

  @override
  State<AddMonthlyDistPercent> createState() => _AddMonthlyDistPercentState(this.MonthDistData,this.index);
}

class _AddMonthlyDistPercentState extends State<AddMonthlyDistPercent> {
  List<Map<String, dynamic>> MonthDistData = [];
  int? index;

  _AddMonthlyDistPercentState(this.MonthDistData,this.index);

  late var PA =TextEditingController();
  late var Month =TextEditingController();

  String strToken = '';
  String strCompany = '';
  String strUserID = '';
  bool strEditStatus = false;
  bool strCreateStatus = false;
  var itemNumber;
  bool strEditAddOn = false;
  bool strCreateAddOn = false;

  bool _isLoading = true;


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
      Month.text=MonthDistData[itemNumber]['month'];
      PA.text=MonthDistData[itemNumber]['percentage_allocation'].toString();
      // initialUnit = ClosedDocData[itemNumber]['document_type'];
      // checkClosed = ClosedDocData[itemNumber]['closed'] ;


    }
print(MonthDistData);
    //getLinkName(initialListDocumentType);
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
          title: Text('Monthly Distribution Percentage',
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

                        Container(
                          height: 50,
                          child: TextField(
                            controller: Month,
                            readOnly: true,
                            decoration: InputDecoration(
                                border: OutlineInputBorder(
                                    borderSide:
                                    BorderSide(color: kBlackColor)),
                                labelText: 'Month'),
                          ),
                        ),
                        const SizedBox(height: 20.0),
                        Container(
                          height: 50,
                          child: TextField(
                            controller: PA,
                            decoration: InputDecoration(
                                border: OutlineInputBorder(
                                    borderSide:
                                    BorderSide(color: kBlackColor)),
                                labelText: 'Percentage Allocation'),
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
                                for (int i = 0; i < MonthDistData.length; i++) {
                                  if (i == index) {
                                    // (ClosedDocData[i]['Company'] =
                                    // 'QSS Mobile App');
                                    (MonthDistData[i]['month'] = Month.text);

                                    (MonthDistData[i]['percentage_allocation'] = PA.text);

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
