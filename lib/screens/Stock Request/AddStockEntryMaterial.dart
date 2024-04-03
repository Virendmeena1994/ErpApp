
import 'package:date_format/date_format.dart';
import 'package:dio/dio.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:group_radio_button/group_radio_button.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../helpers/constant.dart';
import '../../services/BaseURL.dart';
import '../Items And Pricing/models/ItemGroupModel.dart';
import '../Items And Pricing/models/ItemUnit.dart';

class AddStockEntryMaterial extends StatefulWidget {
  List<Map<String, dynamic>> itemData = [];
  final int? index;

   AddStockEntryMaterial({Key? key,required this.itemData, @required this.index}) : super(key: key);

  @override
  _AddStockEntryMaterial createState() => _AddStockEntryMaterial(this.itemData, this.index);
}

class _AddStockEntryMaterial extends State<AddStockEntryMaterial> {


  List<Map<String, dynamic>> itemData = [];
  int? index;

  _AddStockEntryMaterial(this.itemData, this.index);
  DateTime selectedDate = DateTime.now();
  var transactionDate;
  String fromDate = 'Required By';

  String accountRadio = "Is Finished";
  final account_tatus = ["Is Finished", "Is Scrap","Is Process"];

  late var quantityController = TextEditingController();
  late var uomController = TextEditingController(text: "Nos");
  late var stockUom = TextEditingController(text: "Nos");
  late var conversionFactor = TextEditingController();
  var itemNumber;
  String strToken = '';
  String strUserID = '';
  bool strEditAddOn=false;
  bool strCreateAddOn=false;

  String initialValue = 'Target Warehouse';
  String userTypeId = '99';
  var itemListName = [
    'Target Warehouse',
  ];

  var itemListId = [
    '99',
  ];

  String initialUnit = 'Source Warehouse';
  String unitId = '99';

  var unitListName = [
    'Source Warehouse',
  ];

  var unitListId = [
    '99'
  ];
  ItemGroupModel? itemGroupModel;


  ItemUnit? itemUnit;
  String initialUom = 'UOM';
  String uomId = '99';
  var uomCodeName = [
    'UOM',
  ];

  var uomCodeListId = [
    '99',
  ];


  String initialItem = '99';
  String itemId = 'Item Code';

  var itemCodeName = [
    '99',
  ];

  var itemCodeListId = [
    'Item Code',
  ];
  late var itemName = TextEditingController();

  String strIsFinished="0";
  String strIsScrap="0";
  String strIsProcess="0";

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
      initialValue=itemData[itemNumber]['t_warehouse'];
      initialUnit=itemData[itemNumber]['s_warehouse'];
      itemId=itemData[itemNumber]['item_code'];
      itemName.text=itemData[itemNumber]['item_name'];
      quantityController.text=itemData[itemNumber]['qty'].toString();
      initialUom=itemData[itemNumber]['uom'];
      stockUom.text=itemData[itemNumber]['stock_uom'];
      conversionFactor.text=itemData[itemNumber]['conversion_factor'].toString();
      strIsFinished=itemData[itemNumber]['is_finished_item'].toString();
      strIsScrap=itemData[itemNumber]['is_scrap_item'].toString();
      strIsProcess=itemData[itemNumber]['is_process_loss'].toString();

