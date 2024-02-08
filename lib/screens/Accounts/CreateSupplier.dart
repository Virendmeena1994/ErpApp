import 'package:date_format/date_format.dart';
import 'package:dio/dio.dart';
import 'package:erp_next_app/screens/Accounts/SupplierList.dart';
import 'package:erp_next_app/screens/Accounts/models/SupplierListModel.dart';
import 'package:erp_next_app/screens/Stock%20Request/AddItemMaterial.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:group_radio_button/group_radio_button.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../helpers/constant.dart';
import '../../services/BaseURL.dart';

class CreateSupplier extends StatefulWidget {
  final SupplierListModel? supplierList;
  final int? index;

  const CreateSupplier(
      {Key? key, @required this.supplierList, @required this.index})
      : super(key: key);

  @override
  _CreateSupplier createState() =>
      _CreateSupplier(this.supplierList, this.index);
 
}

class _CreateSupplier extends State<CreateSupplier> {
  SupplierListModel? supplierList;
  int? index;

  _CreateSupplier(this.supplierList, this.index);

  
  String initialValue = 'Select Series';
  String userTypeId = '99';

  String initialUnit = 'Supplier Group';
  String unitId = '99';

  String initialComp = 'Select Company';
  String compId = '99';

  bool checkTerms = false;
  bool _isLoading = true;

  String strLoginId = "";
  String strLoginUserType = "";

  var compListName = [
    'Select Company',
  ];

  var compListId = [
    '99',
  ];

  var itemListName = [
    'Select Series',
  ];

  var itemListId = [
    '99',
  ];

  var unitListName = [
    'Supplier Group',
  ];

  var unitListId = [
    '99',
  ];
  String accountRadio = "Company";

  final account_tatus = ["Company", "Individual"];



  @override
  void initState() {
    super.initState();
    //  getStringValuesSF();
  }

  /*getStringValuesSF() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    //Return String
    strLoginId= prefs.getString('loginUserId')??'';
    strLoginUserType= prefs.getString('loginUserTypeId')??'';
    print(strLoginId);
    getRoles();
    setState(() {

      departmentController = TextEditingController(text: "User");

    });
  }*/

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
              'Supplier',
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
                padding: EdgeInsets.only(top: 0),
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
                                value: initialValue,
                                icon: Icon(
                                  Icons.keyboard_arrow_down,
                                  color: Colors.black,
                                ),
                                items: itemListName.map((String items) {
                                  return DropdownMenuItem(
                                      value: items, child: Text(items));
                                }).toList(),
                                onChanged: (String? newValue) {
                                  setState(() {
                                    initialValue = newValue ?? '';

                                    for (int i = 0;
                                        i < itemListName.length;
                                        i++) {
                                      if (initialValue == itemListName[i]) {
                                        userTypeId = itemListId[i];
                                      }
                                    }
                                    print(initialValue);
                                    print(userTypeId);
                                  });
                                },
                              ),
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
                                  labelText: 'Supplier Name'),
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
                                value: initialComp,
                                icon: Icon(
                                  Icons.keyboard_arrow_down,
                                  color: Colors.black,
                                ),
                                items: compListName.map((String items) {
                                  return DropdownMenuItem(
                                      value: items, child: Text(items));
                                }).toList(),
                                onChanged: (String? newValue) {
                                  setState(() {
                                    initialComp = newValue ?? '';

                                    for (int i = 0;
                                        i < compListName.length;
                                        i++) {
                                      if (initialComp == compListName[i]) {
                                        compId = compListId[i];
                                      }
                                    }
                                    print(initialComp);
                                    print(compId);
                                  });
                                },
                              ),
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
                                value: initialUnit,
                                icon: Icon(
                                  Icons.keyboard_arrow_down,
                                  color: Colors.black,
                                ),
                                items: unitListName.map((String items) {
                                  return DropdownMenuItem(
                                      value: items, child: Text(items));
                                }).toList(),
                                onChanged: (String? newValue) {
                                  setState(() {
                                    initialUnit = newValue ?? '';

                                    for (int i = 0;
                                    i < unitListName.length;
                                    i++) {
                                      if (initialUnit == unitListName[i]) {
                                        unitId = unitListId[i];
                                      }
                                    }
                                    print(initialUnit);
                                    print(unitId);
                                  });
                                },
                              ),
                            ),
                          ),
                          const SizedBox(height: 20.0),



                          RadioGroup<String>.builder(
                            direction: Axis.vertical,
                            groupValue: accountRadio,
                            activeColor: Colors.black,
                            horizontalAlignment: MainAxisAlignment.spaceBetween,
                            onChanged: (value) => setState(() {
                              accountRadio = value ?? '';
                            }),
                            items: account_tatus,
                            textStyle: const TextStyle(
                              fontSize: 15,
                              color: Colors.black,
                            ),
                            itemBuilder: (item) => RadioButtonBuilder(
                              item,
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
                                  'Create Supplier',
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
                                onPressed: () {},
                              ),
                            ),
                          ),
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
