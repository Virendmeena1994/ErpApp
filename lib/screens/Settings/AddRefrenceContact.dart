
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:erp_next_app/screens/Items%20And%20Pricing/models/PriceListModel.dart';
import 'package:erp_next_app/screens/Settings/models/LinkNameModel.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../Helpers/constant.dart';
import '../../services/BaseURL.dart';
import '../Items And Pricing/models/CountryModel.dart';
class AddReferenceContact extends StatefulWidget {
  List<Map<String, dynamic>> ReferenceData = [];
  final int? index;
  AddReferenceContact({super.key,required this.ReferenceData, @required this.index});

  @override
  State<AddReferenceContact> createState() => _AddReferenceContactState(this.ReferenceData, this.index);
}

class _AddReferenceContactState extends State<AddReferenceContact> {
  List<Map<String, dynamic>> ReferenceData = [];
  int? index;

  _AddReferenceContactState(this.ReferenceData, this.index);


  // late var LinkDocumentType = TextEditingController(text: "Bank");
  // late var LinkName = TextEditingController(text: "Axis");
  late var LinkTitle = TextEditingController();


  String strToken = '';
  String strCompany = '';
  String strUserID = '';
  bool strEditStatus = false;
  bool strCreateStatus = false;
  var itemNumber;
  bool strEditAddOn=false;
  bool strCreateAddOn=false;
  bool checkPrimaryPhone=false;
  bool checkPrimaryMobile=false;

  bool _isLoading=true;

  String initialListDocumentType = 'Link Document Type';
  String ListDocumentTypeId = '99';

  var ListDocumentTypeName = [
    'Link Document Type',
    'Bank',
    'Bank Account',
    'Company',
    'Customer',
    'Donor',
    'Grant Application',
    'Healthcare Practitioner',
    'Lead',
    'Manufacturer',
    'Member',
    'Patient',
    'Sales Partner',
    'Shareholder',
    'Supplier',
    'Volunteer',
    'Warehouse',
  ];

  var ListDocumentTypeNameId = [
    '99',
  ];




  String initialLinkNameList = 'Link Name';
  String LinkNameId = '99';

  var ListLinkName = [
    'Link Name'
  ];

  var ListLinkNameId = [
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
    print(strToken);
    print(strUserID);
    strEditAddOn = prefs.getBool('editAddOn')??false;
    strCreateAddOn = prefs.getBool('createAddOn') ?? false;


    if(strEditAddOn==true){
      itemNumber = index?.toInt() ?? 0;
      initialListDocumentType=ReferenceData[itemNumber]['link_doctype'];
      initialLinkNameList=ReferenceData[itemNumber]['link_name'];
      LinkTitle.text=ReferenceData[itemNumber]['link_title'];
      // LinkDocumentType.text=ReferenceData[itemNumber]['link_doctype'];
      // LinkName.text=ReferenceData[itemNumber]['link_name'];
      // LinkTitle.text=ReferenceData[itemNumber]['link_title'];

    }

    getLinkName(initialListDocumentType);
    //setState(() {});
  }