      if(strIsProcess=="1"){
       accountRadio="Is Process";
      }
      else if(strIsScrap=="1"){
        accountRadio="Is Scrap";
      }
      else if(strIsFinished=="1"){
        accountRadio="Is Finished";
      }
      else{
        accountRadio="Is Finished";
      }
    }

    getWarehouse();
    getItemCode();
    getUnits();
    setState(() {});
  }

  Future<void> getUnits() async {
    Dio dio = Dio();
    Response response = await dio.get(
      // BaseURL.getItemGroup+'Type=Role&PartyId='+strLoginId,
      BaseURL.getUnits + 'sid=' + strToken,
    );
    try {
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        itemUnit = ItemUnit.fromJson(response.data);
        setState(() {
          for (var i = 0; i < itemUnit!.data!.response!.length; i++) {
            uomCodeName.add(itemUnit?.data?.response?[i].label ?? '');
            uomCodeListId.add(itemUnit?.data?.response?[i].value ?? '');
          }
          //_isLoading = false;
        });
      } else {
        setState(() {
          // _isLoading = false;
        });
      }
    } on DioError catch (e) {
      print(e.response?.data);
      print(e.response?.headers);
    }
  }
  Future<void> getWarehouse() async {

    Dio dio = Dio();
    Response response = await dio.get(
      // BaseURL.getItemGroup+'Type=Role&PartyId='+strLoginId,
      BaseURL.getWareHouse+'sid='+strToken,
    );
    try{
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        itemGroupModel = ItemGroupModel.fromJson(response.data);
        setState(() {
          for(var i=0;i<itemGroupModel!.data!.response!.length;i++){
            itemListName.add(itemGroupModel?.data?.response?[i].label??'');
            itemListId.add(itemGroupModel?.data?.response?[i].value??'');
            unitListName.add(itemGroupModel?.data?.response?[i].label??'');
            unitListId.add(itemGroupModel?.data?.response?[i].value??'');
          }

        });
      } else {
      }
    }
    on DioError catch (e) {
      print(e.response?.data);
      print(e.response?.headers);
    }

  }
  Future<void> getItemCode() async {

    Dio dio = Dio();
    Response response = await dio.get(
      // BaseURL.getItemGroup+'Type=Role&PartyId='+strLoginId,
      BaseURL.getItemCode+'sid='+strToken,
    );
    try{
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        itemGroupModel = ItemGroupModel.fromJson(response.data);
        setState(() {
          for(var i=0;i<itemGroupModel!.data!.response!.length;i++){
            itemCodeName.add(itemGroupModel?.data?.response?[i].label??'');
            itemCodeListId.add(itemGroupModel?.data?.response?[i].value??'');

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
            title:  Text('Stock Entry',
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

                                      });
                                    },
                                    selectedItem: initialValue,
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
                          Container(

                            decoration: BoxDecoration(
                                color: Colors.white,

                                borderRadius: BorderRadius.all(Radius.circular(3))
                            ),
                            margin: EdgeInsets.symmetric(horizontal: 0),
                            child: DropdownSearch<String>(
                              items: itemCodeListId,
                              popupProps: PopupProps.menu(
                                showSearchBox: true,
                              ),
                              dropdownButtonProps: DropdownButtonProps(color: Colors.black,),
                              dropdownDecoratorProps: DropDownDecoratorProps(
                                textAlignVertical: TextAlignVertical.center,

                              ),
                              onChanged: (value) {
                                setState(() {
                                  itemId = value.toString();
                                  for(int i=0;i<itemCodeListId.length;i++){
                                    if(itemId==itemCodeListId[i]){
                                      initialItem=itemCodeName[i];
                                    }
                                  }

                                  print(initialItem);
                                  print(itemId);

                                  setState(() {
                                    itemName.text=initialItem;
                                  });
                                });
                              },
                              selectedItem: itemId,
                            ),
                          ),
                          const SizedBox(height: 20.0),

                          Container(
                            height: 50,
                            child: TextField(
                              readOnly: true,
                              controller: itemName,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide(color: kBlackColor)
                                  ),
                                  labelText: 'Item Name'),
                            ),
                          ),
                          const SizedBox(height: 20.0),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,

                            children: [
                              Expanded(child:  Column(
                                children: [
                                  RadioGroup<String>.builder(
                                    direction: Axis.vertical,
                                    groupValue: accountRadio,
                                    activeColor: Colors.black,
                                    horizontalAlignment: MainAxisAlignment.spaceBetween,
                                    onChanged: (value) => setState(() {
                                      accountRadio = value ?? '';
                                    }),
                                    items: account_tatus,
                                    textStyle: const TextStyle(
                                      fontSize: 15,
                                      color: Colors.black,
                                    ),
                                    itemBuilder: (item) => RadioButtonBuilder(
                                      item,
                                    ),
                                  ),
                                  const SizedBox(height: 10.0),
                                ],
                              ))

                            ],
                          ),
                          const SizedBox(height: 20.0),


                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,

                            children: [
                              Expanded(
                                child: Container(
                                  height: 50,
                                  child: TextField(
                                    controller: quantityController,
                                    decoration: InputDecoration(
                                        border: OutlineInputBorder(
                                            borderSide: BorderSide(color: kBlackColor)
                                        ),
                                        labelText: 'Quantity'),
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

                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,

                            children: [
                              Expanded(
                                child: Container(
                                  height: 50,
                                  child: TextField(
                                    readOnly: true,
                                    controller: stockUom,
                                    decoration: InputDecoration(
                                        border: OutlineInputBorder(
                                            borderSide: BorderSide(color: kBlackColor)
                                        ),
                                        labelText: 'Stock UOM'),
                                  ),
                                ),
                              ),
                              SizedBox(width: 10),
                              Expanded(child:  Container(
                                height: 50,
                                child: TextField(
                                  controller: conversionFactor,
                                  decoration: InputDecoration(
                                      border: OutlineInputBorder(
                                          borderSide: BorderSide(color: kBlackColor)
                                      ),
                                      labelText: 'Conversion Factor'),
                                ),
                              ))
                            ],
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





                                  if(accountRadio=="Is Finished"){
                                    strIsFinished='1';
                                    strIsScrap='0';
                                    strIsProcess='0';
                                  }
                                  else if(accountRadio=="Is Scrap"){
                                    strIsFinished='0';
                                    strIsScrap='1';
                                    strIsProcess='0';
                                  }
                                  else{
                                    strIsFinished='0';
                                    strIsScrap='0';
                                    strIsProcess='1';
                                  }



                                  for (int i = 0; i < itemData.length; i++) {
                                    if(i==index){
                                      (itemData[i]['name']='');
                                      (itemData[i]['item_code']=itemId);
                                      (itemData[i]['item_name']=itemName.text);
                                      (itemData[i]['is_finished_item']=strIsFinished);
                                      (itemData[i]['is_scrap_item']=strIsScrap);
                                      (itemData[i]['is_process_loss']=strIsProcess);
                                      (itemData[i]['qty']=quantityController.text);
                                      (itemData[i]['s_warehouse']=initialValue);
                                      (itemData[i]['t_warehouse']=initialUnit);
                                      (itemData[i]['basic_rate']='0');
                                      (itemData[i]['uom']=initialUom);
                                      (itemData[i]['stock_uom']='Nos');
                                      (itemData[i]['conversion_factor']=conversionFactor.text);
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
