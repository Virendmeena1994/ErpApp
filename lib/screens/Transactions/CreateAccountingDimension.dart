import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:erp_next_app/screens/Transactions/Model/AccountingDimensionModel.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../Helpers/constant.dart';
import '../../helpers/APIService.dart';
import '../../services/BaseURL.dart';
import 'AddDimensionDefault.dart';
import 'Model/AccountingDimensionTableModel.dart';
class CreateAccountingDimension extends StatefulWidget {
  final AccountingDimensionModel? accountingDimensionModel;
  final int? index;

  const CreateAccountingDimension({super.key, @required this.accountingDimensionModel,@required this.index});

  @override
  State<CreateAccountingDimension> createState() => _CreateAccountingDimensionState(this.accountingDimensionModel,this.index);
}

class _CreateAccountingDimensionState extends State<CreateAccountingDimension> {
  AccountingDimensionModel? accountingDimensionModel;
  int? index;
  _CreateAccountingDimensionState(this.accountingDimensionModel,this.index);


  late var DimensionName = TextEditingController();

  String strToken = '';
  String strCompany = '';
  String strUserID = '';
  bool strEditStatus = false;
  bool strCreateStatus = false;
  var itemNumber;

  bool _isLoading=true;


  String initialUnit = 'Reference Document Type';
  String unitId = '99';

  var unitListName = [
    'Reference Document Type',"About Us Settings", "About Us Team Member", "Academic Term", "Academic Year", "Access Log", "Account", "Accounting Dimension Filter", "Accounting Period", "Accounts Settings", "Activity Cost", "Activity Log", "Activity Type", "Additional Salary", "Address", "Address Template", "Advance Tax", "Advance Taxes and Charges", "Agriculture Analysis Criteria", "Agriculture Task", "Allowed Dimension", "Allowed To Transact With", "Amazon MWS Settings", "Antibiotic", "Applicable On Account", "Appointment", "Appointment Booking Settings", "Appointment Booking Slots", "Appointment Letter", "Appointment Letter Template", "Appointment Letter content", "Appointment Type", "Appointment Type Service Item", "Appraisal", "Appraisal Goal", "Appraisal Template", "Appraisal Template Goal", "Article", "Assessment Criteria", "Assessment Criteria Group", "Assessment Group", "Assessment Plan", "Assessment Plan Criteria", "Assessment Result", "Assessment Result Detail", "Assessment Result Tool", "Asset", "Asset Category", "Asset Category Account", "Asset Finance Book", "Asset Maintenance", "Asset Maintenance Log", "Asset Maintenance Task", "Asset Maintenance Team", "Asset Movement", "Asset Movement Item", "Asset Repair", "Asset Repair Consumed Item", "Asset Value Adjustment", "Assignment Rule", "Assignment Rule Day", "Assignment Rule User", "Attendance", "Attendance Request", "Authorization Control", "Authorization Rule", "Auto Email Report", "Auto Repeat", "Auto Repeat Day", "Availability Of Slots", "BOM", "BOM Explosion Item", "BOM Item", "BOM Operation", "BOM Scrap Item", "BOM Update Batch", "BOM Update Log", "BOM Update Tool", "BOM Website Item", "BOM Website Operation", "Bank", "Bank Account", "Bank Account Subtype", "Bank Account Type", "Bank Clearance", "Bank Clearance Detail", "Bank Guarantee", "Bank Reconciliation Tool", "Bank Statement Import", "Bank Transaction", "Bank Transaction Mapping", "Bank Transaction Payments", "Batch", "Bin", "Blanket Order", "Blanket Order Item", "Block Module", "Blog Category", "Blog Post", "Blog Settings"

  ];

  var unitListId = [
    '99',
  ];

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
    strCompany = prefs.getString('company') ?? '';
    strEditStatus = prefs.getBool('editStatus') ?? false;
    strCreateStatus = prefs.getBool('createStatus') ?? false;

    if (strEditStatus == true) {
      itemNumber = index?.toInt() ?? 0;
      DimensionName.text = accountingDimensionModel?.data?.response?[itemNumber].name ?? "";

      initialUnit = accountingDimensionModel?.data?.response?[itemNumber].documentType ?? "";

      getDimensionDefaultTable();

    }