  LinkNameModel? linkNameModel;
  Future<void> getLinkName(String documentType) async{
    print(BaseURL.getItems);
    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.getItems+'sid='+strToken+'&doctype=$documentType',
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
        linkNameModel = LinkNameModel.fromJson(response.data);
        setState(() {
          ListLinkName.clear(); // Clear previous names
          ListLinkNameId.clear(); // Clear previous IDs
          ListLinkName.add('Link Name'); // Add default option
          ListLinkNameId.add('99'); // Add default ID
          for(var i=0;i<linkNameModel!.data!.response!.length;i++){
            ListLinkName.add(linkNameModel?.data?.response?[i].name??'');
            //ListLinkNameId.add(linkNameModel?.data?.response?[i].name??'');
            //parentAcctListId.add(linkNameModel?.data?.response?[i].value??'');
            if(initialListDocumentType=='Bank'){
              ListLinkNameId.add(linkNameModel?.data?.response?[i].bankName??'');
            }
            else if(initialListDocumentType=='Customer'){
              ListLinkNameId.add(linkNameModel?.data?.response?[i].customerName??'');
            }
            else if(initialListDocumentType=='Manufacturer'){
              ListLinkNameId.add(linkNameModel?.data?.response?[i].shortName??'');
            }
            else if(initialListDocumentType=='Supplier'){
              ListLinkNameId.add(linkNameModel?.data?.response?[i].supplierName??'');
            }
            else if(initialListDocumentType=='Warehouse'){
              ListLinkNameId.add(linkNameModel?.data?.response?[i].warehouseName??'');
            }
            else{
              ListLinkNameId.add(linkNameModel?.data?.response?[i].name??'');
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
  }




  // Future<void> getPriceListDropdown() async {
  //   print(BaseURL.getPriceListDropdown + 'sid=' + strToken);
  //   Dio dio = Dio();
  //   Response response = await dio.get(
  //     // BaseURL.getItemGroup+'Type=Role&PartyId='+strLoginId,
  //     BaseURL.getPriceListDropdown + 'sid=' + strToken,
  //   );
  //   try {
  //     var resData = response.data['data'];
  //     var strStatus = resData['status'];
  //     print(strStatus);
  //     if (strStatus == 'Success') {
  //       priceListDropdownModel = PriceListDropdownModel.fromJson(response.data);
  //       setState(() {
  //         for (var i = 0;
  //         i < priceListDropdownModel!.data!.response!.length;
  //         i++) {
  //           // unitListId.add(currencyDropdownListModel?.data?.response?[i].label ?? '');
  //           // unitListName.add(currencyDropdownListModel?.data?.response?[i].value ?? '');
  //           priceListNameId
  //               .add(priceListDropdownModel?.data?.response?[i].label ?? '');
  //           priceListName
  //               .add(priceListDropdownModel?.data?.response?[i].value ?? '');
  //         }
  //         _isLoading = false;
  //       });
  //     } else {
  //       setState(() {
  //         _isLoading = false;
  //       });
  //     }
  //   } on DioError catch (e) {
  //     print(e.response?.data);
  //     print(e.response?.headers);
  //   }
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
            title:  Text('Links',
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
                          // Container(
                          //   height: 50,
                          //   child: TextField(
                          //     controller: LinkDocumentType,
                          //     //readOnly: true,
                          //     decoration: InputDecoration(
                          //         border: OutlineInputBorder(
                          //             borderSide: BorderSide(color: kBlackColor)
                          //         ),
                          //         labelText: 'Link Document Type'),
                          //   ),
                          // ),
                          Container(
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius:
                                BorderRadius.all(Radius.circular(3))),
                            margin: EdgeInsets.symmetric(horizontal: 0),
                            child: DropdownSearch<String>(
                              items: ListDocumentTypeName,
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
                                  initialListDocumentType = value.toString();

                                  getLinkName(initialListDocumentType);


                                  for (int i = 0;
                                  i < ListDocumentTypeName.length;
                                  i++) {
                                    if (initialListDocumentType == ListDocumentTypeName[i]) {
                                      ListDocumentTypeId = ListDocumentTypeNameId[i];
                                    }
                                  }

                                  print(ListDocumentTypeId);
                                  print(initialListDocumentType);

                                  // setState(() {
                                  //   cutomerName.text = ListDocumentId;
                                  // });
                                });
                              },
                              selectedItem: initialListDocumentType,
                            ),
                          ),

                          const SizedBox(height: 20.0),

                          // Container(
                          //   height: 50,
                          //   child: TextField(
                          //     controller: LinkName,
                          //     //readOnly: true,
                          //     decoration: InputDecoration(
                          //         border: OutlineInputBorder(
                          //             borderSide: BorderSide(color: kBlackColor)
                          //         ),
                          //         labelText: 'Link Name'),
                          //   ),
                          // ),

                          Container(
                            //price list
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius:
                                BorderRadius.all(Radius.circular(3))),
                            margin: EdgeInsets.symmetric(horizontal: 0),
                            child: DropdownSearch<String>(
                              items: ListLinkName,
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
                                  initialLinkNameList = value.toString();
                                  for (int i = 0;
                                  i < ListLinkName.length;
                                  i++) {
                                    if (initialLinkNameList == ListLinkName[i]) {
                                      LinkNameId = ListLinkNameId[i];
                                    }
                                  }

                                  print(LinkNameId);
                                  print(initialLinkNameList);

                                  setState(() {
                                    LinkTitle.text = LinkNameId;
                                  });
                                });
                              },
                              selectedItem: initialLinkNameList,
                            ),
                          ),


                          const SizedBox(height: 20.0),

                          Container(
                            height: 50,
                            child: TextField(
                              controller: LinkTitle,
                              readOnly: true,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide(color: kBlackColor)
                                  ),
                                  labelText: 'Link Title'),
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
                                  for (int i = 0; i < ReferenceData.length; i++) {
                                    if(i==index){

                                      (ReferenceData[i]['link_doctype']=initialListDocumentType);
                                      (ReferenceData[i]['link_name'] = initialLinkNameList);
                                      // (ReferenceData[i]['link_doctype']=LinkDocumentType.text);
                                      // (ReferenceData[i]['link_name'] = LinkName.text);
                                      (ReferenceData[i]['link_title'] = LinkTitle.text);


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