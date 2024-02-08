import 'package:date_format/date_format.dart';
import 'package:dio/dio.dart';
import 'package:erp_next_app/Helpers/constant.dart';
import 'package:erp_next_app/screens/Items%20And%20Pricing/CreateItemsScreen.dart';
import 'package:erp_next_app/screens/Stock%20Request/AddPickListItem.dart';
import 'package:erp_next_app/screens/Stock%20Request/CreateDeliverytrip.dart';
import 'package:erp_next_app/screens/Stock%20Request/CreateMaterialRequest.dart';
import 'package:erp_next_app/screens/Stock%20Request/CreatePickList.dart';
import 'package:erp_next_app/screens/Stock%20Request/CreateStockEntry.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'Models/DeliveryTripListModel.dart';
import 'package:dio/dio.dart' as dio;
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import '../../helpers/APIService.dart';

class DeliveryTripList extends StatefulWidget {
  @override
  _DeliveryTripList createState() => _DeliveryTripList();
}

class _DeliveryTripList extends State<DeliveryTripList> {
  String strLoginId = "";
  String strLoginUserType = "";
  bool historyFound = true;
  bool historyshow = false;
  DateTime selectedDate = DateTime.now();
  String fromDate = 'From Date';
  String toDate = 'To Date';
  var depositDate;
  bool _isLoading = true;
  bool itemNotFound = false;
  DeliveryTripListModel?
      itemListModel; // Update the model class based on your API response
  String strToken = '';
  String strUserID = '';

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
      lastDate: DateTime(2101),
    );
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
    // Return String
    strToken = prefs.getString('userToken') ?? '';
    strUserID = prefs.getString('strUserID') ?? '';
    print(strToken);
    print(strUserID);
    getItemsList();
  }

  Future<void> getItemsList() async {
    APIService service = APIService();
    var params = [
      "name",
      "docstatus",
      "company",
      "naming_series",
      "driver",
      "driver_name",
      "driver_address",
      "vehicle",
      "status",
      "departure_time",
      "total_distance"
    ];
    String forname =
        'Delivery Trip'; // Update the API endpoint for Delivery Trip
    dio.Response response =
        await service.getData(strToken, strUserID, forname, params);

    try {
      itemListModel = DeliveryTripListModel.fromJson(
          response.data); // Update the model class
      // Navigator.pop(context);
      setState(() {
        print(itemListModel?.data?.response?.length);
        if (itemListModel?.data?.response?.length != 0 &&
            itemListModel?.data?.response?.length != null) {
          _isLoading = false;
          itemNotFound = true;
        } else {
          _isLoading = false;
          itemNotFound = false;
        }
      });
    } on dio.DioError catch (e) {
      print(e.response?.data);
      print(e.response?.headers);
    }
  }

