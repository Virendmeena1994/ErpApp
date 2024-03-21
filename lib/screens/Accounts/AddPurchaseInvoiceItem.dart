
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

class AddPurchaseInvoiceItem extends StatefulWidget {
  List<Map<String, dynamic>> itemData = [];
  final int? index;
  AddPurchaseInvoiceItem({super.key,required this.itemData, @required this.index});

  @override
  State<AddPurchaseInvoiceItem> createState() => _AddPurchaseInvoiceItemState(this.itemData, this.index);
}

class _AddPurchaseInvoiceItemState extends State<AddPurchaseInvoiceItem> {
  List<Map<String, dynamic>> itemData = [];
  int? index;
  _AddPurchaseInvoiceItemState(this.itemData, this.index);
  late var AcptquantityController = TextEditingController();
  late var uomController = TextEditingController();
  late var AcceptedqtystockUom = TextEditingController();
  late var UomconversionFactor = TextEditingController();
  //late var description = TextEditingController();
  late var amount = TextEditingController();
  late var rate = TextEditingController();
  late var amountCC = TextEditingController();
  late var rateCC = TextEditingController();
  var itemNumber;
  String strToken = '';
  String strUserID = '';
  bool strEditAddOn=false;
  bool strCreateAddOn=false;


  ItemGroupModel? itemGroupModel;

  String initialItem = '99';
  String itemId = 'Item';

  var itemCodeName = [
    '99',
  ];

  var itemCodeListId = [
    'Item',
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

      itemId=itemData[itemNumber]['item_code'];
      itemName.text=itemData[itemNumber]['item_name'];

      //fromDate=itemData[itemNumber]['schedule_date'];

      AcptquantityController.text=itemData[itemNumber]['Acc_qty'].toString();
      uomController.text=itemData[itemNumber]['uom'];
      AcceptedqtystockUom.text=itemData[itemNumber]['Acc_stock_uom'];
      UomconversionFactor.text=itemData[itemNumber]['Uom_conversion_factor'].toString();
      rate.text=itemData[itemNumber]['rate'].toString();
      amount.text=itemData[itemNumber]['amount'].toString();
      rateCC.text=itemData[itemNumber]['rateCC'].toString();
      amountCC.text=itemData[itemNumber]['amountCC'].toString();

    }


    getItemCode();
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


  var unitListName = [
    'UOM',
  ];

  var unitListId = [
    '99',
  ];

  String initialUnit = 'UOM';
  String unitId = '99';
  // Future<void> getUOMListDropdown() async {
  //   Dio dio = Dio();
  //   Response response = await dio.get(
  //     // BaseURL.getItemGroup+'Type=Role&PartyId='+strLoginId,
  //     BaseURL.getUOM + 'sid=' + strToken,
  //   );
  //   try {
  //     var resData = response.data['data'];
  //     var strStatus = resData['status'];
  //     print(strStatus);
  //     if (strStatus == 'Success') {
  //       itemUnit = ItemUnit.fromJson(response.data);
  //       setState(() {
  //         for (var i = 0; i < itemUnit!.data!.response!.length; i++) {
  //           unitListName.add(itemUnit?.data?.response?[i].label ?? '');
  //           unitListId.add(itemUnit?.data?.response?[i].value ?? '');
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


                          // GestureDetector(
                          //   onTap: () {
                          //     _selectDate(context, 1);
                          //   },
                          //   child: Padding(
                          //     padding: EdgeInsets.only(right: 0),
                          //     child: Container(
                          //       height: 50,
                          //       decoration: BoxDecoration(
                          //           color: Colors.white,
                          //           border: Border.all(color: Colors.black38),
                          //           borderRadius:
                          //           BorderRadius.all(Radius.circular(3))),
                          //       margin: EdgeInsets.symmetric(horizontal: 0),
                          //       child: TextField(
                          //         enabled: false,
                          //         style: TextStyle(
                          //           fontSize: 14,
                          //           color: Colors.black,
                          //           fontFamily: 'OpenSans',
                          //           fontWeight: FontWeight.w700,
                          //         ),
                          //         decoration: InputDecoration(
                          //             prefixIcon: Icon(Icons.date_range,
                          //                 color: kBlackColor),
                          //             border: OutlineInputBorder(
                          //                 borderSide:
                          //                 BorderSide(color: appColor)),
                          //             labelText: fromDate),
                          //       ),
                          //     ),
                          //   ),
                          // ),
                          // const SizedBox(height: 20.0),


                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,

