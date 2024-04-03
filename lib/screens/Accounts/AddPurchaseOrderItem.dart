
import 'package:date_format/date_format.dart';
import 'package:dio/dio.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../helpers/constant.dart';
import '../../services/BaseURL.dart';
import '../Items And Pricing/models/ItemGroupModel.dart';
import '../Items And Pricing/models/ItemUnit.dart';

class AddPurchaseOrderItem extends StatefulWidget {

  List<Map<String, dynamic>> itemData = [];
  final int? index;

  AddPurchaseOrderItem({Key? key,required this.itemData, @required this.index}) : super(key: key);

  @override
  _AddPurchaseOrderItem createState() => _AddPurchaseOrderItem(this.itemData, this.index);
}

class _AddPurchaseOrderItem extends State<AddPurchaseOrderItem> {
  List<Map<String, dynamic>> itemData = [];
  int? index;

  _AddPurchaseOrderItem(this.itemData, this.index);

  String fromDate = 'Required By';
  DateTime selectedDate = DateTime.now();
  var transactionDate;


  late var quantityController = TextEditingController();
  late var uomController = TextEditingController();
  late var stockUom = TextEditingController();
  late var conversionFactor = TextEditingController();
  late var description = TextEditingController();
  late var amount = TextEditingController();
  late var rate = TextEditingController();
  var itemNumber;
  String strToken = '';
  String strUserID = '';
  bool strEditAddOn=false;
  bool strCreateAddOn=false;
  ItemGroupModel? itemGroupModel;

  String initialItem = '99';
  String itemId = 'Item Code';

  var itemCodeName = [
    '99',
  ];

  var itemCodeListId = [
    'Item Code',
  ];
  String initialUom = 'UOM';
  String uomId = '99';
  var uomCodeName = [
    'UOM',
  ];

  var uomCodeListId = [
    '99',
  ];
  ItemUnit? itemUnit;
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

      itemId=itemData[itemNumber]['item_code'];
      itemName.text=itemData[itemNumber]['item_name'];

      fromDate=itemData[itemNumber]['schedule_date'];

      quantityController.text=itemData[itemNumber]['qty'].toString();
      initialUom=itemData[itemNumber]['uom'];
      stockUom.text=itemData[itemNumber]['stock_uom'];
    //  conversionFactor.text=itemData[itemNumber]['conversion_factor'].toString();
      rate.text=itemData[itemNumber]['rate'].toString();
      amount.text=itemData[itemNumber]['amount'].toString();
      description.text=itemData[itemNumber]['description'].toString();

    }


    getItemCode();
    getUnits();
    setState(() {});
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


  Future<void> gettingItemValues() async {
    Dio dio = Dio();
    Response response = await dio.get(
      BaseURL.getItemsIds +
          'sid=' +
          strToken +
          '&doctype=Item' +
          '&name=' +
          itemId,
    );

    // Check if the request was successful (status code 200)
    if (response.statusCode == 200) {
      // Parse the JSON data
      Map<String, dynamic> responseData = response.data;

      // Extract values from the response and assign them to variables
      //  itemName.text = responseData['data']['response']['name'];
      itemName.text = responseData['data']['response']['item_name'];
      conversionFactor.text = responseData['data']['response']['uoms'][0]
      ['conversion_factor']
          .toString();
      stockUom.text = responseData['data']['response']['stock_uom'];
      initialUom = responseData['data']['response']['stock_uom'];

      print(initialUom);

      quantityController.text = '1';
      setState(() {

      });
      // print(responseData['data']['response']['name']);
      // Now, you can use these variables as needed
      // print('Item Name:' itemName.text);
      // print('UOM: $uom');
      // print('Stock UOM: $stockUom');
      // print('Conversion Factor: $conversionFactor');
    } else {
      // Handle the case where the request was not successful
      print('Request failed with status code: ${response.statusCode}');
    }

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
        transactionDate = formatDate(selectedDate, [yyyy, '-', mm, '-', dd]);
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
            title:  Text('Items',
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

                                  gettingItemValues();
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
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,

                            children: [
                              Expanded(
                                child: Container(
                                  height: 50,
                                  child: TextField(

                                    controller: amount,
                                    decoration: InputDecoration(
                                        border: OutlineInputBorder(
                                            borderSide: BorderSide(color: kBlackColor)
                                        ),
                                        labelText: 'Amount'),
                                  ),
                                ),
                              ),
                              SizedBox(width: 10),
                              Expanded(child:  Container(
                                height: 50,
                                child: TextField(
                                  controller: rate,
                                  decoration: InputDecoration(
                                      border: OutlineInputBorder(
                                          borderSide: BorderSide(color: kBlackColor)
                                      ),
                                      labelText: 'Rate'),
                                ),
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
                              Expanded(child:
                              Container(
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
                              ))

                            ],
                          ),
                          const SizedBox(height: 20.0),

                          Container(
                            height: 50,
                            child: TextField(
                              // readOnly: true,
                              controller: stockUom,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide(color: kBlackColor)
                                  ),
                                  labelText: 'Stock UOM'),
                            ),
                          ),
                          const SizedBox(height: 20.0),
                          Container(
                            height: 50,
                            child: TextField(
                              controller: description,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide(color: kBlackColor)
                                  ),
                                  labelText: 'Description'),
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

                                      (itemData[i]['item_code']=itemId);
                                      (itemData[i]['item_name']=itemName.text);
                                      (itemData[i]['schedule_date']=fromDate);
                                      (itemData[i]['qty']=quantityController.text);
                                      (itemData[i]['base_rate']='0');
                                      (itemData[i]['description']=description.text);
                                      (itemData[i]['amount']=amount.text);
                                      (itemData[i]['rate']=rate.text);
                                      (itemData[i]['uom']=initialUom);
                                      (itemData[i]['stock_uom']='Nos');
                                      (itemData[i]['stock_qty']='0');
                                     // (itemData[i]['conversion_factor']=conversionFactor.text);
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
