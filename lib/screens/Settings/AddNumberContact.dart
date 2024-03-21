
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../Helpers/constant.dart';

class AddNumberContact extends StatefulWidget {
  List<Map<String, dynamic>> ContactData = [];
  final int? index;
  AddNumberContact({super.key,required this.ContactData, @required this.index});

  @override
  State<AddNumberContact> createState() => _AddNumberContactState(this.ContactData, this.index);
}

class _AddNumberContactState extends State<AddNumberContact> {
  List<Map<String, dynamic>> ContactData = [];
  int? index;

  _AddNumberContactState(this.ContactData, this.index);

  late var number = TextEditingController();

  var itemNumber;
  bool strEditAddOn=false;
  bool strCreateAddOn=false;
  bool checkPrimaryPhone=false;
  bool checkPrimaryMobile=false;


  @override
  void initState() {
    super.initState();
    getStringValuesSF();

  }


  getStringValuesSF() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    //Return String

    strEditAddOn = prefs.getBool('editAddOn')??false;
    strCreateAddOn = prefs.getBool('createAddOn') ?? false;
    itemNumber = index?.toInt() ?? 0;

    if(strEditAddOn==true){
      number.text=ContactData[itemNumber]['number'];

    }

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
            title:  Text('Email ID',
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

                          Container(
                            height: 50,
                            child: TextField(
                              controller: number,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide(color: kBlackColor)
                                  ),
                                  labelText: ' Email ID'),
                            ),
                          ),



                          const SizedBox(height: 20.0),

                          CheckboxListTile(
                            checkColor:Colors.white,
                            contentPadding: EdgeInsets.zero,
                            title: Text(
                              "Is Primary Phone",
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.black,
                                fontFamily: 'Mulish',
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            value: checkPrimaryPhone,
                            onChanged: (newValue) {
                              setState(() {
                                checkPrimaryPhone = newValue ?? true;
                              });
                            },
                            controlAffinity: ListTileControlAffinity
                                .leading, //  <-- leading Checkbox
                          ),



                          const SizedBox(height: 20.0),

                          CheckboxListTile(
                            checkColor:Colors.white,
                            contentPadding: EdgeInsets.zero,
                            title: Text(
                              "Is Primary Mobile",
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.black,
                                fontFamily: 'Mulish',
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            value: checkPrimaryMobile,
                            onChanged: (newValue) {
                              setState(() {
                                checkPrimaryMobile = newValue ?? true;
                              });
                            },
                            controlAffinity: ListTileControlAffinity
                                .leading, //  <-- leading Checkbox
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
                                  for (int i = 0; i < ContactData.length; i++) {
                                    if(i==index){

                                      (ContactData[i]['number']=number.text);
                                      (ContactData[i]['is_primary_phone'] = checkPrimaryPhone);
                                      (ContactData[i]['is_primary_mobile'] = checkPrimaryMobile);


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
