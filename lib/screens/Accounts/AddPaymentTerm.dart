import 'package:date_format/date_format.dart';
import 'package:dio/dio.dart' as di;
import 'package:dio/dio.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:erp_next_app/screens/Accounts/models/PaymentTermDropdownModel.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../helpers/constant.dart';
import '../../services/BaseURL.dart';

class AddPaymentTerm extends StatefulWidget {
  List<Map<String, dynamic>> itemPayment = [];
  final int? index;

  AddPaymentTerm({Key? key, required this.itemPayment, @required this.index})
      : super(key: key);

  @override
  _AddPaymentTerm createState() =>
      _AddPaymentTerm(this.itemPayment, this.index);
}

class _AddPaymentTerm extends State<AddPaymentTerm> {
  List<Map<String, dynamic>> itemPayment = [];
  int? index;

  _AddPaymentTerm(this.itemPayment, this.index);

  DateTime selectedDate = DateTime.now();
  var transactionDate;
  String fromDate = 'Date';

  //late var paymentterm =TextEditingController();
  late var description = TextEditingController();
  late var invoice = TextEditingController();
  late var amount = TextEditingController();

  var itemNumber;
  String strToken = '';
  String strUserID = '';
  bool strEditAddOn = false;
  bool strCreateAddOn = false;

  PaymentTermDropdownModel? paymentTermDropdownModel;

  String initialItem = '99';
  String itemId = 'Payment Term';

  var itemCodeName = [
    '99',
  ];

  var itemCodeListId = [
    'Payment Term',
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
    strEditAddOn = prefs.getBool('editAddOn') ?? false;
    strCreateAddOn = prefs.getBool('createAddOn') ?? false;
    itemNumber = index?.toInt() ?? 0;

    if (strEditAddOn == true) {
      //paymentterm = itemPayment[itemNumber]['payment_term'];
      itemId = itemPayment[itemNumber]['payment_term'];
      description.text = itemPayment[itemNumber]['description'].toString();
      invoice.text = itemPayment[itemNumber]['invoice_portion'].toString();
      amount.text = itemPayment[itemNumber]['payment_amount'].toString();
      fromDate = itemPayment[itemNumber]['schedule_date'];
    }

    getPaymentTerm();
    setState(() {});
  }

  Future<void> getPaymentTerm() async {
    Dio dio = Dio();
    di.Response response = await dio.get(
      // BaseURL.getItemGroup+'Type=Role&PartyId='+strLoginId,
      BaseURL.getPaymentTerm + 'sid=' + strToken,
    );
    try {
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        paymentTermDropdownModel =
            PaymentTermDropdownModel.fromJson(response.data);
        setState(() {
          for (var i = 0;
              i < paymentTermDropdownModel!.data!.response!.length;
              i++) {
            itemCodeName
                .add(paymentTermDropdownModel?.data?.response?[i].label ?? '');
            itemCodeListId
                .add(paymentTermDropdownModel?.data?.response?[i].value ?? '');
          }
        });
      } else {
        setState(() {});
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
              'Payment Term',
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
                padding: EdgeInsets.only(top: 50),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(
                            top: 10.0, left: 20.0, right: 20.0, bottom: 20.0),
                        child: Column(children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Container(
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(3))),
                                  margin: EdgeInsets.symmetric(horizontal: 0),
                                  child: DropdownSearch<String>(
                                    items: itemCodeListId,
                                    popupProps: PopupProps.menu(
                                      showSearchBox: true,
                                    ),
                                    dropdownButtonProps: DropdownButtonProps(
                                      color: Colors.black,
                                    ),
                                    dropdownDecoratorProps:
                                        DropDownDecoratorProps(
                                      textAlignVertical:
                                          TextAlignVertical.center,
                                    ),
                                    onChanged: (value) {
                                      setState(() {
                                        itemId = value.toString();
                                        for (int i = 0;
                                            i < itemCodeListId.length;
                                            i++) {
                                          if (itemId == itemCodeListId[i]) {
                                            initialItem = itemCodeName[i];
                                          }
                                        }

                                        print(initialItem);
                                        print(itemId);

                                        setState(() {
                                          //itemName.text=initialItem;
                                        });
                                      });
                                    },
                                    selectedItem: itemId,
                                  ),
                                ),
                                // Container(
                                //   height: 50,
                                //   child: TextField(
                                //     controller: paymentterm,
                                //     decoration: InputDecoration(
                                //         border: OutlineInputBorder(
                                //             borderSide: BorderSide(color: kBlackColor)
                                //         ),
                                //         labelText: 'Payment Term'),
                                //   ),
                                // ),
                              ),
                              SizedBox(width: 10),
                              Expanded(
                                  child: Container(
                                height: 50,
                                child: TextField(
                                  controller: invoice,
                                  decoration: InputDecoration(
                                      border: OutlineInputBorder(
                                          borderSide:
                                              BorderSide(color: kBlackColor)),
                                      labelText: 'Invoice Portion'),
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
                                    controller: amount,
                                    decoration: InputDecoration(
                                        border: OutlineInputBorder(
                                            borderSide:
                                                BorderSide(color: kBlackColor)),
                                        labelText: 'Payment Amount'),
                                  ),
                                ),
                              ),
                              SizedBox(width: 10),
                              Expanded(
                                  child: Container(
                                height: 50,
                                child: GestureDetector(
                                  onTap: () {
                                    _selectDate(context, 1);
                                  },
                                  child: Padding(
                                    padding: EdgeInsets.only(right: 0),
                                    child: Container(
                                      height: 50,
                                      decoration: BoxDecoration(
                                          color: Colors.white,
                                          border:
                                              Border.all(color: Colors.black38),
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(3))),
                                      margin:
                                          EdgeInsets.symmetric(horizontal: 0),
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
                                                borderSide: BorderSide(
                                                    color: appColor)),
                                            labelText: fromDate),
                                      ),
                                    ),
                                  ),
                                ),
                              ))
                            ],
                          ),
                          const SizedBox(height: 20.0),
                          Container(
                            height: 50,
                            child: TextField(
                              controller: description,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide:
                                          BorderSide(color: kBlackColor)),
                                  labelText: 'Description'),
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
                                  for (int i = 0; i < itemPayment.length; i++) {
                                    if (i == index) {
                                      //(itemPayment[i]['name']='');
                                      //(itemPayment[i]['payment_term']=paymentterm.text);
                                      (itemPayment[i]['payment_term'] = itemId);
                                      (itemPayment[i]['invoice_portion'] =
                                          invoice.text);
                                      (itemPayment[i]['payment_amount'] =
                                          amount.text);
                                      (itemPayment[i]['schedule_date'] =
                                          fromDate);
                                      (itemPayment[i]['description'] =
                                          description.text);
                                    }
                                  }

                                  Navigator.pop(context);
                                },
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
