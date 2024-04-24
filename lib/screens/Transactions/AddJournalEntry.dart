
import 'package:date_format/date_format.dart';
import 'package:dio/dio.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:erp_next_app/screens/Transactions/Model/BankAccountModel.dart';
import 'package:erp_next_app/screens/Transactions/Model/BankListModel.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:group_radio_button/group_radio_button.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../helpers/constant.dart';
import '../../services/BaseURL.dart';
import '../Accounts/models/ParentAccountListModel.dart';
import '../Items And Pricing/models/ItemGroupModel.dart';
import '../Items And Pricing/models/ItemUnit.dart';
import 'Model/PartyTypeModel.dart';

class AddJournalEntry extends StatefulWidget {
  List<Map<String, dynamic>> itemData = [];
  final int? index;

    AddJournalEntry({Key? key,required this.itemData, @required this.index}) : super(key: key);

  @override
  _AddJournalEntry createState() => _AddJournalEntry(this.itemData, this.index);
}

class _AddJournalEntry extends State<AddJournalEntry> {


  List<Map<String, dynamic>> itemData = [];
  int? index;

  _AddJournalEntry(this.itemData, this.index);

  late var accountBal = TextEditingController();
  late var partyBal = TextEditingController();
  late var debit = TextEditingController();
  late var credit = TextEditingController();
  var itemNumber;
  String strToken = '';
  String strUserID = '';
  bool strEditAddOn=false;
  bool strCreateAddOn=false;

  String initialParentAcct = 'Account';
  String ParentAcctId = '99';
  ParentAccountListModel? accountModel;
  PartyTypeModel? partyTypeModel;
  BankAccountModel? bankModel;


  var parentAcctListName = [
    'Account',
  ];

  var parentAcctListId = [
    '99',
  ];

  String initialUnit = 'Bank Account';
  String unitId = '99';

  var unitListName = [
    'Bank Account',
  ];

  var unitListId = [
    '99'
  ];
  ItemGroupModel? itemGroupModel;


  ItemUnit? itemUnit;
  String initialUom = 'Party';
  String uomId = '99';
  var uomCodeName = [
    'Party',
  ];

  var uomCodeListId = [
    '99',
  ];


  String initialItem = 'Party Type';
  String itemId = '99';

  var itemCodeName = [
    'Party Type',
  ];

