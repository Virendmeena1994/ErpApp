import 'dart:convert';

import 'package:date_format/date_format.dart';
import 'package:dio/dio.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:erp_next_app/screens/Stock%20Request/AddAdditionalCost.dart';
import 'package:erp_next_app/screens/Stock%20Request/AddItemMaterial.dart';
import 'package:erp_next_app/screens/Stock%20Request/AddStockEntryMaterial.dart';
import 'package:erp_next_app/screens/Stock%20Request/Models/StockEntryItemModel.dart';
import 'package:erp_next_app/screens/Transactions/AddJournalEntry.dart';
import 'package:erp_next_app/screens/Transactions/AddPaymentEntryTaxCharges.dart';
import 'package:erp_next_app/screens/Transactions/Model/PaymentEntryModel.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../helpers/APIService.dart';
import '../../helpers/constant.dart';
import '../../services/BaseURL.dart';
import '../Accounts/models/CustomerDropdownListModel.dart';
import '../Accounts/models/ParentAccountListModel.dart';
import '../Items And Pricing/models/ItemGroupModel.dart';
import '../Stock Request/Models/StockEntryModel.dart';
import 'Model/CompanyBankAccountModel.dart';
import 'Model/ModeofPaymentModel.dart';
import 'Model/PartyBankAccountModel.dart';
import 'Model/PartyTypeModel.dart';


class CreatePaymentEntry extends StatefulWidget {

  final PaymentEntryModel? itemListModel;
  final int? index;
  const CreatePaymentEntry({Key? key,@required this.itemListModel, @required this.index}) : super(key: key);

  @override
  _CreatePaymentEntry createState() => _CreatePaymentEntry(this.itemListModel, this.index);
}

class _CreatePaymentEntry extends State<CreatePaymentEntry> {

  PaymentEntryModel? itemListModel;
  int? index;
  _CreatePaymentEntry(this.itemListModel, this.index);

  String initialValue = 'Payment Type';
  String userTypeId = '99';

  late var accountToCurrency = TextEditingController(text: "INR");
  late var accountToBalance = TextEditingController();
  late var accountFromCurrency = TextEditingController(text: "INR");
  late var accountFromBalance = TextEditingController();
  late var partyName = TextEditingController();
  bool accountPaid = false;


  bool paymentTypeStatus = false;
  bool accoutToPaidStatus = true;
  bool accoutToChildStatus = false;
  bool accoutFromChildStatus = false;
  bool accoutFromPaidStatus = false;
  bool advanceTaxChages = false;
  bool partyTypeStatus = false;
  bool partyStatus = false;
  bool checkTerms = false;
  bool _isLoading = true;

  String strLoginId = "";
  String strLoginUserType = "";
  List<DataRow> _rowListCost = [];
  List<Map<String, dynamic>> itemDataCost = [];
  var itemListName = [
    'Payment Type',
    'Receive',
    'Pay',
    'Internal Transfer',
  ];

  var itemListId = [
    '99',
    '98',
    '97',
    '96',
  ];


  String initialMode = 'Mode of Payment';
  String modeId = '99';
  var modeListName = [
    'Mode of Payment',

  ];

  var modeListId = [
    '99',

  ];

  String initialAccountTo = 'Account To Paid';
  String accountToId = '99';
  var accountToListName = [
    'Account To Paid',


  ];

  var accountToListId = [
    '99',


  ];

  String initialAccountFrom = 'Account Paid From';
  String accountFromId = '99';
  var accountFromListName = [
    'Account Paid From',


  ];

  var accountFromListId = [
    '99',


  ];


  String initialPartyType = 'Party Type';
  String partyTypeId = '99';
  var partyTypeListName = [
    'Party Type',


  ];

  var partyTypeListId = [
    '99',


  ];

  String initialParty = '99';
  String partyId = 'Party';
  var partyListName = [
    '99',


  ];

  var partyListId = [
    'Party',


  ];

  String initialCompanyBank = 'Company Bank Account';
  String compBankId = '99';
  var compBankListName = [
    'Company Bank Account',
  ];

  var compBankListId = [
    '99',
  ];

  String initialPartyBank = 'Party Bank Account';
  String partyBankId = '99';
  var partyBankListName = [
    'Party Bank Account',
  ];

