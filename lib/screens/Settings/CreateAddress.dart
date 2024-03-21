import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:erp_next_app/screens/Accounts/AddSalesTarget.dart';
import 'package:erp_next_app/screens/Items%20And%20Pricing/models/ItemDetailGroupModel.dart';
import 'package:erp_next_app/screens/Items%20And%20Pricing/models/ItemGroupModel.dart';
import 'package:erp_next_app/screens/Settings/models/WarehouseListModel.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../Helpers/constant.dart';
import '../../helpers/APIService.dart';
import '../../services/BaseURL.dart';
import 'package:http/http.dart' as http;

import '../Items And Pricing/models/CountryModel.dart';
import 'AddRefrenceContact.dart';
import 'models/AddressListModel.dart';
import 'models/ContactReferenceAddModel.dart';

class CreateAddress extends StatefulWidget {
  final AddressListModel? itemGroupModel;
  final int? index;
  const CreateAddress({super.key,@required this.itemGroupModel, @required this.index});

  @override
  State<CreateAddress> createState() => _CreateAddressState(this.itemGroupModel, this.index);
}

class _CreateAddressState extends State<CreateAddress> {
  AddressListModel? itemGroupModel;
  int? index;

  _CreateAddressState(this.itemGroupModel, this.index);

  late var AddName = TextEditingController();
  late var AddressLine = TextEditingController();
  late var CT = TextEditingController();


  String strToken = '';
  String strCompany = '';
  String strUserID = '';
  bool strEditStatus = false;
  bool strCreateStatus = false;
  var itemNumber;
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
      AddName.text = itemGroupModel?.data?.response?[itemNumber].addressTitle ?? "";
      initialAddressType = itemGroupModel?.data?.response?[itemNumber].addressType ?? "";
      AddressLine.text = itemGroupModel?.data?.response?[itemNumber].addressLine1 ?? "";
      CT.text = itemGroupModel?.data?.response?[itemNumber].city ?? "";
      initialUnit = itemGroupModel?.data?.response?[itemNumber].country ?? "";

