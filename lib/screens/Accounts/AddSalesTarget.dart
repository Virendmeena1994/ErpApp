
import 'package:date_format/date_format.dart';
import 'package:dio/dio.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../helpers/constant.dart';
import '../../services/BaseURL.dart';
import '../Items And Pricing/models/ItemGroupModel.dart';

class AddSalesTarget extends StatefulWidget {
  List<Map<String, dynamic>> itemGroup = [];
  final int? index;
  AddSalesTarget({Key? key,required this.itemGroup, @required this.index}) : super(key: key);

  @override
  _AddSalesTarget createState() => _AddSalesTarget(this.itemGroup, this.index);
}

class _AddSalesTarget extends State<AddSalesTarget> {

  List<Map<String, dynamic>> itemGroup = [];
  int? index;
  _AddSalesTarget(this.itemGroup, this.index);


  DateTime selectedDate = DateTime.now();
  var transactionDate;
  String fromDate = 'Date';


  late var targetqty = TextEditingController();
  late var targetamount = TextEditingController();
  //late var targetdist = TextEditingController();


  var itemNumber;
  String strToken = '';
  String strUserID = '';
  bool strEditAddOn=false;
  bool strCreateAddOn=false;
  bool _isLoading = true;
  ItemGroupModel? itemGroupModel;

  String targetdist = 'Target Distribution';
  String targetdistId = '99';
  var targetdistListName = [
    'Target Distribution',
  ];

  var targetdistListId = [
    '99',
  ];



  String fiscalyear = 'Fiscal Year';
  String fiscalId = '99';
  var fiscalyearListName = [
    'Fiscal Year',
  ];

  var fiscalListId = [
    '99',
  ];


  String? initialValue = 'Select Item Group';
  String userTypeId = '99';

  var itemListName = [
    'Select Item Group',
  ];

  var itemListId = [
    '99',
  ];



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

    if(strEditAddOn==true){
      initialValue=itemGroup[itemNumber]['item_group'];
      fiscalyear=itemGroup[itemNumber]['fiscal_year'];
      targetqty.text=itemGroup[itemNumber]['target_qty'].toString();
      targetamount.text=itemGroup[itemNumber]['target_amount'].toString();
      targetdist=itemGroup[itemNumber]['target_distribution'];


      // itemId=itemData[itemNumber]['item_code'];
      // itemName.text=itemData[itemNumber]['item_name'];
      //
      // //fromDate=itemData[itemNumber]['schedule_date'];
      //
      // quantityController.text=itemData[itemNumber]['qty'].toString();
      // uomController.text=itemData[itemNumber]['uom'];
      // stockUom.text=itemData[itemNumber]['stock_uom'];
      // conversionFactor.text=itemData[itemNumber]['conversion_factor'].toString();
      // rate.text=itemData[itemNumber]['rate'].toString();
      // amount.text=itemData[itemNumber]['amount'].toString();
      // description.text=itemData[itemNumber]['description'].toString();

    }


