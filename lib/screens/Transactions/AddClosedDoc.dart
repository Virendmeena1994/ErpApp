import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../Helpers/constant.dart';
import '../../services/BaseURL.dart';

class AddClosedDoc extends StatefulWidget {
  List<Map<String, dynamic>> ClosedDocData = [];
  final int? index;
  AddClosedDoc({super.key,required this.ClosedDocData, @required this.index});

  @override
  State<AddClosedDoc> createState() => _AddClosedDocState(this.ClosedDocData,this.index);
}

class _AddClosedDocState extends State<AddClosedDoc> {
  List<Map<String, dynamic>> ClosedDocData = [];
  int? index;

  _AddClosedDocState(this.ClosedDocData, this.index);

  bool checkClosed = false;
  String strToken = '';
  String strCompany = '';
  String strUserID = '';
  bool strEditStatus = false;
  bool strCreateStatus = false;
  var itemNumber;
  bool strEditAddOn = false;
  bool strCreateAddOn = false;
  bool checkPrimaryPhone = false;
  bool checkPrimaryMobile = false;

  bool _isLoading = true;

  String initialUnit = 'Document Type';
  String unitId = '99';

  var unitListName = [
    'Document Type',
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
    // Return String
    strToken = prefs.getString('userToken') ?? '';
    strUserID = prefs.getString('strUserID') ?? '';
    print(strToken);
    print(strUserID);
    strEditAddOn = prefs.getBool('editAddOn') ?? false;
    strCreateAddOn = prefs.getBool('createAddOn') ?? false;
    //itemNumber = index?.toInt() ?? 0;

    if (strEditAddOn == true) {
      itemNumber = index?.toInt() ?? 0;
      initialUnit = ClosedDocData[itemNumber]['document_type']??'Document Type';
      checkClosed = ClosedDocData[itemNumber]['closed'];
      // if (ClosedDocData[itemNumber]['closed'] == 1) {
      //   checkClosed = true;
      // } else {
      //   checkClosed = false;
      // }

      print('checkClosed initialized: $checkClosed');

    }
    print('$itemNumber  $initialUnit == $checkClosed');
   // print(initialUnit);
    setState(() {});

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
            'Closed Document',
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
                      child: Column(
                        children: [
                          // DocumentType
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
                              dropdownButtonProps:
                              DropdownButtonProps(color: Colors.black),
                              dropdownDecoratorProps:
                              DropDownDecoratorProps(
                                textAlignVertical: TextAlignVertical.center,
                              ),
                              onChanged: (value) {
                                setState(() {
                                  initialUnit = value.toString();
                                });
                              },
                              selectedItem: initialUnit.isNotEmpty ? initialUnit : 'Document Type',
                              // selectedItem: initialUnit,
                            ),
                          ),
                          const SizedBox(height: 20.0),
                          Column(
                            children: [
                              CheckboxListTile(
                                title: Text(
                                  "Closed",
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.black,
                                    fontFamily: 'Mulish',
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                value: checkClosed, // Ensure value is bound to checkClosed
                                onChanged: (newValue) {
                                  setState(() {
                                    checkClosed = newValue ?? true; // Update checkClosed
                                    print('checkClosed value: $checkClosed');
                                  });
                                },
                                controlAffinity: ListTileControlAffinity.leading,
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
                                  primary: kBlackColor,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(25)),
                                ),
                                onPressed: () {
                                  for (int i = 0; i < ClosedDocData.length; i++) {
                                    if (i == index) {
                                      (ClosedDocData[i]['document_type'] =
                                          initialUnit);
                                       (ClosedDocData[i]['closed'] = checkClosed);
                                      //ClosedDocData[i]['closed'] = checkClosed ? 1 : 0;
                                    }
                                  }

                                  Navigator.pop(context);
                                },
                              ),
                            ),
                          ),
                        ],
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
