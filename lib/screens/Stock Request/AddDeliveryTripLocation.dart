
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
import 'Models/VehicleModel.dart';

class AddDeliveryTripLocation extends StatefulWidget {
  List<Map<String, dynamic>> itemData = [];
  final int? index;


   AddDeliveryTripLocation({Key? key,required this.itemData, @required this.index}) : super(key: key);

  @override
  _AddDeliveryTripLocation createState() => _AddDeliveryTripLocation(this.itemData, this.index);
}

class _AddDeliveryTripLocation extends State<AddDeliveryTripLocation> {

  List<Map<String, dynamic>> itemData = [];
  int? index;
  _AddDeliveryTripLocation(this.itemData, this.index);

  DateTime selectedDate = DateTime.now();
  var transactionDate;
  String fromDate = 'Arrival Time';

  late var address = TextEditingController();
  late var customerName = TextEditingController();
  var itemNumber;
  String strToken = '';
  String strUserID = '';
  bool strEditAddOn=false;
  bool strCreateAddOn=false;
  String initialCustomer = '99';
  String customerId = 'Customer';

  var customerListName = [
    '99',
  ];

  var customerListId = [
    'Customer',
  ];


  ItemGroupModel? itemGroupModel;
  VehicleModel? vehicleModel;
  String initialAddress = 'Address';
  String addressId = '99';

  var addressListName = [
    'Address',
  ];

  var addressListId = [
    '99',

  ];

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
    getAddress();
    getCustomer();

    if(strEditAddOn==true){

      customerId=itemData[itemNumber]['customer'];
      customerName.text=itemData[itemNumber]['customer_name'];
      initialAddress=itemData[itemNumber]['address'];
      fromDate=itemData[itemNumber]['estimated_arrival'];

    }

    setState(() {});
  }
  Future<void> getCustomer() async {

    Dio dio = Dio();
    Response response = await dio.get(
      // BaseURL.getItemGroup+'Type=Role&PartyId='+strLoginId,
      BaseURL.getCustomer+'sid='+strToken,
    );
    try{
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        itemGroupModel = ItemGroupModel.fromJson(response.data);
        setState(() {
          for(var i=0;i<itemGroupModel!.data!.response!.length;i++){
            customerListName.add(itemGroupModel?.data?.response?[i].label??'');
            customerListId.add(itemGroupModel?.data?.response?[i].value??'');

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
  Future<void> getAddress() async {

    Dio dio = Dio();
    Response response = await dio.get(
      // BaseURL.getItemGroup+'Type=Role&PartyId='+strLoginId,
      BaseURL.getAddress+'sid='+strToken,
    );
    try{
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        vehicleModel = VehicleModel.fromJson(response.data);
        setState(() {
          for(var i=0;i<vehicleModel!.data!.response!.length;i++){
            addressListName.add(vehicleModel?.data?.response?[i].label??'');
            addressListId.add(vehicleModel?.data?.response?[i].value??'');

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
            title:  Text('Delivery Trip Location',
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
                              items: customerListId,
                              popupProps: PopupProps.menu(
                                showSearchBox: true,
                              ),
                              dropdownButtonProps: DropdownButtonProps(color: Colors.black,),
                              dropdownDecoratorProps: DropDownDecoratorProps(
                                textAlignVertical: TextAlignVertical.center,

                              ),
                              onChanged: (value) {
                                setState(() {
                                  customerId = value.toString();
                                  for(int i=0;i<customerListId.length;i++){
                                    if(customerId==customerListId[i]){
                                      initialCustomer=customerListName[i];
                                    }
                                  }

                                  setState(() {
                                    customerName.text=initialCustomer;
                                  });
                                  print(initialCustomer);
                                  print(customerId);
                                });
                              },
                              selectedItem: customerId,
                            ),
                          ),
                          const SizedBox(height: 20.0),

                          Container(
                            height: 50,
                            child: TextField(
                              controller: customerName,
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: kBlackColor)),
                                  labelText: 'Customer Name'),
                            ),
                          ),

                          const SizedBox(height: 20.0),
                          Container(

                            decoration: BoxDecoration(
                                color: Colors.white,

                                borderRadius: BorderRadius.all(Radius.circular(3))
                            ),
                            margin: EdgeInsets.symmetric(horizontal: 0),
                            child: DropdownSearch<String>(
                              items: addressListName,
                              popupProps: PopupProps.menu(
                                showSearchBox: true,
                              ),
                              dropdownButtonProps: DropdownButtonProps(color: Colors.black,),
                              dropdownDecoratorProps: DropDownDecoratorProps(
                                textAlignVertical: TextAlignVertical.center,

                              ),
                              onChanged: (value) {
                                setState(() {
                                  initialAddress = value.toString();
                                  for(int i=0;i<addressListName.length;i++){
                                    if(initialAddress==addressListName[i]){
                                      addressId=addressListId[i];
                                    }
                                  }
                                  print(initialAddress);
                                  print(addressId);
                                });
                              },
                              selectedItem: initialAddress,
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

                                      (itemData[i]['customer']=customerId);
                                      (itemData[i]['address']=initialAddress);
                                      (itemData[i]['lock']="0");
                                      (itemData[i]['estimated_arrival']=fromDate);
                                      (itemData[i]['lat']="0.0");
                                      (itemData[i]['lng']="0.0");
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
