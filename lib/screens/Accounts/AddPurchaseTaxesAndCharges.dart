//
//
// import 'package:date_format/date_format.dart';
// import 'package:dio/dio.dart';
// import 'package:dropdown_search/dropdown_search.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import '../../helpers/constant.dart';
// import '../../services/BaseURL.dart';
// import '../Accounts/models/ParentAccountListModel.dart';
//
// class AddPurchaseTaxesAndCharges extends StatefulWidget {
//
//   List<Map<String, dynamic>> itemDataCost = [];
//   final int? index;
//
//   AddPurchaseTaxesAndCharges({Key? key,required this.itemDataCost, @required this.index}) : super(key: key);
//
//   @override
//   _AddPurchaseTaxesAndCharges createState() => _AddPurchaseTaxesAndCharges(this.itemDataCost, this.index);
// }
//
// class _AddPurchaseTaxesAndCharges extends State<AddPurchaseTaxesAndCharges> {
//   List<Map<String, dynamic>> itemDataCost = [];
//   int? index;
//   _AddPurchaseTaxesAndCharges(this.itemDataCost, this.index);
//
//   late var type = TextEditingController();
//   late var description = TextEditingController();
//   late var rate = TextEditingController();
//   late var accountHead = TextEditingController();
//
//   String initialValue = 'Valuation and Total';
//   String userTypeId = '99';
//
//   String initialComp = 'Add';
//   String compId = '99';
//
//   var compListName = [
//     'Add',
//     'Deduct',
//   ];
//
//   var compListId = [
//     '99',
//     '98',
//   ];
//
//   var itemListName = [
//     'Valuation and Total',
//     'Valuation',
//     'Total',
//   ];
//
//   var itemListId = [
//     '99',
//     '98',
//     '97',
//   ];
//
//   var itemNumber;
//   String strToken = '';
//   String strUserID = '';
//   bool strEditAddOn=false;
//   bool strCreateAddOn=false;
//   String initialUnit = 'Type';
//   String unitId = '99';
//   var unitListName = [
//     'Type',
//     'Actual',
//     'On Net Total',
//     'On Previous Row Amount',
//     'On Previous Row Total',
//     'On Item Quantity',
//   ];
//
//   var unitListId = [
//     '99',
//     '98',
//     '97',
//     '96',
//     '95',
//     '94',
//   ];
//   var parentAcctListName = [
//     'Account Head',
//   ];
//
//   var parentAcctListId = [
//     '99',
//   ];
//
//   String initialParentAcct = 'Account Head';
//   String ParentAcctId = '99';
//   ParentAccountListModel? shippingAccountModel;
//
//   @override
//   void initState() {
//     super.initState();
//     getStringValuesSF();
//
//   }
//
//
//   getStringValuesSF() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     //Return String
//     strToken = prefs.getString('userToken') ?? '';
//     strUserID = prefs.getString('strUserID') ?? '';
//     strEditAddOn = prefs.getBool('editAddOn')??false;
//     strCreateAddOn = prefs.getBool('createAddOn') ?? false;
//     itemNumber = index?.toInt() ?? 0;
//     if(strEditAddOn==true){
//
//       initialValue=itemDataCost[itemNumber]['valuation'];
//       initialComp=itemDataCost[itemNumber]['deduct'];
//       description.text=itemDataCost[itemNumber]['description'];
//       initialUnit=itemDataCost[itemNumber]['type'];
//       // accountHead.text=itemDataCost[itemNumber]['account_head'];
//       initialParentAcct=itemDataCost[itemNumber]['account_head'];
//       rate.text=itemDataCost[itemNumber]['rate'];
//
//     }
//
//
//     getParentAcct();
//     setState(() {});
//   }
//
//   Future<void> getParentAcct() async {
//     print(BaseURL.getShippingAccount);
//     Dio dio = Dio();
//     Response response = await dio.post(
//         BaseURL.getShippingAccount+'sid='+strToken+'&filters={ "company": "QSS Mobile App"}',
//         options: Options(
//           followRedirects: false,
//           validateStatus: (status) {
//             return status! < 500;
//           },
//         )
//     );
//     try{
//       // print(response.data);
//       var resData = response.data['data'];
//       var strStatus = resData['status'];
//       print(strStatus);
//       if (strStatus == 'Success') {
//         shippingAccountModel = ParentAccountListModel.fromJson(response.data);
//         setState(() {
//           for(var i=0;i<shippingAccountModel!.data!.response!.length;i++){
//             parentAcctListName.add(shippingAccountModel?.data?.response?[i].label??'');
//             parentAcctListId.add(shippingAccountModel?.data?.response?[i].value??'');
//
//           }
//           //  _isLoading = false;
//         });
//       } else {
//         setState(() {
//           //  _isLoading = false;
//         });
//       }
//     }
//     on DioError catch (e) {
//       print(e.response?.data);
//       print(e.response?.headers);
//     }
//
//   }
//   @override
//   Widget build(BuildContext context) {
//     SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: []);
//     return Scaffold(
//       body: Scaffold(
//           appBar: AppBar(
//             toolbarHeight: 60,
//             elevation: 0,
//             centerTitle: true,
//             backgroundColor:kBlackColor,
//             leading: InkWell(
//                 customBorder: new CircleBorder(),
//                 onTap: () {
//                   Navigator.of(context).pop();
//                 },
//                 child: Padding(
//                   padding: const EdgeInsets.all(20.0),
//                   child: Image.asset(
//                     'assets/images/back_icon.png',
//                     color: Colors.white,
//                     height: 15.0,
//                     width: 10.0,
//                   ),
//                 )),
//             title:  Text('Purchase Taxes and Charges',
//               style: TextStyle(
//                   fontSize: 20,
//                   color: Colors.white,
//                   fontWeight: FontWeight.bold,
//                   fontFamily: 'Roboto'),
//             ),
//
//           ),
//           body: Stack(
//             children: <Widget>[
//
//               Padding(padding: EdgeInsets.only(top: 50),
//                 child: SingleChildScrollView(
//
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     mainAxisAlignment: MainAxisAlignment.end,
//                     children: [
//
//                       Padding(
//                         padding: EdgeInsets.only(top: 10.0,left: 20.0,right: 20.0,bottom: 20.0),
//                         child: Column(children: [
//
//                         // Align(
//                         //     alignment: Alignment.topLeft,
//                         //     child: Text(
//                         //       'Consider Tax or Charge for',
//                         //       style: TextStyle(
//                         //         fontSize: 17,
//                         //         color: Colors.black,
//                         //         fontWeight: FontWeight.w400,
//                         //       ) ,
//                         //     ),
//                         //   ),
//                           Container(
//                             padding: EdgeInsets.symmetric(horizontal: 10),
//                             decoration: BoxDecoration(
//                                 color: Colors.white,
//                                 border: Border.all(color: Colors.black38),
//                                 borderRadius:
//                                 BorderRadius.all(Radius.circular(3))),
//                             margin: EdgeInsets.symmetric(horizontal: 0),
//                             child: DropdownButtonHideUnderline(
//                               child: DropdownButton(
//                                 isExpanded: true,
//                                 iconEnabledColor: Colors.white,
//                                 style: TextStyle(
//                                     color: Colors.black, fontSize: 16),
//                                 dropdownColor: Colors.white,
//                                 focusColor: Colors.black,
//                                 value: initialValue,
//                                 icon: Icon(
//                                   Icons.keyboard_arrow_down,
//                                   color: Colors.black,
//                                 ),
//                                 items: itemListName.map((String items) {
//                                   return DropdownMenuItem(
//                                       value: items, child: Text(items));
//                                 }).toList(),
//                                 onChanged: (String? newValue) {
//                                   setState(() {
//                                     initialValue = newValue ?? '';
//
//                                     for (int i = 0;
//                                     i < itemListName.length;
//                                     i++) {
//                                       if (initialValue == itemListName[i]) {
//                                         userTypeId = itemListId[i];
//                                       }
//                                     }
//                                     print(initialValue);
//                                     print(userTypeId);
//
//
//                                     // if ((initialValue == 'Valuation' ||
//                                     //     initialValue == 'Valuation and Total') &&
//                                     //     initialComp == 'Deduct') {
//                                     //   // Reset the selection to 'Add' or the initial value
//                                     //   initialValue = 'Total'; // or you can use initialComp = initialComp;
//                                     //   userTypeId = '99'; // or you can use the corresponding ID
//                                     //
//                                     //   // Show a snackbar
//                                     //   ScaffoldMessenger.of(context).showSnackBar(SnackBar(
//                                     //     content: Text(
//                                     //         'Cannot select \'Deduct\' when category is for \'Valuation\' or \'Valuation and Total\''),
//                                     //   ));
//                                     // }
//
//
//                                   });
//                                 },
//                               ),
//                             ),
//                           ),
//                           const SizedBox(height: 20.0),
//                           // Align(
//                           //   alignment: Alignment.topLeft,
//                           //   child: Text(
//                           //     'Add or Deduct',
//                           //     style: TextStyle(
//                           //       fontSize: 17,
//                           //       color: Colors.black,
//                           //       fontWeight: FontWeight.w400,
//                           //     ),
//                           //   ),
//                           // ),
//                           Container(
//                             padding: EdgeInsets.symmetric(horizontal: 10),
//                             decoration: BoxDecoration(
//                               color: Colors.white,
//                               border: Border.all(color: Colors.black38),
//                               borderRadius: BorderRadius.all(Radius.circular(3)),
//                             ),
//                             margin: EdgeInsets.symmetric(horizontal: 0),
//                             child: DropdownButtonHideUnderline(
//                               child: DropdownButton(
//                                 isExpanded: true,
//                                 iconEnabledColor: Colors.white,
//                                 style: TextStyle(color: Colors.black, fontSize: 16),
//                                 dropdownColor: Colors.white,
//                                 focusColor: Colors.black,
//                                 value: initialComp,
//                                 icon: Icon(
//                                   Icons.keyboard_arrow_down,
//                                   color: Colors.black,
//                                 ),
//                                 items: compListName.map((String items) {
//                                   return DropdownMenuItem(value: items, child: Text(items));
//                                 }).toList(),
//                                 onChanged: (String? newValue) {
//                                   setState(() {
//                                     initialComp = newValue ?? '';
//
//                                     for (int i = 0; i < compListName.length; i++) {
//                                       if (initialComp == compListName[i]) {
//                                         compId = compListId[i];
//                                       }
//                                     }
//                                     print(initialComp);
//                                     print(compId);
//
//                                     // Check if the selected category is 'Valuation' or 'Valuation and Total'
//                                     // If so, prevent 'Deduct' from being selected
//                                     if ((initialValue == 'Valuation' || initialValue == 'Valuation and Total') &&
//                                         initialComp == 'Deduct') {
//                                       // Reset the selection to 'Add' or the initial value
//                                       initialComp = 'Add'; // or you can use initialComp = initialComp;
//                                       compId = '99'; // or you can use the corresponding ID
//
//
//                                       ScaffoldMessenger.of(context).showSnackBar(SnackBar(
//                                           content: Text(
//                                               'Cannot select \'Deduct\' when category is for \'Valuation\' or \'Valuation and Total\'')
//                                       ));
//                                     }
//
//                                   });
//                                 },
//                               ),
//                             ),
//                           ),
//
//                           SizedBox(height: 20),
//
//
//                     Container(
//                                   decoration: BoxDecoration(
//                                       color: Colors.white,
//                                       borderRadius:
//                                       BorderRadius.all(Radius.circular(3))),
//                                   margin: EdgeInsets.symmetric(horizontal: 0),
//                                   child: DropdownSearch<String>(
//                                     items: unitListName,
//                                     popupProps: PopupProps.menu(
//                                       showSearchBox: true,
//                                     ),
//                                     dropdownButtonProps: DropdownButtonProps(
//                                       color: Colors.black,
//                                     ),
//                                     dropdownDecoratorProps: DropDownDecoratorProps(
//                                       textAlignVertical: TextAlignVertical.center,
//                                     ),
//                                     onChanged: (value) {
//                                       setState(() {
//                                         initialUnit = value.toString();
//                                       });
//                                     },
//                                     selectedItem: initialUnit,
//                                   ),
//                                 ),
//
//                               SizedBox(height: 20),
//
//                               Container(
//                                 decoration: BoxDecoration(
//                                     color: Colors.white,
//                                     borderRadius:
//                                     BorderRadius.all(Radius.circular(3))),
//                                 margin: EdgeInsets.symmetric(horizontal: 0),
//                                 child: DropdownSearch<String>(
//                                   items: parentAcctListName,
//                                   popupProps: PopupProps.menu(
//                                     showSearchBox: true,
//                                   ),
//                                   dropdownButtonProps: DropdownButtonProps(
//                                     color: Colors.black,
//                                   ),
//                                   dropdownDecoratorProps: DropDownDecoratorProps(
//                                     textAlignVertical: TextAlignVertical.center,
//                                   ),
//                                   onChanged: (value) {
//                                     setState(() {
//                                       initialParentAcct = value.toString();
//                                     });
//                                   },
//                                   selectedItem: initialParentAcct,
//                                 ),
//                               ),
//
//                           const SizedBox(height: 20.0),
//                           Container(
//
//                             child: TextField(
//                               controller: rate,
//                               decoration: InputDecoration(
//                                   border: OutlineInputBorder(
//                                       borderSide: BorderSide(color: kBlackColor)
//                                   ),
//                                   labelText: 'Rate'),
//                             ),
//                           ),
//                           const SizedBox(height: 20.0),
//                           Container(
//                             height: 100,
//                             child: TextField(
//                               controller: description,
//                               decoration: InputDecoration(
//                                   border: OutlineInputBorder(
//                                       borderSide: BorderSide(color: kBlackColor)
//                                   ),
//                                   labelText: 'Description'),
//                             ),
//                           ),
//
//                           Padding(
//                             padding: EdgeInsets.only(top: 30),
//                             child: Container(
//                               // Your Button
//                               width: double.infinity,
//                               height: 45,
//                               child: ElevatedButton(
//                                 child: const Text(
//                                   'Save',
//                                   style: TextStyle(
//                                     fontSize: 16,
//                                     color: Colors.white,
//                                     fontFamily: 'OpenSans',
//                                     fontWeight: FontWeight.w600,
//                                   ),
//                                 ),
//                                 style: ElevatedButton.styleFrom(
//                                   // primary: Colors.purple,
//                                   primary: kBlackColor,
//                                   shape: RoundedRectangleBorder(
//                                       borderRadius: BorderRadius.circular(25)),
//                                 ),
//                                 onPressed: () {
//
//                                   for (int i = 0; i < itemDataCost.length; i++) {
//                                     if(i==index){
//                                       (itemDataCost[i]['name']='');
//                                       // (itemDataCost[i]['sales_person']='');
//                                       // (itemDataCost[i]['account_currency']='INR');
//                                       (itemDataCost[i]['valuation']=initialValue);
//                                       (itemDataCost[i]['deduct']=initialComp);
//                                       (itemDataCost[i]['type']=initialUnit);
//                                       (itemDataCost[i]['account_head']=initialParentAcct);
//                                       (itemDataCost[i]['description']=description.text);
//                                       (itemDataCost[i]['amount']='0');
//                                       (itemDataCost[i]['rate']=rate.text);
//                                       (itemDataCost[i]['total']='0');
//                                     }
//                                   }
//
//                                   Navigator.pop(context);
//
//                                 },
//                               ),
//                             ),
//                           ),
//                         ]
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           )),
//     );
//   }
// }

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
import '../Accounts/models/ParentAccountListModel.dart';

