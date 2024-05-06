import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../Helpers/constant.dart';
import '../../services/BaseURL.dart';

class AddDimensionDefault extends StatefulWidget {
  List<Map<String, dynamic>> DimensionData = [];
  final int? index;
  AddDimensionDefault({super.key,required this.DimensionData, @required this.index});

  @override
  State<AddDimensionDefault> createState() => _AddDimensionDefaultState(this.DimensionData, this.index);
}

class _AddDimensionDefaultState extends State<AddDimensionDefault> {
  List<Map<String, dynamic>> DimensionData = [];
  int? index;
  _AddDimensionDefaultState(this.DimensionData, this.index);



  late var DefDimension = TextEditingController();


  bool checkBS=false;
  bool checkPL=false;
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
      initialUnit=DimensionData[itemNumber]['default_dimension'];
      checkBS=DimensionData[itemNumber]['mandatory_for_bs'];
      checkPL=DimensionData[itemNumber]['mandatory_for_pl'];
      // LinkDocumentType.text=DimensionData[itemNumber]['link_doctype'];
      // LinkName.text=DimensionData[itemNumber]['link_name'];
      // LinkTitle.text=DimensionData[itemNumber]['link_title'];

    }

    //getLinkName(initialListDocumentType);
    setState(() {});
  }
  String initialUnit = 'Default Dimension';
  String unitId = '99';

  var unitListName = [
    'Default Dimension',
  ];

  var unitListId = [
    '99',
  ];
  
  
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
            title:  Text('Dimension Defaults',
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
                          //     controller: DefDimension,
                          //     decoration: InputDecoration(
                          //         border: OutlineInputBorder(
                          //             borderSide: BorderSide(color: kBlackColor)
                          //         ),
                          //         labelText: 'Default Dimension'),
                          //   ),
                          // ),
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
                          SizedBox(height: 20,),
                      Column(
                        children: [
                          CheckboxListTile(
                            checkColor: Colors.white,
                            contentPadding: EdgeInsets.zero,
                            title: Text(
                              "Mandatory For Balance Sheet",
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.black,
                                fontFamily: 'Mulish',
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            value: checkBS,
                            onChanged: (newValue) {
                              setState(() {
                                checkBS = newValue ?? true;
                              });
                            },
                            controlAffinity: ListTileControlAffinity
                                .leading, //  <-- leading Checkbox
                          ),
                          CheckboxListTile(
                            checkColor: Colors.white,
                            contentPadding: EdgeInsets.zero,
                            title: Text(
                              "Mandatory For Profit and Loss Account",
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.black,
                                fontFamily: 'Mulish',
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            value: checkPL,
                            onChanged: (newValue) {
                              setState(() {
                                checkPL = newValue ?? true;
                              });
                            },
                            controlAffinity: ListTileControlAffinity
                                .leading, //  <-- leading Checkbox
                          ),

                        ],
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
                                  for (int i = 0; i < DimensionData.length; i++) {
                                    if(i==index){

                                      (DimensionData[i]['company']='QSS Mobile App');
                                      (DimensionData[i]['default_dimension'] = DefDimension.text);
                                      // (DimensionData[i]['link_doctype']=LinkDocumentType.text);
                                      // (DimensionData[i]['link_name'] = LinkName.text);
                                      (DimensionData[i]['mandatory_for_bs'] = checkBS);
                                      (DimensionData[i]['mandatory_for_pl'] = checkPL);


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
                  ),
                ),
              );
  }
}