      getReference();

    }

    print(strEditStatus);
    print(strCreateStatus);
    print(strToken);
    print(strUserID);
    print(strCompany);

    getCountry();
    setState(() {});
  }


  ContactReferenceAddModel? getitemListModel;


  Future<void> getReference() async {

    APIService service=APIService();
    String forname='Address';
    Response response= await service.getDataItem(strToken, strUserID,forname,itemGroupModel?.data?.response?[itemNumber].name??'');
    try {
      getitemListModel = ContactReferenceAddModel.fromJson(response.data);
      //Navigator.pop(context);
      setState(() {
        //  print(response.data);
        print('Check Length');
        print(getitemListModel?.data?.response?.links?.length);
        if(getitemListModel?.data?.response?.links?.length!=0&&getitemListModel?.data?.response?.links?.length!=null){

          int num=getitemListModel?.data?.response?.links?.length??0;


          for(int i=0;i<num;i++){

            ReferenceData.add({
              "link_doctype": getitemListModel?.data?.response?.links?[i].linkDoctype??'',
              "link_name": getitemListModel?.data?.response?.links?[i].linkName??'',
              "link_title":getitemListModel?.data?.response?.links?[i].linkTitle??'',

            });
          }

          _rowListReference.clear();
          setState(() {
            for (int i = 0; i < ReferenceData.length; i++) {
              _rowListReference.add(DataRow(cells: <DataCell>[
                DataCell(Center(child: Text(i.toString()))), //s sno
                DataCell(Center(child: Text(ReferenceData[i]['link_doctype']))),
                DataCell(Center(child: Text(ReferenceData[i]['link_name']))),
                DataCell(Center(child: Text(ReferenceData[i]['link_title']))),
                DataCell(showEditIcon: true, onTap: () async {
                  SharedPreferences prefs = await SharedPreferences.getInstance();
                  prefs.setBool('editAddOn', true);
                  prefs.setBool('createAddOn', false);

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          AddReferenceContact(ReferenceData: ReferenceData, index: i),
                    ),
                  ).then((value) {
                    setState(() {
                      updateReferenceList(i);
                    });
                  });
                }, Center(child: Text('Edit'))),
              ]));
            }
            print(_rowListReference.length);
          });
        }
        else{

          //itemNotFound = false;
        }

      });

    } on DioError catch (e) {
      print(e.response?.data);
      print(e.response?.headers);
    }
  }





  var AddressTypeListName = ['Address Type','Billing','Shipping','Office','Personal','Plant','Postal','Shop','Subsidiary','Warehouse','Current','Permanent','Other'];
  var AddressTypeListId = [
    '99',
  ];

  String initialAddressType = 'Address Type';
  String AddressTypeId = '99';






  bool _isLoading=true;
  CountryModel? countryModel;
  String initialUnit = 'Select Country';
  String unitId = '99';

  var unitListName = [
    'Select Country',
  ];

  var unitListId = [
    '99',
  ];



  Future<void> getCountry() async {
    print(BaseURL.getCountry);
    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.getCountry+'sid='+strToken,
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
        countryModel = CountryModel.fromJson(response.data);
        setState(() {
          for(var i=0;i<countryModel!.data!.response!.length;i++){
            unitListName.add(countryModel?.data?.response?[i].label??'');
            unitListId.add(countryModel?.data?.response?[i].value??'');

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




  bool checkCompanyAddress = false;

  List<DataRow> _rowListReference = [];
  List<Map<String, dynamic>> ReferenceData = [];

  void _addRowReference() {
    ReferenceData.add({
          "link_doctype": "",
          "link_name": "",
          "link_title": "",
        });
    // if (checkCompanyAddress) {
    //   ReferenceData.add({
    //     "link_doctype": "Value from form", // Add values taken from input form
    //     "link_name": "Value from form",
    //     "link_title": "Value from form",
    //   });
    // } else {
    //   // Otherwise, add an empty row
    //   ReferenceData.add({
    //     "link_doctype": "",
    //     "link_name": "",
    //     "link_title": "",
    //   });
    // }

    _rowListReference.clear();
    setState(() {
      for (int i = 0; i < ReferenceData.length; i++) {
        _rowListReference.add(DataRow(cells: <DataCell>[
          DataCell(Center(child: Text(i.toString()))), //s sno
          DataCell(Center(child: Text(ReferenceData[i]['link_doctype']))),
          DataCell(Center(child: Text(ReferenceData[i]['link_name']))),
          DataCell(Center(child: Text(ReferenceData[i]['link_title']))),

          DataCell(showEditIcon: true, onTap: () async {
            SharedPreferences prefs = await SharedPreferences.getInstance();
            prefs.setBool('editAddOn', false);
            prefs.setBool('createAddOn', true);

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    AddReferenceContact(ReferenceData: ReferenceData, index: i),
              ),
            ).then((value) {
              setState(() {
                updateReferenceList(i);
              });
            });
          }, Center(child: Text('Edit'))),
        ]));
      }
      print(_rowListReference.length);
    });
  }
  updateReferenceList(int position) {
    print(ReferenceData);

    setState(() {
      _rowListReference.clear();
      for (int i = 0; i < ReferenceData.length; i++) {
        _rowListReference.add(DataRow(cells: <DataCell>[
          DataCell(Center(child: Text(i.toString()))),
          DataCell(Center(child: Text(ReferenceData[i]['link_doctype']))),
          DataCell(Center(child: Text(ReferenceData[i]['link_name']))),
          DataCell(Center(child: Text(ReferenceData[i]['link_title']))),

          DataCell(showEditIcon: true, onTap: () async {
            SharedPreferences prefs = await SharedPreferences.getInstance();
            prefs.setBool('editAddOn', true);
            prefs.setBool('createAddOn', false);

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    AddReferenceContact(ReferenceData: ReferenceData, index: i),
              ),
            ).then((value) {
              setState(() {
                updateReferenceList(i);
              });
            });
          }, Center(child: Text('Edit'))),
        ]));
      }
    });
  }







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
        "name": itemGroupModel?.data?.response?[itemNumber].name ?? "",
        "doctype": "Address",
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
          msg: 'Address Deleted',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
        Navigator.of(context).pop();
      } else {
        Fluttertoast.showToast(
          msg: "Cannot Delete Address Is Linked",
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

    print(BaseURL.updateAddress);

    var body = {
      "sid": strToken,
      "user_id": strUserID,
      "data": {
        "name": itemGroupModel?.data?.response?[itemNumber].name ?? "",
        "address_title": AddName.text,
        "address_type":initialAddressType,
        "address_line1":AddressLine.text,
        "city":CT.text,
        "country":initialUnit,
        "company": strCompany,
        "links":ReferenceData,


      },
    };
    print(body);

    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.updateAddress,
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
          msg: 'Address Updated',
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

    print(BaseURL.createAddress);

    var body = {
      "sid": strToken,
      "user_id": strUserID,
      "data": {
        "name": itemGroupModel?.data?.response?[itemNumber].name ?? "",
        "address_title": AddName.text,
        "address_type":initialAddressType,
        "address_line1":AddressLine.text,
        "city":CT.text,
        "country":initialUnit,
        "company": strCompany,
        "links":ReferenceData,

      },
    };

    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.createAddress,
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
          msg: 'Address Created',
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
              'Create Address',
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
                          Container(
                            height: 50,
                            child: TextField(
                              controller: AddName,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide:
                                      BorderSide(color: kBlackColor)),
                                  labelText: 'Address Title'),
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
                                value: initialAddressType,
                                icon: Icon(
                                  Icons.keyboard_arrow_down,
                                  color: Colors.black,
                                ),
                                items: AddressTypeListName.map((String items) {
                                  return DropdownMenuItem(
                                      value: items, child: Text(items));
                                }).toList(),
                                onChanged: (String? newValue) {
                                  setState(() {
                                    initialAddressType = newValue ?? '';

                                    for (int i = 0;
                                    i < AddressTypeListName.length;
                                    i++) {
                                      if (AddressTypeListName == AddressTypeListName[i]) {
                                        AddressTypeId = AddressTypeListId[i];
                                      }
                                    }
                                    print(initialAddressType);
                                    print(AddressTypeId);
                                  });
                                },
                              ),
                            ),
                          ),

                          const SizedBox(height: 20.0),
                          Container(
                            height: 50,
                            child: TextField(
                              controller: AddressLine,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide:
                                      BorderSide(color: kBlackColor)),
                                  labelText: 'Address Line'),
                            ),
                          ),

                          const SizedBox(height: 20.0),
                          Container(
                            height: 50,
                            child: TextField(
                              controller: CT,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide:
                                      BorderSide(color: kBlackColor)),
                                  labelText: 'City/Town'),
                            ),
                          ),


                          const SizedBox(height: 20.0),






