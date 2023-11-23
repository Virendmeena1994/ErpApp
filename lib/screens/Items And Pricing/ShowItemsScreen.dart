import 'package:date_format/date_format.dart';
import 'package:dio/dio.dart';
import 'package:erp_next_app/Helpers/constant.dart';
import 'package:erp_next_app/screens/Items%20And%20Pricing/CreateItemsScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';


class ShowItemsScreen extends StatefulWidget {
  const ShowItemsScreen({Key? key}) : super(key: key);

  @override
  _ShowItemsScreen createState() =>
      _ShowItemsScreen();
}

class _ShowItemsScreen
    extends State<ShowItemsScreen> {
  String strLoginId = "";
  String strLoginUserType = "";
  bool historyFound = true;
  bool historyshow = false;
  DateTime selectedDate = DateTime.now();
  String fromDate = 'From Date';
  String toDate = 'To Date';
  var depositDate;
  bool _isLoading=false;
 // MyWalletHIstoryModel? approveRejectModel;

  @override
  void initState() {
    super.initState();
    getStringValuesSF();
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
        depositDate = formatDate(selectedDate, [dd, '/', mm, '/', yyyy]);
        print(depositDate.toString());
        if (status == 1) {
          fromDate = depositDate.toString();
        } else {
          toDate = depositDate.toString();
        }
      });
    }
  }

  getStringValuesSF() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    //Return String
    strLoginId = prefs.getString('loginUserId') ?? '';
    strLoginUserType = prefs.getString('loginUserTypeId') ?? '';
    print(strLoginId);
  }


  /*Future<void> getRechargeList() async {
    print(toDate);
    print(fromDate);
    print(strLoginId);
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


    print(BaseURL.getHistoryRecharge);
    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.getHistoryRecharge,
        data: {
          "Platform": "Android",
          "PartyId": strLoginId,
          "Type": "MyWalletRechargeHistory",
          "ToDate": toDate,
          "FromDate": fromDate
        },
        options: Options(headers: {
          'Accept': 'application/json',
          'LoginID': strLoginId
        }));
    try {
      approveRejectModel = MyWalletHIstoryModel.fromJson(response.data);
      Navigator.pop(context);
      setState(() {
        print(approveRejectModel?.walletRechargeLst?.length);
        if(approveRejectModel?.walletRechargeLst?.length!=0&&approveRejectModel?.walletRechargeLst?.length!=null){
          historyFound = true;
        }
        else{
          historyFound = false;
        }

      });

    } on DioError catch (e) {
      print(e.response?.data);
      print(e.response?.headers);
    }
  }*/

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
              'Items',
              style: TextStyle(
                  fontSize: 20,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Roboto'),
            ),
              actions: <Widget>[
             InkWell(
                customBorder: new CircleBorder(),
                onTap: () {
                  Navigator.push(context,MaterialPageRoute(builder: (context) => CreateItemScreen()));
                },
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Icon(Icons.add),
                )
      )
  ]
    ),
          body: Stack(
            children: <Widget>[

              Padding(
                padding: EdgeInsets.only(top: 0),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(top: 0, left: 0, right: 0),
                        child: Container(
                          height: MediaQuery.of(context).size.height,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.only(
                                topRight: Radius.circular(0.0),
                                topLeft: Radius.circular(0.0),
                                bottomRight: Radius.circular(0.0),
                                bottomLeft: Radius.circular(0.0)),
                          ),
                          child: Padding(
                            padding: EdgeInsets.only(
                                top: 20.0,
                                left: 20.0,
                                right: 20.0,
                                bottom: 20.0),
                            child: Column(children: [
                              SizedBox(height: 10.0),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: <Widget>[
                                  GestureDetector(
                                    onTap: () {
                                      _selectDate(context, 1);
                                    },
                                    child: Padding(
                                        padding: EdgeInsets.only(right: 10),
                                        child: Container(
                                          height: 50,
                                          width: 160,
                                          child:  TextField(
                                            enabled: false,
                                            style: TextStyle(
                                              fontSize: 14,
                                              color: Colors.black,
                                              fontFamily: 'OpenSans',
                                              fontWeight: FontWeight.w700,
                                            ),
                                            decoration: InputDecoration(
                                                prefixIcon: Icon(
                                                    Icons.date_range,
                                                    color: appColor),
                                                border: OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                        color: appColor)),
                                                labelText: fromDate),
                                          ),
                                        )),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      _selectDate(context, 2);
                                    },
                                    child: Padding(
                                        padding: EdgeInsets.only(right: 10),
                                        child: Container(
                                          height: 50,
                                          width: 160,
                                          child:  TextField(
                                            enabled: false,
                                            style: TextStyle(
                                              fontSize: 14,
                                              color: Colors.black,
                                              fontFamily: 'OpenSans',
                                              fontWeight: FontWeight.w700,
                                            ),
                                            decoration: InputDecoration(
                                                prefixIcon: Icon(
                                                    Icons.date_range,
                                                    color: appColor),
                                                border: OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                        color: appColor)),
                                                labelText: toDate),
                                          ),
                                        )),
                                  ),
                                ],
                              ),
                              SizedBox(height: 10.0),
                              Padding(
                                padding: const EdgeInsets.only(
                                    top: 30, left: 20, right: 20),
                                child: Container(
                                  // Your Button
                                  width: double.infinity,
                                  height: 45,
                                  child: ElevatedButton(
                                    child: const Text(
                                      'Search',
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
                                     // getRechargeList();
                                    },
                                  ),
                                ),
                              ),
                              SizedBox(height: 30.0),
                              historyFound == true
                                  ? Visibility(
                                visible: true,
                                child: Expanded(
                                    child: ListView.builder(
                                      scrollDirection: Axis.vertical,
                                      shrinkWrap: true,
                                      itemCount: 5,
                                      itemBuilder: (context, index) {
                                        return Container(
                                          child: Card(
                                            child: Padding(
                                              padding:
                                              const EdgeInsets.only(top: 10.0,bottom: 10,left: 10,right: 10),
                                              child: Column(
                                                crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                                mainAxisAlignment:
                                                MainAxisAlignment.center,
                                                children: <Widget>[
                                                  Row(
                                                    children: [
                                                      Center(
                                                        child: Container(
                                                          width: 90.0,
                                                          height: 30.0,
                                                          child: Padding(
                                                            padding: EdgeInsets
                                                                .only(
                                                                right:
                                                                10),
                                                            child: Text(
                                                              'Item Name :',
                                                              style:
                                                              TextStyle(
                                                                fontSize: 14,
                                                                color: Colors
                                                                    .grey,
                                                                fontFamily:
                                                                'OpenSans',
                                                                fontWeight:
                                                                FontWeight
                                                                    .w500,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      Center(
                                                        child: Container(

                                                          height: 30.0,
                                                          child: Padding(
                                                            padding: EdgeInsets
                                                                .only(
                                                                right:
                                                                20),
                                                            child: Text(
                                                             'Items Name',
                                                              style:
                                                              TextStyle(
                                                                fontSize: 14,
                                                                color: Colors
                                                                    .black,
                                                                fontFamily:
                                                                'OpenSans',
                                                                fontWeight:
                                                                FontWeight
                                                                    .w500,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),

                                                  Row(
                                                    children: [
                                                      Center(
                                                        child: Container(
                                                          width: 90.0,
                                                          height: 30.0,
                                                          child: Padding(
                                                            padding: EdgeInsets
                                                                .only(
                                                                right:
                                                                10),
                                                            child: Text(
                                                              'Item Group :',
                                                              style:
                                                              TextStyle(
                                                                fontSize: 14,
                                                                color: Colors
                                                                    .grey,
                                                                fontFamily:
                                                                'OpenSans',
                                                                fontWeight:
                                                                FontWeight
                                                                    .w500,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      Center(
                                                        child: Container(
                                                          height: 30.0,
                                                          child: Padding(
                                                            padding: EdgeInsets
                                                                .only(
                                                                right:
                                                                20),
                                                            child: Text(
                                                              'Item 3',
                                                              style:
                                                              TextStyle(
                                                                fontSize: 14,
                                                                color: Colors
                                                                    .black,
                                                                fontFamily:
                                                                'OpenSans',
                                                                fontWeight:
                                                                FontWeight
                                                                    .w500,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  Row(
                                                    children: [
                                                      Center(
                                                        child: Container(
                                                          width: 90.0,
                                                          height: 30.0,
                                                          child: Padding(
                                                            padding: EdgeInsets
                                                                .only(
                                                                right:
                                                                10),
                                                            child: Text(
                                                              'Item Unit :',
                                                              style:
                                                              TextStyle(
                                                                fontSize: 14,
                                                                color: Colors
                                                                    .grey,
                                                                fontFamily:
                                                                'OpenSans',
                                                                fontWeight:
                                                                FontWeight
                                                                    .w500,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      Center(
                                                        child: Container(

                                                          height: 30.0,
                                                          child: Padding(
                                                            padding: EdgeInsets
                                                                .only(
                                                                right:
                                                                20),
                                                            child: Text(
                                                              'Item 4',
                                                              style:
                                                              TextStyle(
                                                                fontSize: 14,
                                                                color: Colors
                                                                    .black,
                                                                fontFamily:
                                                                'OpenSans',
                                                                fontWeight:
                                                                FontWeight
                                                                    .w500,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  Row(
                                                    children: [
                                                      Center(
                                                        child: Container(
                                                          width: 90.0,
                                                          height: 30.0,
                                                          child: Padding(
                                                            padding: EdgeInsets
                                                                .only(
                                                                right:
                                                                10),
                                                            child: Text(
                                                              'Date :',
                                                              style:
                                                              TextStyle(
                                                                fontSize: 14,
                                                                color: Colors
                                                                    .grey,
                                                                fontFamily:
                                                                'OpenSans',
                                                                fontWeight:
                                                                FontWeight
                                                                    .w500,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      Center(
                                                        child: Container(
                                                          height: 30.0,
                                                          child: Padding(
                                                            padding: EdgeInsets
                                                                .only(
                                                                right:
                                                                20),
                                                            child: Text(
                                                              'Item 5',
                                                              style:
                                                              TextStyle(
                                                                fontSize: 14,
                                                                color: Colors
                                                                    .black,
                                                                fontFamily:
                                                                'OpenSans',
                                                                fontWeight:
                                                                FontWeight
                                                                    .w500,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  Row(
                                                    children: [
                                                      Center(
                                                        child: Container(
                                                          width: 90.0,
                                                          height: 30.0,
                                                          child: Padding(
                                                            padding: EdgeInsets
                                                                .only(
                                                                right:
                                                                10),
                                                            child: Text(
                                                              'Amount :',
                                                              style:
                                                              TextStyle(
                                                                fontSize: 14,
                                                                color: Colors
                                                                    .grey,
                                                                fontFamily:
                                                                'OpenSans',
                                                                fontWeight:
                                                                FontWeight
                                                                    .w500,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      Center(
                                                        child: Container(
                                                          height: 30.0,
                                                          child: Padding(
                                                            padding: EdgeInsets
                                                                .only(
                                                                right:
                                                                20),
                                                            child: Text(
                                                             'Amount',
                                                              style:
                                                              TextStyle(
                                                                fontSize: 14,
                                                                color: Colors
                                                                    .black,
                                                                fontFamily:
                                                                'OpenSans',
                                                                fontWeight:
                                                                FontWeight
                                                                    .w500,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  Row(
                                                    children: [
                                                      Center(
                                                        child: Container(
                                                          width: 90.0,
                                                          height: 30.0,
                                                          child: Padding(
                                                            padding: EdgeInsets
                                                                .only(
                                                                right:
                                                                10),
                                                            child: Text(
                                                              'Status :',
                                                              style:
                                                              TextStyle(
                                                                fontSize: 14,
                                                                color: Colors
                                                                    .grey,
                                                                fontFamily:
                                                                'OpenSans',
                                                                fontWeight:
                                                                FontWeight
                                                                    .w500,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      Center(
                                                        child: Container(
                                                          height: 30.0,
                                                          child: Padding(
                                                            padding: EdgeInsets
                                                                .only(
                                                                right:
                                                                20),
                                                            child: Text(
                                                              'Status',
                                                              style:
                                                              TextStyle(
                                                                fontSize: 14,
                                                                color: Colors
                                                                    .black,
                                                                fontFamily:
                                                                'OpenSans',
                                                                fontWeight:
                                                                FontWeight
                                                                    .w500,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  Row(
                                                    children: [

                                                      Center(
                                                        child: Container(
                                                          width: 180.0,
                                                          height: 30.0,
                                                          child: Padding(
                                                            padding: EdgeInsets.only(right: 20),
                                                            child: TextField(
                                                              enabled: false,
                                                              style: TextStyle(
                                                                fontSize: 14,
                                                                color: Colors.black,
                                                                fontFamily: 'OpenSans',
                                                                fontWeight: FontWeight.w500,
                                                              ),
                                                              decoration: InputDecoration(
                                                                  prefixIcon: Icon(Icons.edit_note_sharp,
                                                                      color: Colors.green),
                                                                  border: OutlineInputBorder(
                                                                      borderSide: BorderSide(color: Colors.green)),
                                                                  labelText: 'Action'),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),


                                                  /* Center(
                                                child: Container(
                                                  width: 90.0,
                                                  height: 30.0,
                                                  child: Padding(
                                                    padding:
                                                    EdgeInsets.only(right: 10),
                                                    child: Text(
                                                      'Proceed',
                                                      style: TextStyle(
                                                        fontSize: 16,
                                                        color: Colors.black,
                                                        fontFamily: 'OpenSans',
                                                        fontWeight: FontWeight.w500,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),*/
                                                ],
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                    )),
                              )
                                  : Center(
                                child: Padding(
                                    padding: EdgeInsets.only(
                                        left: 20,
                                        right: 20,
                                        top: 40,
                                        bottom: 40),
                                    child: Text(
                                      'Client Details not found',
                                      style: TextStyle(
                                          fontSize: 18,
                                          color: Colors.black,
                                          fontWeight: FontWeight.bold,
                                          fontFamily: 'Poppins-Semibold'),
                                    )),
                              ),
                            ]),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            ],
          )),
    );
  }
}
