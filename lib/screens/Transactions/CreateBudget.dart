import 'package:dio/dio.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:erp_next_app/screens/Items%20And%20Pricing/models/CostCenterModel.dart';
import 'package:erp_next_app/screens/Transactions/Model/BudgetModel.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../Helpers/constant.dart';
import '../../helpers/APIService.dart';
import '../../services/BaseURL.dart';
import 'package:http/http.dart' as http;

import 'AddBudgetAccount.dart';
import 'Model/BudgetAccountTableModel.dart';
import 'Model/FiscalYearDropdownModel.dart';

class CreateBudget extends StatefulWidget {
  final BudgetModel? budgetModel;
  final int? index;
  const CreateBudget({super.key,@required this.budgetModel,@required this.index});

  @override
  State<CreateBudget> createState() => _CreateBudgetState(this.budgetModel,this.index);
}

class _CreateBudgetState extends State<CreateBudget> {
  BudgetModel? budgetModel;
  int? index;
  _CreateBudgetState(this.budgetModel,this.index);

  String initialUnit = 'Fiscal Year';
  String unitId = '99';

  var unitListName = [
    'Fiscal Year',
  ];

  var unitListId = [
    '99',
  ];

  String initialCostCenter = 'Cost Center';
  String CostCenterId = '99';

  var CostCenterListName = [
    'Cost Center',
  ];

  var CostCenterListId = [
    '99',
  ];


  String addressvalue = 'Address';
  String addressId = '99';
  var addressListName = ['Address'];
  var addressListId = ['99'];




  var BudgetAgainstListName = ['Budget Against','Cost Center','Project','About Us Setting','Address'];
  var BudgetAgainstListId = [
    '99',
  ];

  String initialBudgetAgainst = 'Budget Against';
  String BudgetAgainstId = '99';




  String initialProject = 'Project';
  String ProjectId = '99';
  var ProjectListName = [
    'Project',
  ];

  var ProjectListId = [
    '99',
  ];
  bool checkTerms = false;
  bool _isLoading = true;

  String strLoginId = "";
  String strLoginUserType = "";



  bool editAddItem=false;
  bool createAddItem=false;


  bool strEditStatus=false;
  bool strCreateStatus=false;
  bool strSubmitStatus = false;
  bool strCancelStatus = false;
  bool strAmmendStatus = false;
  bool strAdditionalCost=false;
  var itemNumber;
  String strToken='';
  String strUserID='';


  
  List<DataRow> _rowList = [];
  List<Map<String, dynamic>> itemData = [];