  var itemCodeListId = [
    '99',
  ];
  late var itemName = TextEditingController();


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
      initialParentAcct=itemData[itemNumber]['account'];
      initialUnit=itemData[itemNumber]['bank_account'];
      initialItem=itemData[itemNumber]['party_type'];
      initialUom=itemData[itemNumber]['party'];
      accountBal.text=itemData[itemNumber]['balance'].toString();
      partyBal.text=itemData[itemNumber]['party_balance'].toString();
      debit.text=itemData[itemNumber]['debit'].toString();
      credit.text=itemData[itemNumber]['credit'].toString();

    }

    getParentAcct();
    getBank();
    getPartyType();
  //  getUnits();
    setState(() {});
  }

  Future<void> getParentAcct() async {
    print(BaseURL.getShippingAccount);
    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.getShippingAccount+'sid='+strToken+'&filters=[["company","=","QSS Mobile App"],["is_group","=","0"]]',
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
        accountModel = ParentAccountListModel.fromJson(response.data);
        setState(() {
          for(var i=0;i<accountModel!.data!.response!.length;i++){
            parentAcctListName.add(accountModel?.data?.response?[i].label??'');
            parentAcctListId.add(accountModel?.data?.response?[i].value??'');

          }

        });
      } else {
        setState(() {

        });
      }
    }
    on DioError catch (e) {
      print(e.response?.data);
      print(e.response?.headers);
    }

  }
  Future<void> getBank() async {
    print(BaseURL.getBankAccount);
    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.getBankAccount+'sid='+strToken,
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
        bankModel = BankAccountModel.fromJson(response.data);
        setState(() {
          for(var i=0;i<bankModel!.data!.response!.length;i++){
            unitListName.add(bankModel?.data?.response?[i].label??'');
            unitListId.add(bankModel?.data?.response?[i].value??'');

          }

        });
      } else {
        setState(() {

        });
      }
    }
    on DioError catch (e) {
      print(e.response?.data);
      print(e.response?.headers);
    }

  }

  Future<void> getPartyType() async {
    print(BaseURL.getPartyType);
    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.getPartyType+'sid='+strToken,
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
        partyTypeModel = PartyTypeModel.fromJson(response.data);
        setState(() {
          for(var i=0;i<partyTypeModel!.data!.response!.length;i++){
            itemCodeName.add(partyTypeModel?.data?.response?[i].label??'');
            itemCodeListId.add(partyTypeModel?.data?.response?[i].value??'');

          }

        });
      } else {
        setState(() {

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
            title:  Text('Journal Entry',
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
                                child:  Container(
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
                              ),
                              SizedBox(width: 10),
                              Expanded(child:   Container(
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

                                    });
                                  },
                                  selectedItem: initialUnit,
                                ),
                              ),)

                            ],
                          ),
                          const SizedBox(height: 20.0),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,

                            children: [
                              Expanded(
                                child:   Container(

                                  decoration: BoxDecoration(
                                      color: Colors.white,

                                      borderRadius: BorderRadius.all(Radius.circular(3))
                                  ),
                                  margin: EdgeInsets.symmetric(horizontal: 0),
                                  child: DropdownSearch<String>(
                                    items: itemCodeName,
                                    popupProps: PopupProps.menu(
                                      showSearchBox: true,
                                    ),
                                    dropdownButtonProps: DropdownButtonProps(color: Colors.black,),
                                    dropdownDecoratorProps: DropDownDecoratorProps(
                                      textAlignVertical: TextAlignVertical.center,

                                    ),
                                    onChanged: (value) {
                                      setState(() {
                                        initialItem = value.toString();
                                       /* for(int i=0;i<itemCodeListId.length;i++){
                                          if(itemId==itemCodeListId[i]){
                                            initialItem=itemCodeName[i];
                                          }
                                        }*/

                                        print(initialItem);
                                        print(itemId);

                                        setState(() {
                                          itemName.text=initialItem;
                                        });
                                      });
                                    },
                                    selectedItem: initialItem,
                                  ),
                                ),
                              ),
                              SizedBox(width: 10),
                              Expanded(
                                child: Container(
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius:
                                      BorderRadius.all(Radius.circular(3))),
                                  margin: EdgeInsets.symmetric(horizontal: 0),
                                  child: DropdownSearch<String>(
                                    items: uomCodeName,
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
                                        initialUom = value.toString();
                                      });
                                    },
                                    selectedItem: initialUom,
                                  ),
                                ),
                              ),

                            ],
                          ),

                          const SizedBox(height: 20.0),
                          Container(
                            height: 50,
                            child: TextField(
                              controller: accountBal,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide(color: kBlackColor)
                                  ),
                                  labelText: 'Account Balance'),
                            ),
                          ),

                          const SizedBox(height: 20.0),
                          Container(
                            height: 50,
                            child: TextField(
                               controller: partyBal,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide(color: kBlackColor)
                                  ),
                                  labelText: 'Party Balance'),
                            ),
                          ),
                          const SizedBox(height: 20.0),

                          Container(
                            height: 50,
                            child: TextField(
                              controller: debit,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide(color: kBlackColor)
                                  ),
                                  labelText: 'Debit'),
                            ),
                          ),
                          const SizedBox(height: 20.0),

                          Container(
                            height: 50,
                            child: TextField(
                              controller: credit,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide(color: kBlackColor)
                                  ),
                                  labelText: 'Credit'),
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

                                 for (int i = 0; i < itemData.length; i++) {
                                    if(i==index){

                                      (itemData[i]['account']=initialParentAcct);
                                      (itemData[i]['bank_account']=initialUnit);
                                      (itemData[i]['party_type']=initialItem);
                                      (itemData[i]['party']=initialUom);
                                      (itemData[i]['balance']=accountBal.text);
                                      (itemData[i]['party_balance']=partyBal.text);
                                      (itemData[i]['debit']=debit.text);
                                      (itemData[i]['credit']=credit.text);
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