class AddPurchaseTaxesAndCharges extends StatefulWidget {

  List<Map<String, dynamic>> itemDataCost = [];
  final int? index;

  AddPurchaseTaxesAndCharges({Key? key,required this.itemDataCost, @required this.index}) : super(key: key);

  @override
  _AddPurchaseTaxesAndCharges createState() => _AddPurchaseTaxesAndCharges(this.itemDataCost, this.index);
}

class _AddPurchaseTaxesAndCharges extends State<AddPurchaseTaxesAndCharges> {
  List<Map<String, dynamic>> itemDataCost = [];
  int? index;
  _AddPurchaseTaxesAndCharges(this.itemDataCost, this.index);


  String initialValue = 'Valuation and Total';
  String userTypeId = '99';

  String initialUnit = 'Actual';
  String unitId = '99';

  String initialComp = 'Add';
  String compId = '99';

  var compListName = [
    'Add',
    'Deduct',
  ];

  var compListId = [
    '99',
    '98',
  ];

  var itemListName = [
    'Valuation and Total',
    'Valuation',
    'Total',
  ];

  var itemListId = [
    '99',
    '98',
    '97',
  ];

  var unitListName = [
    'Actual',
    'One net Total',
    'One Previous Row Amount',
    'One Previous Row Total',
    'On Item Quantity',
  ];

