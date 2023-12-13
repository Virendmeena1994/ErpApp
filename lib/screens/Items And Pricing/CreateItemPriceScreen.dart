
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../helpers/constant.dart';
import '../../services/BaseURL.dart';

class CreateItemPriceScreen extends StatefulWidget {
  const CreateItemPriceScreen({Key? key}) : super(key: key);

  @override
  _CreateItemPriceScreen createState() => _CreateItemPriceScreen();
}

class _CreateItemPriceScreen extends State<CreateItemPriceScreen> {


  late var itemCode = TextEditingController();
  late var priceList = TextEditingController();
  late var rate = TextEditingController();

  String strToken='';
  String strUserID='';




  @override
  void initState() {
    super.initState();
    getStringValuesSF();

  }

  Future<void> createList() async {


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

    print(BaseURL.createItemPrice);

    var body =  {
      "sid": strToken,
      "user_id": strUserID,
      "data":
      {
        "item_code": itemCode.text,
        "price_list": "Standard Selling",
        "price_list_rate": 1500.0,
        "company": "QSS Mobile App"
      },

    };

    print(body);

    Dio dio = Dio();
    Response response = await dio.post(
      BaseURL.createItemPrice,
      data:jsonEncode(body),
    );
    try{

      Navigator.pop(context);
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        Fluttertoast.showToast(
          msg: 'Price List Created',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
        itemCode.text = "";
        priceList.text = "";
        rate.text = "";
      } else {

      }
    }
    on DioError catch (e) {
      print(e.response?.data);
      print(e.response?.headers);
    }

  }


  getStringValuesSF() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    //Return String
    strToken= prefs.getString('userToken')??'';
    strUserID= prefs.getString('strUserID')??'';
    print(strToken);
    print(strUserID);
  }




  /*Future<void> AddSystemUser() async {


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

    print(BaseURL.addSystemUser);
    Dio dio = Dio();
    Response response = await dio.post(
      BaseURL.addSystemUser,
      data: {

        "firstName": firstNameController.text,
        "mobileNumber": mobileController.text,
        "emailId": emailController.text,
        "department": departmentController.text,
        "roleId": userTypeId,
        "type":"3",
        "parentId": strLoginId,
        "password": passwordController.text
      },
    );
    try{

      Navigator.pop(context);
      var strStatus = response.data['message'];
      print(response.data['message']);
      if (strStatus == 'Insert Successfully!') {
        Fluttertoast.showToast(
          msg: "System User Added Successfully",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.CENTER,
        );

      } else {
        Fluttertoast.showToast(
          msg: "Something Went Wrong",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.CENTER,
        );
      }
    }
    on DioError catch (e) {
      print(e.response?.data);
      print(e.response?.headers);
    }

  }*/
 /* Future<void> getRoles() async {
    print(BaseURL.getRoleseGroup);
    Dio dio = Dio();
    Response response = await dio.get(
      BaseURL.getRoleseGroup+'Type=Role&PartyId='+strLoginId,
    );
    try{
      var strStatus = response.data['responseCode'];
      print(response.data['responseCode']);
      if (strStatus == '000') {
        userTypeModel = UserTypeModel.fromJson(response.data);
        setState(() {
          for(var i=0;i<userTypeModel!.data!.length;i++){
            if(userTypeModel?.data?[i].id!=0&&userTypeModel?.data?[i].id!=5){
              itemListName.add(userTypeModel?.data?[i].text??'');
              itemListId.add(userTypeModel?.data?[i].id??'');
            }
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
            title:  Text('Create Item Price',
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
                              controller: itemCode,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide(color: kBlackColor)
                                  ),
                                  labelText: 'Item Code'),
                            ),
                          ),
                          const SizedBox(height: 20.0),
                          Container(
                            height: 50,
                            child: TextField(
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide(color: kBlackColor)
                                  ),
                                  labelText: 'Price List'),
                            ),
                          ),
                          const SizedBox(height: 20.0),
                          Container(
                            height: 50,
                            child: TextField(
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide(color: kBlackColor)
                                  ),
                                  labelText: 'Rate'),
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
                                  'Create Item Price',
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
                                  createList();                                },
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