  var partyBankListId = [
    '99',
  ];
  DateTime selectedDate = DateTime.now();
  var transactionDate;
  String fromDate = 'Posting Date';
  ModeofPaymentModel? modeModel;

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

  PartyTypeModel? partyTypeModel;
  CompanyBankAccountModel? compBankAccModel;
  PartyBankAccountModel? partyBankAccModel;
  CustomerDropdownListModel? customerDropdownListModel;
  StockEntryItemModel? updateItemModel;
  ParentAccountListModel? accountModel;
  updateCostList(int position) {
    print(itemDataCost);

    setState(() {
      _rowListCost.clear();
      for (int i = 0; i < itemDataCost.length; i++) {
        _rowListCost.add(DataRow(cells: <DataCell>[
          DataCell(Center(child: Text(i.toString()))), //s sno
          DataCell(Center(child: Text(itemDataCost[i]['charge_type']))),
          DataCell(Center(child: Text(itemDataCost[i]['account_head']))),
          DataCell(Center(child: Text(itemDataCost[i]['rate']))),
          DataCell(Center(child: Text(itemDataCost[i]['amount']))),
          DataCell(Center(child: Text(itemDataCost[i]['total']))),
          DataCell(showEditIcon: true, onTap: () async {

            SharedPreferences prefs = await SharedPreferences.getInstance();
            prefs.setBool('editAddOn', true);
            prefs.setBool('createAddOn', false);
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    AddPaymentEntryTaxCharges(itemDataCost: itemDataCost, index: i),
              ),
            ).then((value) {
              setState(() {
                updateCostList(i);
              });
            });
          }, Center(child: Text('Edit'))),
        ]));
      }
    });
  }

  void _addRowAddional() {





    itemDataCost.add({
      "charge_type": "",
      "name": "",
      "account_head": "",
      "description": "",
      "amount": "",
      "rate": "",
      "total": "",

    });
    _rowListCost.clear();
    setState(() {
      for (int i = 0; i < itemDataCost.length; i++) {
        _rowListCost.add(DataRow(cells: <DataCell>[
          DataCell(Center(child: Text(i.toString()))), //s sno
          DataCell(Center(child: Text(itemDataCost[i]['charge_type']))),
          DataCell(Center(child: Text(itemDataCost[i]['account_head']))),
          DataCell(Center(child: Text(itemDataCost[i]['rate']))),
          DataCell(Center(child: Text(itemDataCost[i]['amount']))),
          DataCell(Center(child: Text(itemDataCost[i]['total']))),
          DataCell(showEditIcon: true, onTap: () async {

            SharedPreferences prefs = await SharedPreferences.getInstance();
            prefs.setBool('editAddOn', false);
            prefs.setBool('createAddOn', true);
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    AddPaymentEntryTaxCharges(itemDataCost: itemDataCost, index: i),
              ),
            ).then((value) {
              setState(() {
                updateCostList(i);
              });
            });
          }, Center(child: Text('Edit'))),
        ]));
      }
      print(_rowListCost.length);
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
      fromDate = itemListModel?.data?.response?[itemNumber].postingDate ?? "";

      initialValue = itemListModel?.data?.response?[itemNumber].paymentType ?? "";
      if(initialValue=='Receive'){
        accoutToPaidStatus=true;
        accoutFromPaidStatus=false;
      }
      else if(initialValue=='Pay'){
        accoutToPaidStatus=false;
        accoutFromPaidStatus=true;
      }
      else {
        accoutToPaidStatus=true;
        accoutFromPaidStatus=true;
      }


      initialMode = itemListModel?.data?.response?[itemNumber].modeOfPayment ?? "";
      initialPartyType = itemListModel?.data?.response?[itemNumber].partyType ?? "";
      if(initialPartyType=='Party Type'){
        partyTypeStatus=false;
        advanceTaxChages=false;
      }
      else{
        partyTypeStatus=true;
        advanceTaxChages=true;
      }
      partyId = itemListModel?.data?.response?[itemNumber].party ?? "";
      initialParty = itemListModel?.data?.response?[itemNumber].partyName ?? "";
      if(partyId=='Party'){
        partyStatus=false;
      }
      else{
        partyStatus=true;
      }

      setState(() {
        partyName.text = initialParty;
        initialPartyBank = 'Party Bank Account';
        partyBankId = '99';
        partyBankListName.clear();
        partyBankListId.clear();

        partyBankListName = [
          'Party Bank Account',
        ];

        partyBankListId = [
          '99',
        ];
        getPartyBankAccount();
      });
      initialAccountFrom = itemListModel?.data?.response?[itemNumber].paidFromAccountType ?? "";
      accountFromBalance.text = itemListModel?.data?.response?[itemNumber].paidFromAccountBalance.toString() ?? "";
      if(initialAccountFrom=='Account Paid From'){
        accoutFromChildStatus=false;
      }
      else{
        accoutFromChildStatus=true;
      }




      initialAccountTo = itemListModel?.data?.response?[itemNumber].paidToAccountType ?? "";
      accountToBalance.text = itemListModel?.data?.response?[itemNumber].paidToAccountBalance.toString() ?? "";
      if(initialAccountTo=='Account To Paid'){
        accoutToChildStatus=false;
      }
      else{
        accoutToChildStatus=true;
      }

      int docStatus = itemListModel?.data?.response?[itemNumber].docstatus??0;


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

    }



    getPaymentMode();
    getPartyType();
    getParty();
    getParentAcct();
    getCompanyBank();
    setState(() {

    });
  }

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

  Future<void> getPaymentMode() async {
    print(BaseURL.getModeofPayment+'sid='+strToken);
    Dio dio = Dio();
    Response response = await dio.get(
      // BaseURL.getItemGroup+'Type=Role&PartyId='+strLoginId,
      BaseURL.getModeofPayment+'sid='+strToken,
    );
    try{
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        modeModel = ModeofPaymentModel.fromJson(response.data);
        setState(() {
          for(var i=0;i<modeModel!.data!.response!.length;i++){
            modeListName.add(modeModel?.data?.response?[i].label??'');
            modeListId.add(modeModel?.data?.response?[i].value??'');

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
            partyTypeListName.add(partyTypeModel?.data?.response?[i].label??'');
            partyTypeListId.add(partyTypeModel?.data?.response?[i].value??'');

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
  Future<void> getParty() async {
    print(BaseURL.getCustomer + 'sid=' + strToken);
    Dio dio = Dio();
    Response response = await dio.get(
      // BaseURL.getItemGroup+'Type=Role&PartyId='+strLoginId,
      BaseURL.getCustomer + 'sid=' + strToken,
    );
    try {
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        customerDropdownListModel = CustomerDropdownListModel.fromJson(response.data);
        setState(() {
          for (var i = 0;
          i < customerDropdownListModel!.data!.response!.length; i++) {
            partyListName.add(customerDropdownListModel?.data?.response?[i].label ?? '');
            partyListId.add(customerDropdownListModel?.data?.response?[i].value ?? '');
          }
          _isLoading = false;
        });
      } else {
        setState(() {
          _isLoading = false;
        });
      }
    } on DioError catch (e) {
      print(e.response?.data);
      print(e.response?.headers);
    }
  }
  Future<void> getParentAcct() async {
    print(BaseURL.getShippingAccount);
    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.getShippingAccount+'sid='+strToken+'&filters=[["company","=","QSS Mobile App"],["is_group","=","0"],["account_type","=","Bank"]]',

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

            accountToListName.add(accountModel?.data?.response?[i].label??'');
            accountToListId.add(accountModel?.data?.response?[i].value??'');

            accountFromListName.add(accountModel?.data?.response?[i].label??'');
            accountFromListId.add(accountModel?.data?.response?[i].value??'');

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

  Future<void> getAccountBalance(int accountStatus) async {
    print(BaseURL.getAccountBalance);
    String strValue;

    print(initialAccountTo);
    if(accountStatus==0){
      strValue=initialAccountTo;
    }
    else{
      strValue=initialAccountFrom;
    }

    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.getAccountBalance+'sid='+strToken+'&account_name='+strValue,
        options: Options(
          followRedirects: false,
          validateStatus: (status) {
            return status! < 500;
          },
        )
    );
    try{


      // print(response.data);
      var resData = response.data['message'];
      var strStatus = resData['status'];
      var strbalance = resData['balance'];
      print(strStatus);
      print(strbalance);

      if (strStatus == 'success') {

         if(accountStatus==0){
           accountToBalance.text=resData['balance'].toString();
         }
         else{
           accountFromBalance.text=resData['balance'].toString();
         }

      } else {
        setState(() {
          Fluttertoast.showToast(
            msg: "Balance Not Found",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
          );
        });
      }
    }
    on DioError catch (e) {
      print(e.response?.data);
      print(e.response?.headers);
    }

  }

  Future<void> getCompanyBank() async {
    print(BaseURL.getBankAccount);
    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.getBankAccount+'sid='+strToken+'&filters=[["company","=","QSS Mobile App"],["is_company_account","=","1"]]',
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
        compBankAccModel = CompanyBankAccountModel.fromJson(response.data);
        setState(() {
          for(var i=0;i<compBankAccModel!.data!.response!.length;i++){
            compBankListName.add(compBankAccModel?.data?.response?[i].label??'');
            compBankListId.add(compBankAccModel?.data?.response?[i].value??'');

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
  Future<void> getPartyBankAccount() async {
    print(BaseURL.getBankAccount);
    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.getBankAccount+'sid='+strToken+'&filters=[["company","=","QSS Mobile App"],["is_company_account","=","0"],["party_type","=","$initialPartyType"],["party","=","$partyId"]]',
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
        partyBankAccModel = PartyBankAccountModel.fromJson(response.data);
        setState(() {
          for(var i=0;i<partyBankAccModel!.data!.response!.length;i++){
            partyBankListName.add(partyBankAccModel?.data?.response?[i].label??'');
            partyBankListId.add(partyBankAccModel?.data?.response?[i].value??'');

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

  Future<void> createItem() async {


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

    var  bodyCreate={};

    bodyCreate =  {

      "sid": strToken,
      "user_id": strUserID,
      "data":{
        "naming_series": "ACC-PAY-.YYYY.-",
        "payment_type": initialValue,
        "posting_date": fromDate,
        "company": "QSS Mobile App",
        "paid_from": initialAccountFrom,
        "party_type": initialPartyType,
        "party": initialParty,
        "paid_from_account_balance": 0.0,
        "paid_to": initialAccountTo,
        "paid_to_account_currency": "INR",
        "paid_from_account_currency": "INR",
        "paid_amount": 1000.0,
        "source_exchange_rate": 1.0,
        "base_paid_amount": 1000.0,
        "received_amount": 1000.0,
        "target_exchange_rate": 1.0,
        "base_received_amount": 1000.0,
        "taxes": itemDataCost
      }
    };


    print(BaseURL.createPaymentEntry);
    print(bodyCreate.toString());

    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.createPaymentEntry,
        data:jsonEncode(bodyCreate),
        options: Options(
          followRedirects: false,
          validateStatus: (status) {
            return status! < 500;
          },
        )
    );
    try{

      Navigator.pop(context);
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        Fluttertoast.showToast(
          msg: 'Entry Created',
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
      print(e.response?.data);
      print(e.response?.headers);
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

    print(BaseURL.updatePaymentEntry);

    var body =  {
      "sid": strToken,
      "user_id":strUserID,
      "data": {
        "name": itemListModel?.data?.response?[itemNumber].name??"",
        "naming_series": "ACC-PAY-.YYYY.-",
        "payment_type": initialValue,
        "posting_date": fromDate,
        "company": "QSS Mobile App",
        "paid_from": initialAccountFrom,
        "party_type": initialPartyType,
        "party": initialParty,
        "paid_from_account_balance": 0.0,
        "paid_to": initialAccountTo,
        "paid_to_account_currency": "INR",
        "paid_from_account_currency": "INR",
        "paid_amount": 1000.0,
        "source_exchange_rate": 1.0,
        "base_paid_amount": 1000.0,
        "received_amount": 1000.0,
        "target_exchange_rate": 1.0,
        "base_received_amount": 1000.0,
        "taxes": itemDataCost

      }
    };
    print(body);

    Dio dio = Dio();
    Response response = await dio.post(
        BaseURL.updatePaymentEntry,
        data:jsonEncode(body),
        options: Options(
          followRedirects: false,
          validateStatus: (status) {
            return status! < 500;
          },
        )
    );
    try{

      Navigator.pop(context);
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        Fluttertoast.showToast(
          msg: 'Request Updated',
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
      print(e.response?.data);
      print(e.response?.headers);
    }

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

    APIService service=APIService();
    String forname='Payment Entry';
    Response response= await service.deleteData(strToken, strUserID,forname,itemListModel?.data?.response?[itemNumber].name??"");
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
          msg: 'Entry Deleted',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
        Navigator.of(context).pop();
      } else {


        Fluttertoast.showToast(
          msg: "Cannot Delete Because Entry Is Linked",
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
  Future<void> submitItem() async {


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
    String forname='Payment Entry';
    Response response= await service.submitDocument(strToken, strUserID,forname,itemListModel?.data?.response?[itemNumber].name??"");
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
          msg: 'Entry Submitted',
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
    String forname='Payment Entry';
    Response response= await service.cancelDocument(strToken, strUserID,forname,itemListModel?.data?.response?[itemNumber].name??"");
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
          msg: 'Entry Cancelled',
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
              'Payment Entry',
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
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius:
                                BorderRadius.all(Radius.circular(3))),
                            margin: EdgeInsets.symmetric(horizontal: 0),
                            child: DropdownSearch<String>(
                              items: itemListName,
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
                                  initialValue = value.toString();

                                  if(initialValue=='Receive'){
                                    accoutToPaidStatus=true;
                                    accoutFromPaidStatus=false;

                                  }
                                  else if(initialValue=='Pay'){
                                    accoutToPaidStatus=false;
                                    accoutFromPaidStatus=true;

                                  }

                                  else {
                                    accoutToPaidStatus=true;
                                    accoutFromPaidStatus=true;

                                  }
                                });
                              },
                              selectedItem: initialValue,
                            ),
                          ),
                          const SizedBox(height: 20.0),
                          GestureDetector(
                            onTap: () {
                              _selectDate(context, 1);
                            },
                            child: Padding(
                              padding: EdgeInsets.only(right: 0),
                              child: Container(
                                height: 50,
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    border: Border.all(color: Colors.black38),
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(3))),
                                margin: EdgeInsets.symmetric(horizontal: 0),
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
                                          borderSide:
                                              BorderSide(color: appColor)),
                                      labelText: fromDate),
                                ),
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
                              items: modeListName,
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
                                  initialMode = value.toString();

                                });
                              },
                              selectedItem: initialMode,
                            ),
                          ),


                          Padding(
                            padding: const EdgeInsets.only(top: 20.0,left: 0,right: 0),
                            child: Container(
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.all(Radius.circular(10))
                              ),

                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 20.0,left: 5),
                                    child: Text(
                                      "Payment From/To",
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black,
                                        fontFamily: 'Roboto',
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(top: 20,left: 5,right: 5,bottom: 20),
                                    child:  Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        Column(
                                          children: [

                                            Container(
                                              decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius:
                                                  BorderRadius.all(Radius.circular(3))),
                                              margin: EdgeInsets.symmetric(horizontal: 0),
                                              child: DropdownSearch<String>(
                                                items: partyTypeListName,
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
                                                    initialPartyType = value.toString();
                                                    getPartyBankAccount();
                                                    if(initialPartyType=='Party Type'){
                                                      partyTypeStatus=false;
                                                      advanceTaxChages=false;
                                                    }
                                                    else{
                                                      partyTypeStatus=true;
                                                      advanceTaxChages=true;
                                                    }

                                                  });
                                                },
                                                selectedItem: initialPartyType,
                                              ),
                                            ),
                                            const SizedBox(height: 20.0),

                                            Visibility(
                                                visible: partyTypeStatus,
                                                child: Column(
                                                  children: [

                                                    Container(
                                                      decoration: BoxDecoration(
                                                          color: Colors.white,
                                                          borderRadius:
                                                          BorderRadius.all(Radius.circular(3))),
                                                      margin: EdgeInsets.symmetric(horizontal: 0),
                                                      child: DropdownSearch<String>(
                                                        items: partyListId,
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
                                                            partyId = value.toString();

                                                            for (int i = 0; i < partyListId.length; i++) {
                                                              if (partyId == partyListId[i]) {
                                                                initialParty = partyListName[i];
                                                              }
                                                            }
                                                            if(partyId=='Party'){
                                                              partyStatus=false;
                                                            }
                                                            else{
                                                              partyStatus=true;
                                                            }

                                                            setState(() {
                                                              partyName.text = initialParty;

                                                               initialPartyBank = 'Party Bank Account';
                                                               partyBankId = '99';
                                                              partyBankListName.clear();
                                                              partyBankListId.clear();

                                                               partyBankListName = [
                                                                'Party Bank Account',
                                                              ];

                                                               partyBankListId = [
                                                                '99',
                                                              ];
                                                              getPartyBankAccount();
                                                            });

                                                          });
                                                        },
                                                        selectedItem: partyId,
                                                      ),
                                                    ),
                                                    const SizedBox(height: 20.0),

                                                    Visibility(
                                                      visible: partyStatus,
                                                      child: Column(children: [
                                                        Container(
                                                          height: 50,
                                                          child: TextField(
                                                            controller: partyName,
                                                            readOnly: true,
                                                            decoration: InputDecoration(
                                                                border: OutlineInputBorder(
                                                                    borderSide:
                                                                    BorderSide(color: kBlackColor)),
                                                                labelText: 'Party Name'),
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
                                                            items: compBankListName,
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
                                                                initialCompanyBank = value.toString();


                                                              });
                                                            },
                                                            selectedItem: initialCompanyBank,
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
                                                            items: partyBankListName,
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
                                                                initialPartyBank = value.toString();

                                                              });
                                                            },
                                                            selectedItem: initialPartyBank,
                                                          ),
                                                        ),
                                                      ],)


                                                    ),
                                                  ],
                                                )
                                            ),

                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          Visibility(
                            visible: advanceTaxChages,
                            child:Column(
                              children: [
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
                                              'Advance Taxes and Charges',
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
                                                    top: BorderSide(
                                                        width: 1, color: Colors.grey),
                                                    left: BorderSide(
                                                        width: 1, color: Colors.grey),
                                                    right: BorderSide(
                                                        width: 1, color: Colors.grey),
                                                    bottom: BorderSide(
                                                        width: 1, color: Colors.grey),
                                                    verticalInside: BorderSide(
                                                        width: 1, color: Colors.grey),
                                                  ),
                                                  columns: [
                                                    DataColumn(
                                                      label: Text('No'),
                                                    ),
                                                    DataColumn(
                                                      label: Text('Type'),
                                                    ),
                                                    DataColumn(
                                                      label: Text('Account Head'),
                                                    ),
                                                    DataColumn(
                                                      label: Text('Rate'),
                                                    ),
                                                    DataColumn(
                                                      label: Container(
                                                        child: Text('Amount'),
                                                      ),
                                                    ),
                                                    DataColumn(
                                                      label: Container(
                                                        child: Text('Total'),
                                                      ),
                                                    ),
                                                    DataColumn(
                                                      label: IconButton(
                                                        iconSize: 20,
                                                        icon: const Icon(
                                                          Icons.settings,
                                                          color: Colors.black26,
                                                        ),
                                                        onPressed: () {
                                                          // ...
                                                        },
                                                      ),
                                                    ),
                                                  ],
                                                  rows: _rowListCost)), //Text
                                          const SizedBox(
                                            height: 10,
                                          ),

                                          Row(
                                            mainAxisAlignment:
                                            MainAxisAlignment.start,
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
                                                          borderRadius:
                                                          BorderRadius.circular(
                                                              25)),
                                                    ),
                                                    onPressed: () {
                                                      setState(() {
                                                        _addRowAddional();
                                                      });
                                                    },
                                                  ),
                                                ),
                                              ),
                                              SizedBox(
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
                                                          borderRadius:
                                                          BorderRadius.circular(
                                                              25)),
                                                    ),
                                                    onPressed: () {
                                                      setState(() {
                                                        _rowListCost.removeLast();
                                                        itemDataCost.removeLast();
                                                      });
                                                    },
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ) //SizedBox
                                        ],
                                      ), //Column
                                    ), //Padding
                                  ), //SizedBox
                                ),
                              ],
                            ),

                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 20.0,left: 0,right: 0),
                            child: Container(
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.all(Radius.circular(10))
                              ),

                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 20.0,left: 5),
                                    child: Text(
                                      "Accounts",
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black,
                                        fontFamily: 'Roboto',
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(top: 20,left: 5,right: 5,bottom: 20),
                                    child:  Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        Column(
                                          children: [
                                            /*Account to Paid */
                                            Visibility(
                                                visible: accoutToPaidStatus,
                                                child: Column(
                                              children: [
                                                Container(
                                                  decoration: BoxDecoration(
                                                      color: Colors.white,
                                                      borderRadius:
                                                      BorderRadius.all(Radius.circular(3))),
                                                  margin: EdgeInsets.symmetric(horizontal: 0),
                                                  child: DropdownSearch<String>(
                                                    items: accountToListName,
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
                                                        initialAccountTo = value.toString();
                                                        getAccountBalance(0);
                                                        if(initialAccountTo=='Account To Paid'){
                                                          accoutToChildStatus=false;
                                                        }
                                                        else{
                                                          accoutToChildStatus=true;
                                                        }

                                                      });
                                                    },
                                                    selectedItem: initialAccountTo,
                                                  ),
                                                ),
                                                const SizedBox(height: 20.0),
                                                Visibility(
                                                    visible: accoutToChildStatus,
                                                    child: Column(
                                                      children: [

                                                        Container(
                                                          height: 50,
                                                          child: TextField(
                                                            controller: accountToCurrency,
                                                            readOnly: true,
                                                            decoration: InputDecoration(
                                                                border: OutlineInputBorder(
                                                                    borderSide:
                                                                    BorderSide(color: kBlackColor)),
                                                                labelText: 'Account Currency'),
                                                          ),
                                                        ),
                                                        const SizedBox(height: 20.0),

                                                        Container(
                                                          height: 50,
                                                          child: TextField(
                                                            controller: accountToBalance,
                                                            readOnly: true,
                                                            decoration: InputDecoration(
                                                                border: OutlineInputBorder(
                                                                    borderSide:
                                                                    BorderSide(color: kBlackColor)),
                                                                labelText: 'Account Balance'),
                                                          ),
                                                        ),
                                                      ],
                                                    )
                                                ),
                                              ],
                                            )),
                                             SizedBox(height: 20,),
                                            /*Account from Paid */
                                            Visibility(
                                                visible: accoutFromPaidStatus,
                                                child: Column(
                                                  children: [
                                                    Container(
                                                      decoration: BoxDecoration(
                                                          color: Colors.white,
                                                          borderRadius:
                                                          BorderRadius.all(Radius.circular(3))),
                                                      margin: EdgeInsets.symmetric(horizontal: 0),
                                                      child: DropdownSearch<String>(
                                                        items: accountFromListName,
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
                                                            initialAccountFrom = value.toString();
                                                            getAccountBalance(1);
                                                            if(initialAccountFrom=='Account Paid From'){
                                                              accoutFromChildStatus=false;
                                                            }
                                                            else{
                                                              accoutFromChildStatus=true;
                                                            }

                                                          });
                                                        },
                                                        selectedItem: initialAccountFrom,
                                                      ),
                                                    ),
                                                    const SizedBox(height: 20.0),
                                                    Visibility(
                                                        visible: accoutFromChildStatus,
                                                        child: Column(
                                                          children: [

                                                            Container(
                                                              height: 50,
                                                              child: TextField(
                                                                controller: accountFromCurrency,
                                                                readOnly: true,
                                                                decoration: InputDecoration(
                                                                    border: OutlineInputBorder(
                                                                        borderSide:
                                                                        BorderSide(color: kBlackColor)),
                                                                    labelText: 'Account Currency'),
                                                              ),
                                                            ),
                                                            const SizedBox(height: 20.0),

                                                            Container(
                                                              height: 50,
                                                              child: TextField(
                                                                controller: accountFromBalance,
                                                                readOnly: true,
                                                                decoration: InputDecoration(
                                                                    border: OutlineInputBorder(
                                                                        borderSide:
                                                                        BorderSide(color: kBlackColor)),
                                                                    labelText: 'Account From Balance'),
                                                              ),
                                                            ),
                                                          ],
                                                        )
                                                    ),
                                                  ],
                                                )),

                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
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
                                    createItem();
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
                                 submitItem();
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
                                    cancelItem();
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
                                  //  createItem();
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
