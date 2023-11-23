import 'package:date_format/date_format.dart';
import 'package:dio/dio.dart';
import 'package:erp_next_app/screens/Items%20And%20Pricing/CreateItemAlternate.dart';
import 'package:erp_next_app/screens/Items%20And%20Pricing/CreateItemManufacture.dart';
import 'package:erp_next_app/screens/Items%20And%20Pricing/CreateItemPriceScreen.dart';
import 'package:erp_next_app/screens/Items%20And%20Pricing/CreateItemsScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Helpers/constant.dart';


class ItemManufactureListScreen extends StatefulWidget {
  const ItemManufactureListScreen({Key? key}) : super(key: key);

  @override
  _ItemManufactureListScreen createState() =>
      _ItemManufactureListScreen();
}

class _ItemManufactureListScreen extends State<ItemManufactureListScreen> {


  @override
  void initState() {
    super.initState();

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
                'Item Manufacture',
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
                      Navigator.push(context,MaterialPageRoute(builder: (context) => CreateItemManufacture()));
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


                              Expanded(
                                  child: ListView.builder(
                                    scrollDirection: Axis.vertical,
                                    shrinkWrap: true,
                                    itemCount: 5,
                                    itemBuilder: (context, index) {
                                      return Container(
                                        child: Card(
                                          child: Padding(
                                            padding:
                                            const EdgeInsets.only(top: 10.0,bottom: 5,left: 10,right: 10),
                                            child: Column(

                                              children: <Widget>[
                                                SizedBox(height: 5,),
                                                Row(
                                                  children: [
                                                    Center(
                                                      child: Container(
                                                        width: 100.0,
                                                        height: 30.0,
                                                        child: Padding(
                                                          padding: EdgeInsets.only(right: 10),
                                                          child: Text('Item Code :',
                                                            style: TextStyle(
                                                              fontSize: 14,
                                                              color: Colors.grey,
                                                              fontFamily: 'OpenSans', fontWeight: FontWeight.w500,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    Center(
                                                      child: Container(
                                                        height: 30.0,
                                                        child: Padding(
                                                          padding: EdgeInsets.only(right: 20),
                                                          child: Text(' 001',
                                                            style: TextStyle(fontSize: 14, color: Colors.black, fontFamily:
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
                                                        width: 100.0,
                                                        height: 30.0,
                                                        child: Padding(
                                                          padding: EdgeInsets.only(right: 10),
                                                          child: Text(
                                                            'Manufacturer :',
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
                                                            'Dell',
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
                                                SizedBox(
                                                  width: 10,
                                                ),
                                                Row(
                                                  children: [
                                                    Center(
                                                      child: Container(
                                                        width: 100.0,
                                                        height: 30.0,
                                                        child: Padding(
                                                          padding: EdgeInsets.only(right: 10),
                                                          child: Text(
                                                            'Part NUmber',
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
                                                            'Number',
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
                                                SizedBox(
                                                  width: 10,
                                                ),
                                                Row(
                                                  children: [
                                                    Center(
                                                      child: Container(
                                                        width: 100.0,
                                                        height: 30.0,
                                                        child: Padding(
                                                          padding: EdgeInsets.only(right: 10),
                                                          child: Text(
                                                            'Name',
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
                                                            'Xyz',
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
                                              ],
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  )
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
