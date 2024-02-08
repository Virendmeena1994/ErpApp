import 'package:date_format/date_format.dart';
import 'package:dio/dio.dart';
import 'package:erp_next_app/screens/Stock%20Request/AddAdditionalCost.dart';
import 'package:erp_next_app/screens/Stock%20Request/AddDeliveryTripLocation.dart';
import 'package:erp_next_app/screens/Stock%20Request/AddItemMaterial.dart';
import 'package:erp_next_app/screens/Stock%20Request/AddPickListItem.dart';
import 'package:erp_next_app/screens/Stock%20Request/AddStockEntryMaterial.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../helpers/constant.dart';
import '../../services/BaseURL.dart';
import './Models/DeliveryTripListModel.dart';

class CreateDeliverytrip extends StatefulWidget {
  final DeliveryTripListModel? itemListModel;
  final int? index;

  const CreateDeliverytrip(
      {Key? key, @required this.itemListModel, @required this.index})
      : super(key: key);

  @override
  _CreateDeliverytrip createState() =>
      _CreateDeliverytrip(this.itemListModel, this.index);
}

class _CreateDeliverytrip extends State<CreateDeliverytrip> {
  DeliveryTripListModel? itemListModel;
  int? index;
  _CreateDeliverytrip(this.itemListModel, this.index);

  String initialComp = 'Select Company';
  String compId = '99';

  bool checkTerms = false;
  bool _isLoading = true;

  String strLoginId = "";
  String strLoginUserType = "";

  var compListName = [
    'Select Company',
  ];

  var compListId = [
    '99',
  ];

  String initialDriver = 'Driver';
  String driverId = '99';

  var driverListName = [
    'Driver',
    'Add New Driver',
  ];

  var driverListId = [
    '99',
    '98',
  ];

  String initialVehicle = 'Vehicle';
  String vehicleId = '99';

  var vehicleListName = [
    'Vehicle',
    'Add New Vehicle',
  ];

  var vehicleListId = [
    '99',
    '98',
  ];

  String initialAddress = 'Address';
  String addressId = '99';

  var addressListName = [
    'Address',
    'Add New Address',
  ];

  var addressListId = [
    '99',
    '98',
  ];