    getItemGroup();
    setState(() {});
  }


  Future<void> getItemGroup() async {
    Dio dio = Dio();
    Response response = await dio.get(
      // BaseURL.getItemGroup+'Type=Role&PartyId='+strLoginId,
      BaseURL.getItemGroup + 'sid=' + strToken,
    );
    try {
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        itemGroupModel = ItemGroupModel.fromJson(response.data);
        setState(() {
          for (var i = 0; i < itemGroupModel!.data!.response!.length; i++) {
            itemListName.add(itemGroupModel?.data?.response?[i].label ?? '');
            itemListId.add(itemGroupModel?.data?.response?[i].value ?? '');
          }
          _isLoading = false;
        });
      } else {
        setState(() {
          _isLoading = false;
        });
      }
    } on DioError catch (e) {
      print(e.response?.data);
      print(e.response?.headers);
    }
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



  Future<void> _selectDate(BuildContext context, int status) async {
    final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: selectedDate,
        firstDate: DateTime(2015, 8),
        lastDate: DateTime(2101));
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
        transactionDate = formatDate(selectedDate, [dd, '/', mm, '/', yyyy]);
        print(transactionDate.toString());
        fromDate = transactionDate.toString();
        /* if (status == 1) {
          fromDate = transactionDate.toString();
        } else {
          toDate = transactionDate.toString();
        }*/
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
            title:  Text('Sales Target',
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
                                child:
                                Container(
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius:
                                      BorderRadius.all(Radius.circular(3))),
                                  margin: EdgeInsets.symmetric(horizontal: 0),
                                  child: DropdownSearch<String>(
                                    items: itemListName,
                                    popupProps: PopupProps.menu(
                                      showSearchBox: true,
                                    ),
                                    dropdownButtonProps: DropdownButtonProps(
                                      color: Colors.black,
                                    ),
                                    dropdownDecoratorProps: DropDownDecoratorProps(
                                      textAlignVertical: TextAlignVertical.center,
                                    ),
                                    onChanged: (value) {
                                      setState(() {
                                        initialValue = value.toString();
                                      });
                                    },
                                    selectedItem: initialValue,
                                  ),
                                ),
                                // Container(
                                //   height: 50,
                                //   child: TextField(
                                //     decoration: InputDecoration(
                                //         border: OutlineInputBorder(
                                //             borderSide: BorderSide(color: kBlackColor)
                                //         ),
                                //         labelText: 'Item Group'),
                                //   ),
                                // ),
                              ),
                              SizedBox(width: 10),

                              Expanded(child:  Container(
                                height: 50,
                                child:  GestureDetector(
                                  onTap: () {
                                    _selectDate(context, 1);
                                  },
                                  child: Padding(
                                    padding: EdgeInsets.only(right: 0),
                                    child:
                                    Container(
                                      decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius:
                                          BorderRadius.all(Radius.circular(3))),
                                      margin: EdgeInsets.symmetric(horizontal: 0),
                                      child: DropdownSearch<String>(
                                        items: fiscalyearListName,
                                        popupProps: PopupProps.menu(
                                          showSearchBox: true,
                                        ),
                                        dropdownButtonProps: DropdownButtonProps(
                                          color: Colors.black,
                                        ),
                                        dropdownDecoratorProps: DropDownDecoratorProps(
                                          textAlignVertical: TextAlignVertical.center,
                                        ),
                                        onChanged: (value) {
                                          setState(() {
                                            fiscalyear = value.toString();
                                          });
                                        },
                                        selectedItem: fiscalyear,
                                      ),
                                    ),
                                    // Container(
                                    //   padding: EdgeInsets.symmetric(horizontal: 10),
                                    //   decoration: BoxDecoration(
                                    //       color: Colors.white,
                                    //       border: Border.all(color: Colors.black38),
                                    //       borderRadius:
                                    //       BorderRadius.all(Radius.circular(3))),
                                    //   margin: EdgeInsets.symmetric(horizontal: 0),
                                    //   child: DropdownButtonHideUnderline(
                                    //     child: DropdownButton(
                                    //       isExpanded: true,
                                    //       iconEnabledColor: Colors.white,
                                    //       style: TextStyle(
                                    //           color: Colors.black, fontSize: 16),
                                    //       dropdownColor: Colors.white,
                                    //       focusColor: Colors.black,
                                    //       value: fiscalyear,
                                    //       icon: Icon(
                                    //         Icons.keyboard_arrow_down,
                                    //         color: Colors.black,
                                    //       ),
                                    //       items: fiscalyearListName.map((String items) {
                                    //         return DropdownMenuItem(
                                    //             value: items, child: Text(items));
                                    //       }).toList(),
                                    //       onChanged: (String? newValue) {
                                    //         setState(() {
                                    //           fiscalyear = newValue ?? '';
                                    //
                                    //           for (int i = 0;
                                    //           i < fiscalyearListName.length;
                                    //           i++) {
                                    //             if (fiscalyear == fiscalyearListName[i]) {
                                    //               fiscalId = fiscalListId[i];
                                    //             }
                                    //           }
                                    //           print(fiscalyear);
                                    //           print(fiscalId);
                                    //         });
                                    //       },
                                    //     ),
                                    //   ),
                                    // ),

                                  ),
                                ),
                              ))


                            ],
                          ),
                          const SizedBox(height: 20.0),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,

                            children: [
                              Expanded(
                                child: Container(
                                  height: 50,
                                  child: TextField(
                                    controller: targetqty,
                                    decoration: InputDecoration(
                                        border: OutlineInputBorder(
                                            borderSide: BorderSide(color: kBlackColor)
                                        ),
                                        labelText: 'Target QTY'),
                                  ),
                                ),
                              ),
                              SizedBox(width: 10),

                              Expanded(child:  Container(
                                height: 50,
                                child: TextField(
                                  controller: targetamount,
                                  decoration: InputDecoration(
                                      border: OutlineInputBorder(
                                          borderSide: BorderSide(color: kBlackColor)
                                      ),
                                      labelText: 'Target Amount'),
                                ),
                              ))
                            ],
                          ),
                          const SizedBox(height: 20.0),

                          Container(
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius:
                                BorderRadius.all(Radius.circular(3))),
                            margin: EdgeInsets.symmetric(horizontal: 0),
                            child: DropdownSearch<String>(
                              items: targetdistListName,
                              popupProps: PopupProps.menu(
                                showSearchBox: true,
                              ),
                              dropdownButtonProps: DropdownButtonProps(
                                color: Colors.black,
                              ),
                              dropdownDecoratorProps: DropDownDecoratorProps(
                                textAlignVertical: TextAlignVertical.center,
                              ),
                              onChanged: (value) {
                                setState(() {
                                  targetdist = value.toString();
                                });
                              },
                              selectedItem: targetdist,
                            ),
                          ),
                          // Container(
                          //   height: 50,
                          //   child: TextField(
                          //     controller: targetdist,
                          //     decoration: InputDecoration(
                          //         border: OutlineInputBorder(
                          //             borderSide: BorderSide(color: kBlackColor)
                          //         ),
                          //         labelText: 'Target Distribution'),
                          //   ),
                          // ),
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
                                  for (int i = 0; i < itemGroup.length; i++) {
                                    if(i==index){
                                      (itemGroup[i]['item_group']=initialValue);
                                      (itemGroup[i]['fiscal_year']=fiscalyear);
                                      (itemGroup[i]['target_qty']=targetqty.text);
                                      (itemGroup[i]['target_amount']=targetamount.text);
                                      (itemGroup[i]['target_distribution']=targetdist);

                                      // (itemPayment[i]['payment_term']=itemId);
                                      // (itemPayment[i]['invoice_portion']=invoice.text);
                                      // (itemPayment[i]['payment_amount']=amount.text);
                                      // (itemPayment[i]['schedule_date']=fromDate);
                                      // (itemPayment[i]['description']=description.text);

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