  var unitListId = [
    '99',
    '98',
    '97',
    '96',
    '95',
  ];
  var parentAcctListName = [
    'Account Head',
  ];

  var parentAcctListId = [
    '99',
  ];

  String initialParentAcct = 'Account Head';
  String ParentAcctId = '99';
  ParentAccountListModel? shippingAccountModel;


  late var rate = TextEditingController();
  late var accountHead = TextEditingController();
  late var description = TextEditingController();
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
      initialValue=itemDataCost[itemNumber]['valuation'];
      initialComp=itemDataCost[itemNumber]['deduct'];
      initialUnit=itemDataCost[itemNumber]['actual'];
      // accountHead.text=itemDataCost[itemNumber]['account_head'];
      initialParentAcct=itemDataCost[itemNumber]['account_head'];
      description.text=itemDataCost[itemNumber]['description'];
      rate.text=itemDataCost[itemNumber]['rate'];

    }
    getParentAcct();
    setState(() {});
  }
  Future<void> getParentAcct() async {
    print(BaseURL.getShippingAccount);
    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.getShippingAccount+'sid='+strToken+'&filters={ "company": "QSS Mobile App"}',
        options: Options(
          followRedirects: false,
          validateStatus: (status) {
            return status! < 500;
          },
        )
    );
    try{
      // print(response.data);
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        shippingAccountModel = ParentAccountListModel.fromJson(response.data);
        setState(() {
          for(var i=0;i<shippingAccountModel!.data!.response!.length;i++){
            parentAcctListName.add(shippingAccountModel?.data?.response?[i].label??'');
            parentAcctListId.add(shippingAccountModel?.data?.response?[i].value??'');

          }
          //  _isLoading = false;
        });
      } else {
        setState(() {
          //  _isLoading = false;
        });
      }
    }
    on DioError catch (e) {
      print(e.response?.data);
      print(e.response?.headers);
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
            title:  Text('Purchase Taxes and Charges',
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
                                    if ((initialValue == 'Valuation' || initialValue == 'Valuation and Total') &&
                                        initialComp == 'Deduct') {
                                      // Reset the selection to 'Add' or the initial value
                                      initialComp = 'Add'; // or you can use initialComp = initialComp;
                                      compId = '99'; // or you can use the corresponding ID


                                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                                          content: Text(
                                              'Cannot select \'Deduct\' when category is for \'Valuation\' or \'Valuation and Total\'')
                                      ));
                                    }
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

                                    if ((initialValue == 'Valuation' || initialValue == 'Valuation and Total') &&
                                        initialComp == 'Deduct') {
                                      // Reset the selection to 'Add' or the initial value
                                      initialComp = 'Add'; // or you can use initialComp = initialComp;
                                      compId = '99'; // or you can use the corresponding ID


                                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                                          content: Text(
                                              'Cannot select \'Deduct\' when category is for \'Valuation\' or \'Valuation and Total\'')
                                      ));
                                    }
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

                          Container(
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius:
                                BorderRadius.all(Radius.circular(3))),
                            margin: EdgeInsets.symmetric(horizontal: 0),
                            child: DropdownSearch<String>(
                              items: parentAcctListName,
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
                                  initialParentAcct = value.toString();
                                });
                              },
                              selectedItem: initialParentAcct,
                            ),
                          ),
                          const SizedBox(height: 20.0),

                          Container(

                            child: TextField(
                              controller: rate,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide(color: kBlackColor)
                                  ),
                                  labelText: 'Rate'),
                            ),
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
                                      (itemDataCost[i]['type']=initialValue);
                                      (itemDataCost[i]['valuation']=initialValue);
                                      (itemDataCost[i]['deduct']=initialComp);
                                      (itemDataCost[i]['description']=description.text);
                                      (itemDataCost[i]['rate']=rate.text);
                                      (itemDataCost[i]['actual']=initialUnit);
                                      (itemDataCost[i]['account_head']=initialParentAcct);
                                      (itemDataCost[i]['amount']="0");
                                      (itemDataCost[i]['total']="0");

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