// Add the UI build method based on your specific requirements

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
            ),
          ),
          title: Text(
            'Delivery Trip',
            style: TextStyle(
              fontSize: 20,
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontFamily: 'Roboto',
            ),
          ),
          actions: <Widget>[
            InkWell(
              customBorder: new CircleBorder(),
              onTap: () async {
                SharedPreferences prefs = await SharedPreferences.getInstance();
                prefs.setBool('editStatus', false);
                prefs.setBool('createStatus', true);

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CreateDeliverytrip(),
                  ),
                ).then((value) {
                  getItemsList();
                });
              },
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Icon(Icons.add),
              ),
            ),
          ],
        ),
        body: _isLoading
            ? const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Center(
                    child: CircularProgressIndicator(
                      backgroundColor: Colors.grey,
                      valueColor: AlwaysStoppedAnimation(Colors.red),
                      strokeWidth: 3,
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Loading',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Poppins-Semibold',
                    ),
                  ),
                ],
              )
            : itemNotFound == true
                ? AnimationLimiter(
                    child: Padding(
                      padding: EdgeInsets.only(top: 0),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                top: 0,
                                left: 0,
                                right: 0,
                              ),
                              child: Container(
                                height: MediaQuery.of(context).size.height,
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.only(
                                    topRight: Radius.circular(0.0),
                                    topLeft: Radius.circular(0.0),
                                    bottomRight: Radius.circular(0.0),
                                    bottomLeft: Radius.circular(0.0),
                                  ),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.only(
                                    top: 20.0,
                                    left: 20.0,
                                    right: 20.0,
                                    bottom: 20.0,
                                  ),
                                  child: Column(
                                    children: [
                                      SizedBox(height: 10.0),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: <Widget>[
                                          GestureDetector(
                                            onTap: () {
                                              _selectDate(context, 1);
                                            },
                                            child: Padding(
                                              padding:
                                                  EdgeInsets.only(right: 10),
                                              child: Container(
                                                height: 50,
                                                width: 160,
                                                child: TextField(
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
                                                      color: appColor,
                                                    ),
                                                    border: OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color: appColor,
                                                      ),
                                                    ),
                                                    labelText: fromDate,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          GestureDetector(
                                            onTap: () {
                                              _selectDate(context, 2);
                                            },
                                            child: Padding(
                                              padding:
                                                  EdgeInsets.only(right: 10),
                                              child: Container(
                                                height: 50,
                                                width: 160,
                                                child: TextField(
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
                                                      color: appColor,
                                                    ),
                                                    border: OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color: appColor,
                                                      ),
                                                    ),
                                                    labelText: toDate,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 10.0),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          top: 30,
                                          left: 20,
                                          right: 20,
                                        ),
                                        child: Container(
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
                                              primary: kBlackColor,
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(25),
                                              ),
                                            ),
                                            onPressed: () {
                                              // getRechargeList();
                                            },
                                          ),
                                        ),
                                      ),
                                      SizedBox(height: 30.0),
                                      Expanded(
                                        child: ListView.builder(
                                          scrollDirection: Axis.vertical,
                                          shrinkWrap: true,
                                          physics:
                                              const BouncingScrollPhysics(),
                                          itemCount: itemListModel
                                              ?.data?.response?.length,
                                          itemBuilder: (context, index) {
                                            return InkWell(
                                              onTap: () async {
                                                SharedPreferences prefs =
                                                    await SharedPreferences
                                                        .getInstance();
                                                prefs.setBool(
                                                    'editStatus', true);
                                                prefs.setBool(
                                                    'createStatus', false);

                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) =>
                                                        CreateDeliverytrip(
                                                      itemListModel:
                                                          itemListModel,
                                                      index: index,
                                                    ),
                                                  ),
                                                ).then((value) {
                                                  getItemsList();
                                                });
                                              },
                                              child: AnimationConfiguration
                                                  .staggeredList(
                                                position: 4,
                                                duration: const Duration(
                                                  milliseconds: 300,
                                                ),
                                                child: SlideAnimation(
                                                  verticalOffset: 44.0,
                                                  child: FadeInAnimation(
                                                    child: Container(
                                                      child: Card(
                                                        child: Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .only(
                                                            top: 10.0,
                                                            bottom: 10,
                                                            left: 10,
                                                            right: 10,
                                                          ),
                                                          child: Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            children: <Widget>[
                                                              SizedBox(
                                                                width: 270.0,
                                                                child: Text(
                                                                  itemListModel
                                                                          ?.data
                                                                          ?.response?[
                                                                              index]
                                                                          .driverName ??
                                                                      '',
                                                                  maxLines: 1,
                                                                  overflow:
                                                                      TextOverflow
                                                                          .ellipsis,
                                                                  softWrap:
                                                                      false,
                                                                  style:
                                                                      TextStyle(
                                                                    fontSize:
                                                                        18,
                                                                    color: Colors
                                                                        .black,
                                                                    fontFamily:
                                                                        'Roboto',
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                  ),
                                                                ),
                                                              ),
                                                              IconButton(
                                                                icon:
                                                                    const Icon(
                                                                  Icons
                                                                      .arrow_forward_ios,
                                                                  size: 16,
                                                                ),
                                                                onPressed: () {
                                                                  // ...
                                                                },
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                      SizedBox(height: 40.0),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                : Center(
                    child: Padding(
                      padding: EdgeInsets.only(
                        left: 20,
                        right: 20,
                        top: 40,
                        bottom: 40,
                      ),
                      child: Text(
                        'Items not found',
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Poppins-Semibold',
                        ),
                      ),
                    ),
                  ),
      ),
    );
  }
}