  List<DataRow> _rowList = [];
  void _addRow() {
    // Built in Flutter Method.
    setState(() {
      // This call to setState tells the Flutter framework that something has
      // changed in this State, which causes it to rerun the build method below.
      _rowList.add(DataRow(cells: <DataCell>[
        DataCell(Center(child: Text('1'))),
        DataCell(Center(child: Text('Virend'))),
        DataCell(Center(child: Text('Warehouse'))),
        DataCell(Center(child: Text('3'))),
        DataCell(Center(child: Text('5'))),
        DataCell(Center(child: Text('3'))),
        DataCell(showEditIcon: true, onTap: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => AddDeliveryTripLocation()));
        }, Center(child: Text('Edit'))),
      ]));
    });
  }

  void _removeRow() {
    // Built in Flutter Method.
    setState(() {
      // This call to setState tells the Flutter framework that something has
      // changed in this State, which causes it to rerun the build method below.
      _rowList.removeAt(2);
    });
  }

  @override
  void initState() {
    super.initState();
    //  getStringValuesSF();
  }

  /*getStringValuesSF() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    //Return String
    strLoginId= prefs.getString('loginUserId')??'';
    strLoginUserType= prefs.getString('loginUserTypeId')??'';
    print(strLoginId);
    getRoles();
    setState(() {

      departmentController = TextEditingController(text: "User");

    });
  }*/

  /*Future<void> AddSystemUser() async {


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

    print(BaseURL.addSystemUser);
    Dio dio = Dio();
    Response response = await dio.post(
      BaseURL.addSystemUser,
      data: {

        "firstName": firstNameController.text,
        "mobileNumber": mobileController.text,
        "emailId": emailController.text,
        "department": departmentController.text,
        "roleId": userTypeId,
        "type":"3",
        "parentId": strLoginId,
        "password": passwordController.text
      },
    );
    try{

      Navigator.pop(context);
      var strStatus = response.data['message'];
      print(response.data['message']);
      if (strStatus == 'Insert Successfully!') {
        Fluttertoast.showToast(
          msg: "System User Added Successfully",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.CENTER,
        );

      } else {
        Fluttertoast.showToast(
          msg: "Something Went Wrong",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.CENTER,
        );
      }
    }
    on DioError catch (e) {
      print(e.response?.data);
      print(e.response?.headers);
    }

  }*/
  /* Future<void> getRoles() async {
    print(BaseURL.getRoleseGroup);
    Dio dio = Dio();
    Response response = await dio.get(
      BaseURL.getRoleseGroup+'Type=Role&PartyId='+strLoginId,
    );
    try{
      var strStatus = response.data['responseCode'];
      print(response.data['responseCode']);
      if (strStatus == '000') {
        userTypeModel = UserTypeModel.fromJson(response.data);
        setState(() {
          for(var i=0;i<userTypeModel!.data!.length;i++){
            if(userTypeModel?.data?[i].id!=0&&userTypeModel?.data?[i].id!=5){
              itemListName.add(userTypeModel?.data?[i].text??'');
              itemListId.add(userTypeModel?.data?[i].id??'');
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

  }*/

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
              'Delivery Trip',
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
                            padding: EdgeInsets.symmetric(horizontal: 10),
                            decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(color: Colors.black38),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(3))),
                            margin: EdgeInsets.symmetric(horizontal: 0),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton(
                                isExpanded: true,
                                iconEnabledColor: Colors.white,
                                style: TextStyle(
                                    color: Colors.black, fontSize: 16),
                                dropdownColor: Colors.white,
                                focusColor: Colors.black,
                                value: initialComp,
                                icon: Icon(
                                  Icons.keyboard_arrow_down,
                                  color: Colors.black,
                                ),
                                items: compListName.map((String items) {
                                  return DropdownMenuItem(
                                      value: items, child: Text(items));
                                }).toList(),
                                onChanged: (String? newValue) {
                                  setState(() {
                                    initialComp = newValue ?? '';

                                    for (int i = 0;
                                        i < compListName.length;
                                        i++) {
                                      if (initialComp == compListName[i]) {
                                        compId = compListId[i];
                                      }
                                    }
                                    print(initialComp);
                                    print(compId);
                                  });
                                },
                              ),
                            ),
                          ),
                          const SizedBox(height: 20.0),
                          Card(
                            elevation: 1,
                            //color: Colors.greenAccent[100],
                            child: SizedBox(
                              width: MediaQuery.of(context).size.width,
                              // height: 500,
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  children: [
                                    //SizedBox
                                    const Align(
                                      alignment: Alignment.topLeft,
                                      child: Text(
                                        'Delivery Details',
                                        style: TextStyle(
                                          fontSize: 20,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                        ), //Textstyle
                                      ),
                                    ), //Text
                                    const SizedBox(height: 20),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Expanded(
                                          child: Container(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 10),
                                            decoration: BoxDecoration(
                                                color: Colors.white,
                                                border: Border.all(
                                                    color: Colors.black38),
                                                borderRadius: BorderRadius.all(
                                                    Radius.circular(3))),
                                            margin: EdgeInsets.symmetric(
                                                horizontal: 0),
                                            child: DropdownButtonHideUnderline(
                                              child: DropdownButton(
                                                isExpanded: true,
                                                iconEnabledColor: Colors.white,
                                                style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: 16),
                                                dropdownColor: Colors.white,
                                                focusColor: Colors.black,
                                                value: initialDriver,
                                                icon: Icon(
                                                  Icons.keyboard_arrow_down,
                                                  color: Colors.black,
                                                ),
                                                items: driverListName
                                                    .map((String items) {
                                                  var backgroundColor =
                                                      (items.contains(
                                                              'Add New Driver'))
                                                          ? Colors.blue
                                                          : Colors.black;
                                                  return DropdownMenuItem(
                                                      value: items,
                                                      child: Text(
                                                        items,
                                                        style: TextStyle(
                                                          fontSize: 16,
                                                          color:
                                                              backgroundColor,
                                                        ),
                                                      ));
                                                }).toList(),
                                                onChanged: (String? newValue) {
                                                  setState(() {
                                                    initialDriver =
                                                        newValue ?? '';

                                                    for (int i = 0;
                                                        i <
                                                            driverListName
                                                                .length;
                                                        i++) {
                                                      if (initialDriver ==
                                                          driverListName[i]) {
                                                        driverId =
                                                            driverListId[i];
                                                      }
                                                    }
                                                    print(initialDriver);
                                                    print(driverId);
                                                    if (initialDriver ==
                                                        'Add New Driver') {
                                                      showDialog(
                                                          context: context,
                                                          builder: (BuildContext
                                                                  context) =>
                                                              driverPopup);
                                                    }
                                                  });
                                                },
                                              ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 10),
                                        Expanded(
                                          child: Container(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 10),
                                            decoration: BoxDecoration(
                                                color: Colors.white,
                                                border: Border.all(
                                                    color: Colors.black38),
                                                borderRadius: BorderRadius.all(
                                                    Radius.circular(3))),
                                            margin: EdgeInsets.symmetric(
                                                horizontal: 0),
                                            child: DropdownButtonHideUnderline(
                                              child: DropdownButton(
                                                isExpanded: true,
                                                iconEnabledColor: Colors.white,
                                                style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: 16),
                                                dropdownColor: Colors.white,
                                                focusColor: Colors.black,
                                                value: initialVehicle,
                                                icon: Icon(
                                                  Icons.keyboard_arrow_down,
                                                  color: Colors.black,
                                                ),
                                                items: vehicleListName
                                                    .map((String items) {
                                                  var backgroundColor =
                                                      (items.contains(
                                                              'Add New Vehicle'))
                                                          ? Colors.blue
                                                          : Colors.black;
                                                  return DropdownMenuItem(
                                                      value: items,
                                                      child: Text(
                                                        items,
                                                        style: TextStyle(
                                                          fontSize: 16,
                                                          color:
                                                              backgroundColor,
                                                        ),
                                                      ));
                                                }).toList(),
                                                onChanged: (String? newValue) {
                                                  setState(() {
                                                    initialVehicle =
                                                        newValue ?? '';

                                                    for (int i = 0;
                                                        i <
                                                            vehicleListName
                                                                .length;
                                                        i++) {
                                                      if (initialVehicle ==
                                                          vehicleListName[i]) {
                                                        vehicleId =
                                                            vehicleListId[i];
                                                      }
                                                    }
                                                    print(initialVehicle);
                                                    print(vehicleId);
                                                    if (initialVehicle ==
                                                        'Add New Vehicle') {
                                                      showDialog(
                                                          context: context,
                                                          builder: (BuildContext
                                                                  context) =>
                                                              vehiclePopup);
                                                    }
                                                  });
                                                },
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 20.0),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Expanded(
                                          child: Container(
                                            height: 50,
                                            child: TextField(
                                              decoration: InputDecoration(
                                                  border: OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                          color: kBlackColor)),
                                                  labelText: 'Name'),
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 10),
                                        Expanded(
                                          child: Container(
                                            height: 50,
                                            child: TextField(
                                              decoration: InputDecoration(
                                                  border: OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                          color: kBlackColor)),
                                                  labelText: 'Departure Time'),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 20.0),

                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Expanded(
                                          child: Container(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 10),
                                            decoration: BoxDecoration(
                                                color: Colors.white,
                                                border: Border.all(
                                                    color: Colors.black38),
                                                borderRadius: BorderRadius.all(
                                                    Radius.circular(3))),
                                            margin: EdgeInsets.symmetric(
                                                horizontal: 0),
                                            child: DropdownButtonHideUnderline(
                                              child: DropdownButton(
                                                isExpanded: true,
                                                iconEnabledColor: Colors.white,
                                                style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: 16),
                                                dropdownColor: Colors.white,
                                                focusColor: Colors.black,
                                                value: initialAddress,
                                                icon: Icon(
                                                  Icons.keyboard_arrow_down,
                                                  color: Colors.black,
                                                ),
                                                items: addressListName
                                                    .map((String items) {
                                                  var backgroundColor =
                                                      (items.contains(
                                                              'Add New Address'))
                                                          ? Colors.blue
                                                          : Colors.black;
                                                  return DropdownMenuItem(
                                                      value: items,
                                                      child: Text(
                                                        items,
                                                        style: TextStyle(
                                                          fontSize: 16,
                                                          color:
                                                              backgroundColor,
                                                        ),
                                                      ));
                                                }).toList(),
                                                onChanged: (String? newValue) {
                                                  setState(() {
                                                    initialAddress =
                                                        newValue ?? '';

                                                    for (int i = 0;
                                                        i <
                                                            addressListName
                                                                .length;
                                                        i++) {
                                                      if (initialAddress ==
                                                          addressListName[i]) {
                                                        addressId =
                                                            addressListId[i];
                                                      }
                                                    }
                                                    print(initialAddress);
                                                    print(addressId);
                                                    if (initialAddress ==
                                                        'Add New Address') {
                                                      showDialog(
                                                          context: context,
                                                          builder: (BuildContext
                                                                  context) =>
                                                              addressPopup);
                                                    }
                                                  });
                                                },
                                              ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 10),
                                        Expanded(
                                          child: Container(
                                            height: 50,
                                            child: TextField(
                                              decoration: InputDecoration(
                                                  border: OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                          color: kBlackColor)),
                                                  labelText: 'Total Distance'),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 10.0),
                                    //SizedBox
                                    //Text
                                  ],
                                ), //Column
                              ), //Padding
                            ), //SizedBox
                          ),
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
                                        'Delivery Stops',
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
                                                label: Text('Customer'),
                                              ),
                                              DataColumn(
                                                label: Text('Address Name'),
                                              ),
                                              DataColumn(
                                                label: Container(
                                                  child: Text('Lock'),
                                                ),
                                              ),
                                              DataColumn(
                                                label: Text('Delivery Note'),
                                              ),
                                              DataColumn(
                                                label:
                                                    Text('Estimated Arrival'),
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
                                            rows: _rowList)), //Text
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
                                                  _addRow();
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
                                            width: 100,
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
                                                  _rowList.removeLast();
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
                                onPressed: () {},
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

  Dialog driverPopup = Dialog(
    child: Container(
      width: 360.0,
      height: 350.0,
      color: Colors.white,
      child: Column(
        children: <Widget>[
          Container(
            width: 360.0,
            height: 50,
            color: Colors.white,
            child: Center(
              child: Text(
                'Driver',
                style: TextStyle(color: Colors.black, fontSize: 20.0),
              ),
            ),
          ),
          Divider(
            height: 1,
            color: Colors.grey,
          ),
          const SizedBox(height: 20.0),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Container(
              height: 50,
              child: TextField(
                decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderSide: BorderSide(color: kBlackColor)),
                    labelText: ' Full Name'),
              ),
            ),
          ),
          SizedBox(width: 10),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Container(
              height: 50,
              child: TextField(
                decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderSide: BorderSide(color: kBlackColor)),
                    labelText: 'Transporter'),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: 40, left: 10, right: 10),
            child: Container(
              // Your Button
              width: double.infinity,
              height: 40,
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
                onPressed: () {},
              ),
            ),
          ),
        ],
      ),
    ),
  );
  Dialog vehiclePopup = Dialog(
    child: Container(
      width: 360.0,
      height: 480.0,
      color: Colors.white,
      child: Column(
        children: <Widget>[
          Container(
            width: 360.0,
            height: 50,
            color: Colors.white,
            child: Center(
              child: Text(
                'Vehicle',
                style: TextStyle(color: Colors.black, fontSize: 20.0),
              ),
            ),
          ),
          Divider(
            height: 1,
            color: Colors.grey,
          ),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Container(
              height: 50,
              child: TextField(
                decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderSide: BorderSide(color: kBlackColor)),
                    labelText: 'License Plate'),
              ),
            ),
          ),
          SizedBox(width: 10),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Container(
              height: 50,
              child: TextField(
                decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderSide: BorderSide(color: kBlackColor)),
                    labelText: 'Make'),
              ),
            ),
          ),
          SizedBox(width: 10),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Container(
              height: 50,
              child: TextField(
                decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderSide: BorderSide(color: kBlackColor)),
                    labelText: 'Model'),
              ),
            ),
          ),
          SizedBox(width: 10),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Container(
              height: 50,
              child: TextField(
                decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderSide: BorderSide(color: kBlackColor)),
                    labelText: 'Odometer Value (Last)'),
              ),
            ),
          ),
          SizedBox(width: 10),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Container(
              height: 50,
              child: TextField(
                decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderSide: BorderSide(color: kBlackColor)),
                    labelText: 'Fuel UOM'),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: 20, left: 10, right: 10),
            child: Container(
              // Your Button
              width: double.infinity,
              height: 40,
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
                onPressed: () {},
              ),
            ),
          ),
        ],
      ),
    ),
  );
  Dialog addressPopup = Dialog(
    child: Container(
      width: 360.0,
      height: 480.0,
      color: Colors.white,
      child: Column(
        children: <Widget>[
          Container(
            width: 360.0,
            height: 50,
            color: Colors.white,
            child: Center(
              child: Text(
                'Address',
                style: TextStyle(color: Colors.black, fontSize: 20.0),
              ),
            ),
          ),
          Divider(
            height: 1,
            color: Colors.grey,
          ),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Container(
              height: 50,
              child: TextField(
                decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderSide: BorderSide(color: kBlackColor)),
                    labelText: 'Address Title'),
              ),
            ),
          ),
          SizedBox(width: 10),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Container(
              height: 50,
              child: TextField(
                decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderSide: BorderSide(color: kBlackColor)),
                    labelText: 'Address Line 1'),
              ),
            ),
          ),
          SizedBox(width: 10),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Container(
              height: 50,
              child: TextField(
                decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderSide: BorderSide(color: kBlackColor)),
                    labelText: 'City/Town'),
              ),
            ),
          ),
          SizedBox(width: 10),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Container(
              height: 50,
              child: TextField(
                decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderSide: BorderSide(color: kBlackColor)),
                    labelText: 'Country'),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: 20, left: 10, right: 10),
            child: Container(
              // Your Button
              width: double.infinity,
              height: 40,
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
                onPressed: () {},
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