  void _addRow() {
    itemData.add({
      "account": "",
      "budget_amount": "",
    });
    _rowList.clear();
    setState(() {
      for (int i = 0; i < itemData.length; i++) {
        _rowList.add(DataRow(cells: <DataCell>[
          DataCell(Center(child: Text(i.toString()))), //s sno
          DataCell(Center(child: Text(itemData[i]['account']))),
          DataCell(Center(child: Text(itemData[i]['budget_amount'].toString()))),

          DataCell(showEditIcon: true, onTap: () async {
            SharedPreferences prefs = await SharedPreferences.getInstance();
            prefs.setBool('editAddOn', false);
            prefs.setBool('createAddOn', true);

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    AddBudgetAccount(itemData: itemData, index: i),
              ),
            ).then((value) {
              setState(() {
                updateList(i);
              });
            });
          }, Center(child: Text('Edit'))),
        ]));
      }
      print(_rowList.length);
    });
  }
  updateList(int position) {
    print(itemData);

    setState(() {
      _rowList.clear();
      for (int i = 0; i < itemData.length; i++) {
        _rowList.add(DataRow(cells: <DataCell>[
          DataCell(Center(child: Text(i.toString()))), //s sno
          DataCell(Center(child: Text(itemData[i]['account']))),
          DataCell(Center(child: Text(itemData[i]['budget_amount'].toString()))),
          
          DataCell(showEditIcon: true, onTap: () async {
            SharedPreferences prefs = await SharedPreferences.getInstance();
            prefs.setBool('editAddOn', true);
            prefs.setBool('createAddOn', false);

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    AddBudgetAccount(itemData: itemData, index: i),
              ),
            ).then((value) {
              setState(() {
                updateList(i);
              });
            });
          }, Center(child: Text('Edit'))),
        ]));
      }
    });
  }

 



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
    strEditStatus = prefs.getBool('editStatus') ?? false;
    strCreateStatus = prefs.getBool('createStatus') ?? false;
    strSubmitStatus=prefs.getBool('submitStatus') ?? false;
    strCancelStatus=prefs.getBool('cancelStatus') ?? false;
    strAmmendStatus=prefs.getBool('ammendStatus') ?? false;

    if (strEditStatus == true) {
      itemNumber = index?.toInt() ?? 0;
      initialBudgetAgainst=budgetModel?.data?.response?[itemNumber].budgetAgainst??"";
      initialCostCenter=budgetModel?.data?.response?[itemNumber].costCenter??"";
      initialProject=budgetModel?.data?.response?[itemNumber].project??"";
      initialUnit=budgetModel?.data?.response?[itemNumber].fiscalYear??"";
      // fromDate = budgetModel?.data?.response?[itemNumber].postingDate ?? "";
      // initialUnit = budgetModel?.data?.response?[itemNumber].supplier ?? "";
      // unitId = budgetModel?.data?.response?[itemNumber].supplier ?? "";
      // addressvalue = budgetModel?.data?.response?[itemNumber].address ?? "";
      int docStatus = budgetModel?.data?.response?[itemNumber].docstatus??0;

      if(docStatus==2){
        strSubmitStatus=false;
        strCancelStatus=false;
        strCreateStatus=false;
        strEditStatus=false;
        strAmmendStatus=true;
      }
      else if(docStatus==0){
        strSubmitStatus=true;
        strCancelStatus=false;
        strCreateStatus=false;
        strEditStatus=true;
        strAmmendStatus=false;
      }
      else{
        strSubmitStatus=false;
        strCancelStatus=true;
        strCreateStatus=false;
        strEditStatus=false;
        strAmmendStatus=false;
      }
      //getItemId();
      getBudgetAccountTable();

    }


    getFiscalYear();
    getCostCenter();
    getProject();
    getAddress();
    setState(() {

    });
  }

  BudgetAccountTableModel? budgetAccountTableModel;
  Future<void> getBudgetAccountTable() async {

    APIService service=APIService();
    String forname='Budget';
    Response response= await service.getDataItem(strToken, strUserID,forname,budgetModel?.data?.response?[itemNumber].name??'');
    try {
      budgetAccountTableModel = BudgetAccountTableModel.fromJson(response.data);
      //Navigator.pop(context);
      setState(() {
        //  print(response.data);
        print('Check Length');
        print(budgetAccountTableModel?.data?.response?.accounts?.length);
        if(budgetAccountTableModel?.data?.response?.accounts?.length!=0&&budgetAccountTableModel?.data?.response?.accounts?.length!=null){
          _isLoading = false;
          int num=budgetAccountTableModel?.data?.response?.accounts?.length??0;

          for(int i=0;i<num;i++){

            itemData.add({
              "account": budgetAccountTableModel?.data?.response?.accounts?[i].account??'',
              "budget_amount": budgetAccountTableModel?.data?.response?.accounts?[i].budgetAmount??'',




            });
          }

          _rowList.clear();
          setState(() {
            for (int i = 0; i < itemData.length; i++) {
              _rowList.add(DataRow(cells: <DataCell>[
                DataCell(Center(child: Text(i.toString()))), //s sno
                DataCell(Center(child: Text(itemData[i]['account']))),
                DataCell(Center(child: Text(itemData[i]['budget_amount'].toString()))),

                DataCell(showEditIcon: true, onTap: () async {
                  SharedPreferences prefs = await SharedPreferences.getInstance();
                  prefs.setBool('editAddOn', true);
                  prefs.setBool('createAddOn', false);

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          AddBudgetAccount(itemData: itemData, index: i),
                    ),
                  ).then((value) {
                    setState(() {
                      updateList(i);
                    });
                  });
                }, Center(child: Text('Edit'))),
              ]));
            }
            print(_rowList.length);
          });
        }
        else{
          _isLoading = false;
          //itemNotFound = false;
        }

      });

    } on DioError catch (e) {
      print(e.response?.data);
      print(e.response?.headers);
    }
  }



  FiscalYearDropdownModel? fiscalYearDropdownModel;
  CostCenterModel? costCenterModel;

  Future<void> getFiscalYear() async {
    print(BaseURL.getFiscalYear);
    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.getFiscalYear+'sid='+strToken,
        options: Options(
          followRedirects: false,
          validateStatus: (status) {
            return status! < 500;
          },
        )
    );
    try{
      print(response.data);
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        fiscalYearDropdownModel = FiscalYearDropdownModel.fromJson(response.data);
        setState(() {
          for(var i=0;i<fiscalYearDropdownModel!.data!.response!.length;i++){
            unitListName.add(fiscalYearDropdownModel?.data?.response?[i].label??'');
            unitListId.add(fiscalYearDropdownModel?.data?.response?[i].value??'');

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

  }


  Future<void> getCostCenter() async {
    print(BaseURL.getCostCenter);
    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.getCostCenter+'sid='+strToken,
        options: Options(
          followRedirects: false,
          validateStatus: (status) {
            return status! < 500;
          },
        )
    );
    try{
      //  print(response.data);
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        costCenterModel = CostCenterModel.fromJson(response.data);
        setState(() {
          for(var i=0;i<costCenterModel!.data!.response!.length;i++){
            CostCenterListName.add(costCenterModel?.data?.response?[i].label??'');
            CostCenterListId.add(costCenterModel?.data?.response?[i].value??'');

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

  }





//Project dropdown
  Future<void> getProject() async {
    print(BaseURL.getProject);
    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.getProject+'sid='+strToken,
        options: Options(
          followRedirects: false,
          validateStatus: (status) {
            return status! < 500;
          },
        )
    );
    try{
      //  print(response.data);
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        costCenterModel = CostCenterModel.fromJson(response.data);
        setState(() {
          for(var i=0;i<costCenterModel!.data!.response!.length;i++){
            ProjectListName.add(costCenterModel?.data?.response?[i].label??'');
            ProjectListId.add(costCenterModel?.data?.response?[i].value??'');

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

  }
//Address Dropdown
  Future<void> getAddress() async {
    print(BaseURL.getAddress);
    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.getAddress+'sid='+strToken,
        options: Options(
          followRedirects: false,
          validateStatus: (status) {
            return status! < 500;
          },
        )
    );
    try{
      print(response.data);
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        fiscalYearDropdownModel = FiscalYearDropdownModel.fromJson(response.data);
        setState(() {
          for(var i=0;i<fiscalYearDropdownModel!.data!.response!.length;i++){
            addressListName.add(fiscalYearDropdownModel?.data?.response?[i].label??'');
            addressListId.add(fiscalYearDropdownModel?.data?.response?[i].value??'');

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

  }







  // Future<void> createItem() async {
  //
  //
  //   showDialog(
  //       context: context,
  //       builder: (BuildContext context) {
  //         return Center(
  //           child: CircularProgressIndicator(
  //             backgroundColor: Colors.grey,
  //             valueColor: AlwaysStoppedAnimation(appColor),
  //             strokeWidth: 3,
  //           ),
  //         );
  //       });
  //
  //   var  bodyCreate =  {
  //
  //     "sid": strToken,
  //     "user_id": strUserID,
  //     "data": {
  //       "company": "QSS Mobile App",
  //       "purpose": initialUnit,
  //       "parent_warehouse": initialValue,
  //       "locations":itemData
  //
  //     }
  //   };
  //
  //   print(BaseURL.createPickList);
  //   print(bodyCreate.toString());
  //
  //   Dio dio = Dio();
  //   Response response = await dio.post(
  //       BaseURL.createPickList,
  //       data:jsonEncode(bodyCreate),
  //       options: Options(
  //         followRedirects: false,
  //         validateStatus: (status) {
  //           return status! < 500;
  //         },
  //       )
  //   );
  //   try{
  //
  //     Navigator.pop(context);
  //     var resData = response.data['data'];
  //     var strStatus = resData['status'];
  //     print(strStatus);
  //     if (strStatus == 'Success') {
  //       Fluttertoast.showToast(
  //         msg: 'Budget Created',
  //         toastLength: Toast.LENGTH_SHORT,
  //         gravity: ToastGravity.BOTTOM,
  //       );
  //       Navigator.of(context).pop();
  //     } else {
  //       Fluttertoast.showToast(
  //         msg: resData['message'],
  //         toastLength: Toast.LENGTH_SHORT,
  //         gravity: ToastGravity.BOTTOM,
  //       );
  //     }
  //   }
  //   on DioError catch (e) {
  //     print(e.response?.data);
  //     print(e.response?.headers);
  //   }
  //
  // }
  // Future<void> updateItem() async {
  //
  //
  //   showDialog(
  //       context: context,
  //       builder: (BuildContext context) {
  //         return Center(
  //           child: CircularProgressIndicator(
  //             backgroundColor: Colors.grey,
  //             valueColor: AlwaysStoppedAnimation(appColor),
  //             strokeWidth: 3,
  //           ),
  //         );
  //       });
  //
  //   print(BaseURL.updatePickList);
  //
  //   var body =  {
  //     "sid": strToken,
  //     "user_id":strUserID,
  //     "data":{
  //
  //       "name": itemListModel?.data?.response?[itemNumber].name ?? "",
  //       "company": "QSS Mobile App",
  //       "purpose": initialUnit,
  //       "parent_warehouse": initialValue,
  //       "locations":itemData
  //
  //     }
  //
  //   };
  //   print(body);
  //
  //   Dio dio = Dio();
  //   Response response = await dio.post(
  //       BaseURL.updatePickList,
  //       data:jsonEncode(body),
  //       options: Options(
  //         followRedirects: false,
  //         validateStatus: (status) {
  //           return status! < 500;
  //         },
  //       )
  //   );
  //   try{
  //
  //     Navigator.pop(context);
  //     var resData = response.data['data'];
  //     var strStatus = resData['status'];
  //     print(strStatus);
  //     if (strStatus == 'Success') {
  //       Fluttertoast.showToast(
  //         msg: 'Budget Updated',
  //         toastLength: Toast.LENGTH_SHORT,
  //         gravity: ToastGravity.BOTTOM,
  //       );
  //       Navigator.of(context).pop();
  //     } else {
  //       Fluttertoast.showToast(
  //         msg: resData['message'],
  //         toastLength: Toast.LENGTH_SHORT,
  //         gravity: ToastGravity.BOTTOM,
  //       );
  //     }
  //   }
  //   on DioError catch (e) {
  //     print(e.response?.data);
  //     print(e.response?.headers);
  //   }
  //
  // }
  Future<void> deleteItem() async {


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

    APIService service=APIService();
    String forname='Budget';
    Response response= await service.deleteData(strToken, strUserID,forname,budgetModel?.data?.response?[itemNumber].name??"");
    try{
      var resData = response.data['data'];
      print(resData);
      var strStatus = resData['status'];
      var strMessage = resData['message'];
      print(strStatus);
      print(strMessage);
      Navigator.pop(context);
      if (strStatus == 'Success') {
        Fluttertoast.showToast(
          msg: 'Budget Deleted',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
        Navigator.of(context).pop();
      } else {


        Fluttertoast.showToast(
          msg: "Cannot Delete Because Budget Is Linked",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
      }
    }
    on DioError catch (e) {
      Navigator.pop(context);
      print(e.message);
    }

  }
  // Future<void> submitItem() async {
  //
  //
  //   showDialog(
  //       context: context,
  //       builder: (BuildContext context) {
  //         return Center(
  //           child: CircularProgressIndicator(
  //             backgroundColor: Colors.grey,
  //             valueColor: AlwaysStoppedAnimation(appColor),
  //             strokeWidth: 3,
  //           ),
  //         );
  //       });
  //
  //   APIService service=APIService();
  //   String forname='Budget';
  //   Response response= await service.submitDocument(strToken, strUserID,forname,itemListModel?.data?.response?[itemNumber].name??"");
  //   try{
  //     var resData = response.data['data'];
  //     print(resData);
  //     var strStatus = resData['status'];
  //     var strMessage = resData['message'];
  //     print(strStatus);
  //     print(strMessage);
  //     Navigator.pop(context);
  //     if (strStatus == 'Success') {
  //       Fluttertoast.showToast(
  //         msg: 'List Submitted',
  //         toastLength: Toast.LENGTH_SHORT,
  //         gravity: ToastGravity.BOTTOM,
  //       );
  //       Navigator.of(context).pop();
  //     } else {
  //
  //
  //       Fluttertoast.showToast(
  //         msg: resData['message'],
  //         toastLength: Toast.LENGTH_SHORT,
  //         gravity: ToastGravity.BOTTOM,
  //       );
  //     }
  //   }
  //   on DioError catch (e) {
  //     Navigator.pop(context);
  //     print(e.message);
  //   }
  //
  // }
  Future<void> cancelItem() async {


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

    APIService service=APIService();
    String forname='Budget';
    Response response= await service.cancelDocument(strToken, strUserID,forname,budgetModel?.data?.response?[itemNumber].name??"");
    try{
      var resData = response.data['data'];
      print(resData);
      var strStatus = resData['status'];
      var strMessage = resData['message'];
      print(strStatus);
      print(strMessage);
      Navigator.pop(context);
      if (strStatus == 'Success') {
        Fluttertoast.showToast(
          msg: 'Budget Cancelled',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
        Navigator.of(context).pop();
      } else {


        Fluttertoast.showToast(
          msg: resData['message'],
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
      }
    }
    on DioError catch (e) {
      Navigator.pop(context);
      print(e.message);
    }

  }
  // Future<void> ammendItem() async {
  //
  //
  //   showDialog(
  //       context: context,
  //       builder: (BuildContext context) {
  //         return Center(
  //           child: CircularProgressIndicator(
  //             backgroundColor: Colors.grey,
  //             valueColor: AlwaysStoppedAnimation(appColor),
  //             strokeWidth: 3,
  //           ),
  //         );
  //       });
  //
  //   var   bodyCreate =  {
  //
  //     "sid": strToken,
  //     "user_id": strUserID,
  //     "data":{
  //       "title": initialUnit,
  //       "supplier": unitId,
  //       "company": "QSS Mobile App",
  //       "items":itemData,
  //       //  "taxes":itemDataCost,
  //
  //     }
  //
  //   };
  //
  //
  //   print(BaseURL.createPurchaseReceipt);
  //   print(bodyCreate.toString());
  //
  //   Dio dio = Dio();
  //   Response response = await dio.post(
  //       BaseURL.createPurchaseReceipt,
  //       data:jsonEncode(bodyCreate),
  //       options: Options(
  //         followRedirects: false,
  //         validateStatus: (status) {
  //           return status! < 500;
  //         },
  //       )
  //   );
  //   try{
  //
  //     Navigator.pop(context);
  //     var resData = response.data['data'];
  //     var strStatus = resData['status'];
  //     print(strStatus);
  //     if (strStatus == 'Success') {
  //       Fluttertoast.showToast(
  //         msg: 'List Created',
  //         toastLength: Toast.LENGTH_SHORT,
  //         gravity: ToastGravity.BOTTOM,
  //       );
  //       Navigator.of(context).pop();
  //     } else {
  //       Fluttertoast.showToast(
  //         msg: resData['message'],
  //         toastLength: Toast.LENGTH_SHORT,
  //         gravity: ToastGravity.BOTTOM,
  //       );
  //     }
  //   }
  //   on DioError catch (e) {
  //     print(e.response?.data);
  //     print(e.response?.headers);
  //   }
  //
  // }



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
              'Create Budget',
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
                                value: initialBudgetAgainst,
                                icon: Icon(
                                  Icons.keyboard_arrow_down,
                                  color: Colors.black,
                                ),
                                items: BudgetAgainstListName.map((String items) {
                                  return DropdownMenuItem(
                                      value: items, child: Text(items));
                                }).toList(),
                                onChanged: (String? newValue) {
                                  setState(() {
                                    initialBudgetAgainst = newValue ?? '';

                                    for (int i = 0;
                                    i < BudgetAgainstListName.length;
                                    i++) {
                                      if (BudgetAgainstListName == BudgetAgainstListName[i]) {
                                        BudgetAgainstId = BudgetAgainstListId[i];
                                      }
                                    }
                                    print(initialBudgetAgainst);
                                    print(BudgetAgainstId);
                                  });
                                },
                              ),
                            ),
                          ),
                          const SizedBox(height: 20.0),
//Cost Center
                          Visibility(
                            visible: initialBudgetAgainst=='Cost Center',
                            child: Container(

                              decoration: BoxDecoration(
                                  color: Colors.white,

                                  borderRadius: BorderRadius.all(Radius.circular(3))
                              ),
                              margin: EdgeInsets.symmetric(horizontal: 0),
                              child: DropdownSearch<String>(
                                items: CostCenterListName,
                                popupProps: PopupProps.menu(
                                  showSearchBox: true,
                                ),
                                dropdownButtonProps: DropdownButtonProps(color: Colors.black,),
                                dropdownDecoratorProps: DropDownDecoratorProps(
                                  textAlignVertical: TextAlignVertical.center,

                                ),
                                onChanged: (value) {
                                  setState(() {
                                    initialCostCenter = value.toString();
                                  });
                                },
                                selectedItem: initialCostCenter,
                              ),
                            ),
                          ),










//Project
                          Visibility(
                            visible: initialBudgetAgainst=='Project',
                            child: Container(

                              decoration: BoxDecoration(
                                  color: Colors.white,

                                  borderRadius: BorderRadius.all(Radius.circular(3))
                              ),
                              margin: EdgeInsets.symmetric(horizontal: 0),
                              child: DropdownSearch<String>(
                                items: ProjectListName,
                                popupProps: PopupProps.menu(
                                  showSearchBox: true,
                                ),
                                dropdownButtonProps: DropdownButtonProps(color: Colors.black,),
                                dropdownDecoratorProps: DropDownDecoratorProps(
                                  textAlignVertical: TextAlignVertical.center,

                                ),
                                onChanged: (value) {
                                  setState(() {
                                    initialProject = value.toString();
                                  });
                                },
                                selectedItem: initialProject,
                              ),
                            ),
                          ),







//Address
                          Visibility(
                            visible: initialBudgetAgainst=='Address',
                            child: Container(
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius:
                                  BorderRadius.all(Radius.circular(3))),
                              margin: EdgeInsets.symmetric(horizontal: 0),
                              child: DropdownSearch<String>(
                                items: addressListName,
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
                                    addressvalue = value.toString();
                                    for (int i = 0;
                                    i < addressListName.length;
                                    i++) {
                                      if (addressvalue ==
                                          addressListName[i]) {
                                        addressId = addressListId[i];
                                      }
                                    }

                                    print(addressId);
                                    print(addressvalue);

                                    // setState(() {
                                    //   cutomerName.text = addressId;
                                    // });
                                  });
                                },
                                selectedItem: addressvalue,
                              ),
                            ),
                          ),









                          const SizedBox(height: 20.0),
                          //Fiscal YEar
                          Container(
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius:
                                BorderRadius.all(Radius.circular(3))),
                            margin: EdgeInsets.symmetric(horizontal: 0),
                            child: DropdownSearch<String>(
                              items: unitListName,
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
                                  initialUnit = value.toString();
                                  for(int i=0;i<unitListName.length;i++){
                                    if(initialUnit==unitListName[i]){
                                      unitId=unitListId[i];
                                    }
                                  }
                                });
                              },
                              selectedItem: initialUnit,
                            ),
                          ),


                          const SizedBox(height: 20.0),


                          Card(
                            elevation: 1,
                            //color: Colors.greenAccent[100],
                            child: SizedBox(
                              width: MediaQuery.of(context).size.width,
                              // height: 500,
                              child: Padding(
                                padding: const EdgeInsets.all(10.0),
                                child: Column(
                                  children: [
                                    //SizedBox
                                    const Align(
                                      alignment: Alignment.topLeft,
                                      child: Text(
                                        'Budget Accounts',
                                        style: TextStyle(
                                          fontSize: 20,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                        ), //Textstyle
                                      ),
                                    ), //Text
                                    const SizedBox(
                                      height: 10,
                                    ), //SizedBox
                                    SingleChildScrollView(
                                        scrollDirection: Axis.horizontal,
                                        child: DataTable(
                                            showCheckboxColumn: false,
                                            sortAscending: true,
                                            border: const TableBorder(
                                              top:  BorderSide(width: 1,color: Colors.grey),
                                              left:  BorderSide(width: 1,color: Colors.grey),
                                              right:  BorderSide(width: 1,color: Colors.grey),
                                              bottom:  BorderSide(width: 1,color: Colors.grey),
                                              verticalInside:  BorderSide(width: 1,color: Colors.grey),

                                            ),
                                            columns: [
                                              DataColumn(
                                                label: Text('No'),
                                              ),
                                              DataColumn(
                                                label: Text('Account'),
                                              ),

                                              DataColumn(
                                                label: Text('Budget Amount'),
                                              ),



                                              DataColumn(
                                                label: IconButton(
                                                  iconSize: 20,
                                                  icon: const Icon(Icons.settings,color: Colors.black26,),
                                                  onPressed: () {
                                                    // ...
                                                  },
                                                ),
                                              ),
                                            ],
                                            rows: _rowList)
                                    ),//Text
                                    const SizedBox(
                                      height: 10,
                                    ),

                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: EdgeInsets.only(top: 30),
                                          child: Container(
                                            // Your Button
                                            height: 40,
                                            width: 100,
                                            child: ElevatedButton(
                                              child: const Text(
                                                'Add',
                                                style: TextStyle(
                                                  fontSize: 15,
                                                  color: Colors.white,
                                                  fontFamily: 'OpenSans',
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                              style: ElevatedButton.styleFrom(
                                                // primary: Colors.purple,
                                                primary: Colors.grey,
                                                shape: RoundedRectangleBorder(
                                                    borderRadius: BorderRadius.circular(25)),
                                              ),
                                              onPressed: () {
                                                setState(() {
                                                  _addRow();
                                                });

                                              },
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 10,),
                                        Padding(
                                          padding: EdgeInsets.only(top: 30),
                                          child: Container(
                                            // Your Button
                                            height: 40,
                                            width: 110,
                                            child: ElevatedButton(
                                              child: const Text(
                                                'Remove',
                                                style: TextStyle(
                                                  fontSize: 15,
                                                  color: Colors.white,
                                                  fontFamily: 'OpenSans',
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                              style: ElevatedButton.styleFrom(
                                                // primary: Colors.purple,
                                                primary: Colors.grey,
                                                shape: RoundedRectangleBorder(
                                                    borderRadius: BorderRadius.circular(25)),
                                              ),
                                              onPressed: () {

                                                setState(() {
                                                  _rowList.removeLast();
                                                  itemData.removeLast();
                                                });

                                              },
                                            ),
                                          ),
                                        ),

                                      ],
                                    )//SizedBox

                                  ],
                                ), //Column
                              ), //Padding
                            ), //SizedBox
                          ),



                          const SizedBox(height: 20.0),
                          Visibility(
                            visible: strCreateStatus,
                            child: Padding(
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
                                        borderRadius:
                                        BorderRadius.circular(25)),
                                  ),
                                  onPressed: () {
                                    //createItem();
                                  },
                                ),
                              ),
                            ),
                          ),
                          Visibility(
                            visible: strEditStatus,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(top: 30),
                                  child: Container(
                                    // Your Button
                                    height: 40,
                                    width: double.infinity,
                                    child: ElevatedButton(
                                      child: const Text(
                                        'Update',
                                        style: TextStyle(
                                          fontSize: 15,
                                          color: Colors.white,
                                          fontFamily: 'OpenSans',
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      style: ElevatedButton.styleFrom(
                                        // primary: Colors.purple,
                                        primary: appColor,
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                            BorderRadius.circular(10)),
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          //updateItem();
                                        });
                                      },
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: 20,
                                ),
                                Padding(
                                  padding: EdgeInsets.only(top: 30),
                                  child: Container(
                                    // Your Button
                                    height: 40,
                                    width: double.infinity,
                                    child: ElevatedButton(
                                      child: const Text(
                                        'Delete',
                                        style: TextStyle(
                                          fontSize: 15,
                                          color: Colors.white,
                                          fontFamily: 'OpenSans',
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      style: ElevatedButton.styleFrom(
                                        // primary: Colors.purple,
                                        primary: Colors.grey,
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                            BorderRadius.circular(10)),
                                      ),
                                      onPressed: () {
                                        setState(() {
                                         // deleteItem();
                                        });
                                      },
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Visibility(
                            visible: strSubmitStatus,
                            child: Padding(
                              padding: EdgeInsets.only(top: 30),
                              child: Container(
                                // Your Button
                                width: double.infinity,
                                height: 45,
                                child: ElevatedButton(
                                  child: const Text(
                                    'Submit',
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
                                   // submitItem();
                                  },
                                ),
                              ),
                            ),
                          ),
                          Visibility(
                            visible: strCancelStatus,
                            child: Padding(
                              padding: EdgeInsets.only(top: 30),
                              child: Container(
                                // Your Button
                                width: double.infinity,
                                height: 45,
                                child: ElevatedButton(
                                  child: const Text(
                                    'Cancel',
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
                                    //cancelItem();
                                  },
                                ),
                              ),
                            ),
                          ),
                          Visibility(
                            visible: strAmmendStatus,
                            child: Padding(
                              padding: EdgeInsets.only(top: 30),
                              child: Container(
                                // Your Button
                                width: double.infinity,
                                height: 45,
                                child: ElevatedButton(
                                  child: const Text(
                                    'Ammend',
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
                                    //  ammendItem();
                                   // createItem();
                                  },
                                ),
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