                            children: [
                              Expanded(
                                child:
                                // Container(
                                //   height: 50,
                                //   child: TextField(
                                //     controller: uomController,
                                //     decoration: InputDecoration(
                                //         border: OutlineInputBorder(
                                //             borderSide: BorderSide(color: kBlackColor)
                                //         ),
                                //         labelText: 'UOM'),
                                //   ),
                                // ),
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
                                ),
                              ),
                              SizedBox(width: 10),
                              Expanded(child:  Container(
                                height: 50,
                                child: TextField(
                                  readOnly: true,
                                  controller: UomconversionFactor,
                                  decoration: InputDecoration(
                                      border: OutlineInputBorder(
                                          borderSide: BorderSide(color: kBlackColor)
                                      ),
                                      labelText: 'UOM Conversion Factor'),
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
                                    controller: AcptquantityController,
                                    decoration: InputDecoration(
                                        border: OutlineInputBorder(
                                            borderSide: BorderSide(color: kBlackColor)
                                        ),
                                        labelText: 'Accepted Qty'),
                                  ),
                                ),
                              ),
                              SizedBox(width: 10),
                              Expanded(child:  Container(
                                height: 50,
                                child: TextField(
                                  readOnly: true,
                                  controller: AcceptedqtystockUom,
                                  decoration: InputDecoration(
                                      border: OutlineInputBorder(
                                          borderSide: BorderSide(color: kBlackColor)
                                      ),
                                      labelText: 'Accepted Qty in Stock UOM'),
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
                                    controller: rate,
                                    decoration: InputDecoration(
                                        border: OutlineInputBorder(
                                            borderSide: BorderSide(color: kBlackColor)
                                        ),
                                        labelText: 'Rate'),
                                  ),
                                ),
                              ),
                              SizedBox(width: 10),
                              Expanded(child:  Container(
                                height: 50,
                                child: TextField(
                                  readOnly: true,
                                  controller: rateCC,
                                  decoration: InputDecoration(
                                      border: OutlineInputBorder(
                                          borderSide: BorderSide(color: kBlackColor)
                                      ),
                                      labelText: 'Rate (Company Currency)'),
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
                                    readOnly: true,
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
                                  readOnly: true,
                                  controller: amountCC,
                                  decoration: InputDecoration(
                                      border: OutlineInputBorder(
                                          borderSide: BorderSide(color: kBlackColor)
                                      ),
                                      labelText: 'Amount (Company Currency)'),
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


                                  for (int i = 0; i < itemData.length; i++) {
                                    if(i==index){
                                      (itemData[i]['name']='');
                                      (itemData[i]['item_code']=itemId);
                                      (itemData[i]['item_name']=itemName.text);
                                      //(itemData[i]['schedule_date']=fromDate);
                                      (itemData[i]['Acc_qty']=AcptquantityController.text);
                                      (itemData[i]['basic_rate']='0');
                                      (itemData[i]['Acc_stock_uom']=AcceptedqtystockUom.text);
                                      (itemData[i]['Uom_conversion_factor']=UomconversionFactor.text);
                                      (itemData[i]['uom']=uomController);
                                      (itemData[i]['amount']=amount.text);
                                      (itemData[i]['rate']=rate.text);
                                      (itemData[i]['amountCC']=amountCC.text);
                                      (itemData[i]['rateCC']=rateCC.text);
                                      //(itemData[i]['stock_uom']='Nos');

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