//Country
                          Container(

                            decoration: BoxDecoration(
                                color: Colors.white,

                                borderRadius: BorderRadius.all(Radius.circular(3))
                            ),
                            margin: EdgeInsets.symmetric(horizontal: 0),
                            child: DropdownSearch<String>(
                              items: unitListName,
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
                                        'Reference',
                                        style: TextStyle(
                                          fontSize: 20,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                        ), //Textstyle
                                      ),
                                    ), //Text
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
                                    //         if (checkCompanyAddress && ReferenceData.isEmpty) {
                                    //           // Automatically add a row if the checkbox is checked and no rows exist
                                    //           _addRowReference();
                                    //         } else if (!checkCompanyAddress) {
                                    //           // Clear both lists if the checkbox is unchecked
                                    //           ReferenceData.clear();
                                    //           _rowListReference.clear();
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
                                        'Links',
                                        style: TextStyle(
                                          fontSize: 15,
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
                                                  child: Text('Link Document Type'),
                                                ),
                                              ),
                                              DataColumn(
                                                label: Text('Link Name'),
                                              ),
                                              DataColumn(
                                                label: Text('Link Title'),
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
                                            rows: _rowListReference)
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
                                                  _addRowReference();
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
                                                  _rowListReference.removeLast();
                                                  ReferenceData.removeLast();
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
                                    'Add Address',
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