    print(strEditStatus);
    print(strCreateStatus);
    print(strToken);
    print(strUserID);
    print(strCompany);

    setState(() {});
  }

  AccountingDimensionTableModel? accountingDimensionTableModel;
  Future<void> getDimensionDefaultTable() async {

    APIService service=APIService();
    String forname='Accounting Dimension';
    Response response= await service.getDataItem(strToken, strUserID,forname,accountingDimensionModel?.data?.response?[itemNumber].name??'');
    try {
      accountingDimensionTableModel = AccountingDimensionTableModel.fromJson(response.data);
      //Navigator.pop(context);
      setState(() {
        //  print(response.data);
        print('Check Length');
        print(accountingDimensionTableModel?.data?.response?.dimensionDefaults?.length);
        if(accountingDimensionTableModel?.data?.response?.dimensionDefaults?.length!=0&&accountingDimensionTableModel?.data?.response?.dimensionDefaults?.length!=null){
          _isLoading = false;
          int num=accountingDimensionTableModel?.data?.response?.dimensionDefaults?.length??0;
          

          for(int i=0;i<num;i++){
            
            DimensionData.add({
              "company": accountingDimensionTableModel?.data?.response?.dimensionDefaults?[i].company??'',
              "default_dimension": accountingDimensionTableModel?.data?.response?.dimensionDefaults?[i].defaultDimension??'',
              "mandatory_for_bs":accountingDimensionTableModel?.data?.response?.dimensionDefaults?[i].mandatoryForBs == 1,
              "mandatory_for_pl":accountingDimensionTableModel?.data?.response?.dimensionDefaults?[i].mandatoryForPl == 1,


            });
          }

          rowListDimension.clear();
          setState(() {
            for (int i = 0; i < DimensionData.length; i++) {
              rowListDimension.add(DataRow(cells: <DataCell>[
                DataCell(Center(child: Text(i.toString()))), //s sno
                DataCell(Center(child: Text(DimensionData[i]['company']))),
                DataCell(Center(child: Text(DimensionData[i]['default_dimension']))),
                DataCell(
                  Center(
                    child: Checkbox(
                      value: DimensionData[i]['mandatory_for_bs']??false,
                      onChanged: (value) {
                        setState(() {
                          DimensionData[i]['mandatory_for_bs'] = value;
                        });
                      },
                    ),
                  ),
                ),
                DataCell(
                  Center(
                    child: Checkbox(
                      value: DimensionData[i]['mandatory_for_pl']??false,
                      onChanged: (value) {
                        setState(() {
                          DimensionData[i]['mandatory_for_pl'] = value;
                        });
                      },
                    ),
                  ),
                ),

                DataCell(showEditIcon: true, onTap: () async {
                  SharedPreferences prefs = await SharedPreferences.getInstance();
                  prefs.setBool('editAddOn', true);
                  prefs.setBool('createAddOn', false);

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          AddDimensionDefault(DimensionData: DimensionData, index: i),
                    ),
                  ).then((value) {
                    setState(() {
                      updateDimensionList(i);
                    });
                  });
                }, Center(child: Text('Edit'))),
              ]));
            }
            print(rowListDimension.length);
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





  List<DataRow> rowListDimension = [];
  List<Map<String, dynamic>> DimensionData = [];

  void _addRowDimension() {
    DimensionData.add({
      "company": "QSS Mobile App",
      "reference_document": "",
      "default_dimension": "",
      "mandatory_for_bs": false, // Initialize with false
      "mandatory_for_pl": false, // Initialize with false
    });

    rowListDimension.clear();
    setState(() {
      for (int i = 0; i < DimensionData.length; i++) {
        rowListDimension.add(DataRow(cells: <DataCell>[
          DataCell(Center(child: Text(i.toString()))), //s sno
          DataCell(Center(child: Text(DimensionData[i]['company']))),
          DataCell(Center(child: Text(DimensionData[i]['default_dimension']))),
          DataCell(
            Center(
              child: Checkbox(
                value: DimensionData[i]['mandatory_for_bs']??false,
                onChanged: (value) {
                  setState(() {
                    DimensionData[i]['mandatory_for_bs'] = value;
                  });
                },
              ),
            ),
          ),
          DataCell(
            Center(
              child: Checkbox(
                value: DimensionData[i]['mandatory_for_pl']??false,
                onChanged: (value) {
                  setState(() {
                    DimensionData[i]['mandatory_for_pl'] = value;
                  });
                },
              ),
            ),
          ),
          DataCell(
            showEditIcon: true,
            onTap: () async {
              SharedPreferences prefs = await SharedPreferences.getInstance();
              prefs.setBool('editAddOn', false);
              prefs.setBool('createAddOn', true);

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AddDimensionDefault(
                    DimensionData: DimensionData,
                    index: i,
                  ),
                ),
              ).then((value) {
                setState(() {
                  updateDimensionList(i);
                });
              });
            },
            Center(child: Text('Edit')),
          ),
        ]));
      }
      print(rowListDimension.length);
    });
  }

  updateDimensionList(int position) {
    print(DimensionData);

    setState(() {
      rowListDimension.clear();
      for (int i = 0; i < DimensionData.length; i++) {
        rowListDimension.add(DataRow(cells: <DataCell>[
          DataCell(Center(child: Text(i.toString()))),
          DataCell(Center(child: Text(DimensionData[i]['company']))),
          DataCell(Center(child: Text(DimensionData[i]['default_dimension']))),
          DataCell(
            Center(
              child: Checkbox(
                value: DimensionData[i]['mandatory_for_bs']??false,
                onChanged: (value) {
                  setState(() {
                    DimensionData[i]['mandatory_for_bs'] = value;
                  });
                },
              ),
            ),
          ),
          DataCell(
            Center(
              child: Checkbox(
                value: DimensionData[i]['mandatory_for_pl']??false,
                onChanged: (value) {
                  setState(() {
                    DimensionData[i]['mandatory_for_pl'] = value;
                  });
                },
              ),
            ),
          ),
          DataCell(
            showEditIcon: true,
            onTap: () async {
              SharedPreferences prefs = await SharedPreferences.getInstance();
              prefs.setBool('editAddOn', true);
              prefs.setBool('createAddOn', false);

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AddDimensionDefault(
                    DimensionData: DimensionData,
                    index: i,
                  ),
                ),
              ).then((value) {
                setState(() {
                  updateDimensionList(i);
                });
              });
            },
            Center(child: Text('Edit')),
          ),
        ]));
      }
    });
  }


  // Future<void> getReferenceDocumentType() async {
  //   // print(BaseURL.getCountry);
  //   Dio dio = Dio();
  //   Response response = await dio.post(
  //       BaseURL.getCountry+'sid='+strToken,
  //       options: Options(
  //         followRedirects: false,
  //         validateStatus: (status) {
  //           return status! < 500;
  //         },
  //       )
  //   );
  //   try{
  //     print(response.data);
  //     var resData = response.data['data'];
  //     var strStatus = resData['status'];
  //     print(strStatus);
  //     if (strStatus == 'Success') {
  //       countryModel = CountryModel.fromJson(response.data);
  //       setState(() {
  //         for(var i=0;i<countryModel!.data!.response!.length;i++){
  //           unitListName.add(countryModel?.data?.response?[i].label??'');
  //           unitListId.add(countryModel?.data?.response?[i].value??'');
  //
  //         }
  //         _isLoading = false;
  //       });
  //     } else {
  //       setState(() {
  //         _isLoading = false;
  //       });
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

    print(BaseURL.deleteItem);

    var body = {
      "sid": strToken,
      "user_id": strUserID,
      "data": {
        "name": accountingDimensionModel?.data?.response?[itemNumber].name ?? "",
        "doctype": "Accounting Dimension",
      },
    };
    print(body);

    Dio dio = Dio();
    Response response = await dio.delete(BaseURL.deleteItem,
        data: jsonEncode(body),
        options: Options(
          followRedirects: false,
          validateStatus: (status) {
            return status! < 500;
          },
        ));
    try {
      var resData = response.data['data'];
      print(resData);
      var strStatus = resData['status'];
      var strMessage = resData['message'];
      print(strStatus);
      print(strMessage);
      Navigator.pop(context);
      if (strStatus == 'Success') {
        Fluttertoast.showToast(
          msg: 'Accounting Dimension Deleted',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
        Navigator.of(context).pop();
      } else {
        Fluttertoast.showToast(
          msg: "Cannot Delete Accounting Dimension Is Linked",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
      }
    } on DioError catch (e) {
      Navigator.pop(context);
      print(e.message);
    }
  }

  Future<void> updateItem() async {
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

    print(BaseURL.updateAccountingDimension);

    var body = {
      "sid": strToken,
      "user_id": strUserID,
      "data": {
        "name": accountingDimensionModel?.data?.response?[itemNumber].name ?? "",
        // "document_type": initialUnit,
        // "label":DimensionName.text,

        //"company": strCompany,
        "dimension_defaults":DimensionData,


      },
    };
    print(body);

    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.updateAccountingDimension,
        data: jsonEncode(body),
        options: Options(
          followRedirects: false,
          validateStatus: (status) {
            return status! < 500;
          },
        )
    );
    try {
      Navigator.pop(context);
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        Fluttertoast.showToast(
          msg: 'Accounting Dimension Updated',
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
    } on DioError catch (e) {
      print(e.response?.data);
      print(e.response?.headers);
    }
  }




  Future<void> createGroup() async {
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

    print(BaseURL.createAccountingDimension);

    var body = {
      "sid": strToken,
      "user_id": strUserID,
      "data": {
        "name": accountingDimensionModel?.data?.response?[itemNumber].name ?? "",
        "document_type": initialUnit,
        "label":DimensionName.text,
        // "address_line1":AddressLine.text,
        // "city":CT.text,
        // "country":initialUnit,
        //"company": strCompany,
        "dimension_defaults":DimensionData,

      },
    };

    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.createAccountingDimension,
        data: jsonEncode(body),
        options: Options(
          followRedirects: false,
          validateStatus: (status) {
            return status! < 500;
          },
        )
    );
    try {
      Navigator.pop(context);
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        Fluttertoast.showToast(
          msg: 'Accounting Dimension Created',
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
    } on DioError catch (e) {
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
              'Create Accounting Dimension',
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
                            top: 20.0, left: 20.0, right: 20.0, bottom: 20.0),
                        child: Column(children: [



//Country
                          Container(

                            decoration: BoxDecoration(
                                color: Colors.white,

                                borderRadius: BorderRadius.all(Radius.circular(3))
                            ),
                            margin: EdgeInsets.symmetric(horizontal: 0),
                            child: DropdownSearch<String>(
                              items: //["About Us Settings", "About Us Team Member", "Academic Term", "Academic Year", "Access Log", "Account", "Accounting Dimension Filter", "Accounting Period", "Accounts Settings", "Activity Cost", "Activity Log", "Activity Type", "Additional Salary", "Address", "Address Template", "Advance Tax", "Advance Taxes and Charges", "Agriculture Analysis Criteria", "Agriculture Task", "Allowed Dimension", "Allowed To Transact With", "Amazon MWS Settings", "Antibiotic", "Applicable On Account", "Appointment", "Appointment Booking Settings", "Appointment Booking Slots", "Appointment Letter", "Appointment Letter Template", "Appointment Letter content", "Appointment Type", "Appointment Type Service Item", "Appraisal", "Appraisal Goal", "Appraisal Template", "Appraisal Template Goal", "Article", "Assessment Criteria", "Assessment Criteria Group", "Assessment Group", "Assessment Plan", "Assessment Plan Criteria", "Assessment Result", "Assessment Result Detail", "Assessment Result Tool", "Asset", "Asset Category", "Asset Category Account", "Asset Finance Book", "Asset Maintenance", "Asset Maintenance Log", "Asset Maintenance Task", "Asset Maintenance Team", "Asset Movement", "Asset Movement Item", "Asset Repair", "Asset Repair Consumed Item", "Asset Value Adjustment", "Assignment Rule", "Assignment Rule Day", "Assignment Rule User", "Attendance", "Attendance Request", "Authorization Control", "Authorization Rule", "Auto Email Report", "Auto Repeat", "Auto Repeat Day", "Availability Of Slots", "BOM", "BOM Explosion Item", "BOM Item", "BOM Operation", "BOM Scrap Item", "BOM Update Batch", "BOM Update Log", "BOM Update Tool", "BOM Website Item", "BOM Website Operation", "Bank", "Bank Account", "Bank Account Subtype", "Bank Account Type", "Bank Clearance", "Bank Clearance Detail", "Bank Guarantee", "Bank Reconciliation Tool", "Bank Statement Import", "Bank Transaction", "Bank Transaction Mapping", "Bank Transaction Payments", "Batch", "Bin", "Blanket Order", "Blanket Order Item", "Block Module", "Blog Category", "Blog Post", "Blog Settings"],
                              unitListName,
                              popupProps: PopupProps.menu(
                                showSearchBox: true,
                              ),
                              dropdownButtonProps: DropdownButtonProps(color: Colors.black,),
                              dropdownDecoratorProps: DropDownDecoratorProps(
                                textAlignVertical: TextAlignVertical.center,

                              ),
                              onChanged: (value) {
                                setState(() {
                                  initialUnit = value.toString();
                                  DimensionName.text=initialUnit;
                                });
                              },
                              selectedItem: initialUnit,
                            ),
                          ),
                          const SizedBox(height: 20.0),

                          Container(
                            height: 50,
                            child: TextField(
                              controller: DimensionName,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide:
                                      BorderSide(color: kBlackColor)),
                                  labelText: 'Dimension Name'),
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
                                    //SizedBox//Text
                                    // const SizedBox(
                                    //   height: 10,
                                    // ),
                                    //
                                    //  Align(
                                    //   alignment: Alignment.topLeft,
                                    //   child: CheckboxListTile(
                                    //     checkColor:Colors.white,
                                    //     contentPadding: EdgeInsets.zero,
                                    //     title: Text(
                                    //       "Is Your Company Address",
                                    //       style: TextStyle(
                                    //         fontSize: 15,
                                    //         color: Colors.black,
                                    //         fontFamily: 'Mulish',
                                    //         fontWeight: FontWeight.w700,
                                    //       ),
                                    //     ),
                                    //     value: checkCompanyAddress,
                                    //     onChanged: (newValue) {
                                    //       setState(() {
                                    //         checkCompanyAddress = newValue ?? true;
                                    //         if (checkCompanyAddress && DimensionData.isEmpty) {
                                    //           // Automatically add a row if the checkbox is checked and no rows exist
                                    //           _addRowDimension();
                                    //         } else if (!checkCompanyAddress) {
                                    //           // Clear both lists if the checkbox is unchecked
                                    //           DimensionData.clear();
                                    //           rowListDimension.clear();
                                    //         }
                                    //       });
                                    //     },
                                    //     controlAffinity: ListTileControlAffinity
                                    //         .leading, //  <-- leading Checkbox
                                    //   ),
                                    // ),

                                    const Align(
                                      alignment: Alignment.topLeft,
                                      child: Text(
                                        'Dimension Defaults',
                                        style: TextStyle(
                                          fontSize: 17,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                        ), //Textstyle
                                      ),
                                    ), //Text
                                    const SizedBox(
                                      height: 10,
                                    ),//SizedBox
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
                                                label: Container(
                                                  child: Text('Company'),
                                                ),
                                              ),
                                              DataColumn(
                                                label: Text('Default Dimension'),
                                              ),
                                              DataColumn(
                                                label: Text('Mandatory For Balance Sheet'),
                                              ),
                                              DataColumn(
                                                label: Text('Mandatory For Profit and Loss Account'),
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
                                            rows: rowListDimension)
                                    ),//Text
                                    const SizedBox(
                                      height: 10,
                                    ),

                                    Row(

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
                                                  _addRowDimension();
                                                });

                                              },
                                            ),
                                          ),
                                        ),
                                        const SizedBox(
                                          width: 10,
                                        ),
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
                                                  rowListDimension.removeLast();
                                                  DimensionData.removeLast();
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
                                    'Create Accounting Dimension',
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
                                    createGroup();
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
                                          updateItem();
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
                                          deleteItem();
                                        });
                                      },
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )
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
