
import 'package:erp_next_app/screens/Items%20And%20Pricing/GroupListScreen.dart';
import 'package:erp_next_app/screens/Items%20And%20Pricing/ItemAlternativeList.dart';
import 'package:erp_next_app/screens/Items%20And%20Pricing/ItemManufactureList.dart';
import 'package:erp_next_app/screens/Items%20And%20Pricing/ItemPriceListScreen.dart';
import 'package:erp_next_app/screens/Items%20And%20Pricing/PriceRuleList.dart';
import 'package:erp_next_app/screens/Items%20And%20Pricing/ProductBundleList.dart';
import 'package:erp_next_app/screens/Items%20And%20Pricing/ShippingRuleList.dart';
import 'package:erp_next_app/screens/Stock%20Request/DeliveryTripList.dart';
import 'package:erp_next_app/screens/Stock%20Request/PIckList.dart';
import 'package:erp_next_app/screens/Stock%20Request/PurchaseReceiptList.dart';
import 'package:erp_next_app/screens/Stock%20Request/ShowMaterialRequest.dart';
import 'package:erp_next_app/screens/Stock%20Request/StockReconsileList.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import '../Helpers/constant.dart';
import 'Items And Pricing/ShowItemsScreen.dart';
import 'Items And Pricing/ShowPriceListScreen.dart';
import 'Stock Request/DeliveryNoteList.dart';
import 'Stock Request/ShowEntryStock.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  _HomeScreen createState() => _HomeScreen();
}

class _HomeScreen extends State<HomeScreen> {

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.grey[200],

      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /*Search*/
           Padding(
              padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
              child: Container(
                decoration: BoxDecoration(
                  color: kBorderColorTextField,
                  borderRadius: BorderRadius.circular(10.0),
                ),
                child: TextField(
                  decoration: const InputDecoration(
                    prefixIcon: Icon(
                      Icons.search,
                      size: 22,
                      color: Colors.white,
                    ),
                    isDense: true,
                    hintText: 'Search',
                    hintStyle: TextStyle(
                        fontSize: 15,
                        color: Colors.white,
                        fontFamily: 'Mulish',
                        fontWeight: FontWeight.w700),
                    border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
            ),
            /*Items and Pricings*/

            Padding(
              padding: const EdgeInsets.only(top: 15.0,left: 20,right: 20),
              child: Container(
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.all(Radius.circular(10))
                ),

                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 20.0,left: 30),
                      child: Text(
                        "Items And Pricing",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                          fontFamily: 'Roboto',
                        ),
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.only(top: 5,left: 20,right: 20,bottom: 20),
                      child:  Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Column(
                            children: [

                              Padding(
                                  padding: EdgeInsets.only(left: 15, top: 10, right: 15,bottom: 0),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: InkWell(
                                          onTap: (){
                                            Navigator.push(context,MaterialPageRoute(builder: (context) => ShowItemsScreen()));
                                          },
                                          child: Material(
                                            elevation: 3,
                                            child: Container(
                                                height: 150,
                                                width: 150,
                                                alignment: Alignment.center,
                                                decoration: BoxDecoration(
                                                  color: kBgColor,
                                                  borderRadius: BorderRadius.all(
                                                    Radius.circular(12.0),
                                                  ),
                                                ),
                                                child:Column(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  crossAxisAlignment: CrossAxisAlignment.center,
                                                  children: [
                                                    Container(
                                                      height: 80,
                                                      width: 80,
                                                      decoration: BoxDecoration(
                                                        color: appColor,
                                                        borderRadius: BorderRadius.circular(140),
                                                        border: Border.all(color: Colors.white, width: 2),
                                                      ),
                                                      child: IconButton(
                                                        icon: Icon(
                                                          size: 25.0,
                                                          Icons.inventory,
                                                          color: Colors.white,
                                                        ),
                                                        onPressed: () {

                                                        },
                                                      ),),
                                                    SizedBox(
                                                      height: 10,
                                                    ),
                                                    Container(
                                                      child: Text('Items',
                                                        textAlign: TextAlign.center,
                                                        style: TextStyle(
                                                            fontSize: 15,
                                                            color: Colors.black,
                                                            fontWeight: FontWeight.w600,
                                                            fontFamily: 'Roboto'),
                                                      ),
                                                    ),
                                                  ],
                                                )
                                            ),
                                          ),
                                        ),
                                      ),


                                      SizedBox(width: 20,),

                                      Expanded(
                                        child: InkWell(
                                          onTap: (){
                                            Navigator.push(context,MaterialPageRoute(builder: (context) => ShowGroupScreen()));
                                          },
                                          child: Material(
                                            elevation: 3,
                                            child: Container(
                                                height: 150,
                                                width: 150,
                                                alignment: Alignment.center,
                                                decoration: BoxDecoration(
                                                  color: kBgColor,
                                                  borderRadius: BorderRadius.all(
                                                    Radius.circular(12.0),
                                                  ),
                                                ),
                                                child:Column(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  crossAxisAlignment: CrossAxisAlignment.center,
                                                  children: [
                                                    Container(
                                                      height: 80,
                                                      width: 80,
                                                      decoration: BoxDecoration(
                                                        color: appColor,
                                                        borderRadius: BorderRadius.circular(140),
                                                        border: Border.all(color: Colors.white, width: 4),
                                                      ),
                                                      child: IconButton(
                                                        icon: Icon(
                                                          size: 35.0,
                                                          Icons.group,
                                                          color: Colors.white,
                                                        ),
                                                        onPressed: () {

                                                        },
                                                      ),),
                                                    SizedBox(
                                                      height: 10,
                                                    ),
                                                    Container(
                                                      child: Text('Item Group',
                                                        textAlign: TextAlign.center,
                                                        style: TextStyle(
                                                            fontSize: 15,
                                                            color: Colors.black,
                                                            fontWeight: FontWeight.w600,
                                                            fontFamily: 'Roboto'),
                                                      ),
                                                    ),
                                                  ],
                                                )
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  )
                              ),

                              Padding(
                                  padding: EdgeInsets.only(left: 15, top: 10, right: 15,bottom: 0),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: InkWell(
                                          onTap: (){
                                            Navigator.push(context,MaterialPageRoute(builder: (context) => ShowPriceListScreen()));
                                          },
                                          child: Material(
                                            elevation: 3,
                                            child: Container(
                                                height: 150,
                                                width: 150,
                                                alignment: Alignment.center,
                                                decoration: BoxDecoration(
                                                  color: kBgColor,
                                                  borderRadius: BorderRadius.all(
                                                    Radius.circular(12.0),
                                                  ),
                                                ),
                                                child:Column(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  crossAxisAlignment: CrossAxisAlignment.center,
                                                  children: [
                                                    Container(
                                                      height: 80,
                                                      width: 80,
                                                      decoration: BoxDecoration(
                                                        color: appColor,
                                                        borderRadius: BorderRadius.circular(140),
                                                        border: Border.all(color: Colors.white, width: 2),
                                                      ),
                                                      child: IconButton(
                                                        icon: Icon(
                                                          size: 35.0,
                                                          Icons.currency_rupee,
                                                          color: Colors.white,
                                                        ),
                                                        onPressed: () {

                                                        },
                                                      ),),
                                                    SizedBox(
                                                      height: 10,
                                                    ),
                                                    Container(
                                                      child: Text('Price List',
                                                        textAlign: TextAlign.center,
                                                        style: TextStyle(
                                                            fontSize: 15,
                                                            color: Colors.black,
                                                            fontWeight: FontWeight.w600,
                                                            fontFamily: 'Roboto'),
                                                      ),
                                                    ),
                                                  ],
                                                )
                                            ),
                                          ),
                                        ),
                                      ),

                                      SizedBox(width: 20,),

                                      Expanded(
                                        child: InkWell(
                                          onTap: (){
                                            Navigator.push(context,MaterialPageRoute(builder: (context) => ItemPriceListScreen()));
                                          },
                                          child: Material(
                                            elevation: 3,
                                            child: Container(
                                                height: 150,
                                                width: 150,
                                                alignment: Alignment.center,
                                                decoration: BoxDecoration(
                                                  color: kBgColor,
                                                  borderRadius: BorderRadius.all(
                                                    Radius.circular(12.0),
                                                  ),
                                                ),
                                                child:Column(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  crossAxisAlignment: CrossAxisAlignment.center,
                                                  children: [
                                                    Container(
                                                      height: 80,
                                                      width: 80,
                                                      decoration: BoxDecoration(
                                                        color: appColor,
                                                        borderRadius: BorderRadius.circular(140),
                                                        border: Border.all(color: Colors.white, width: 4),
                                                      ),
                                                      child: IconButton(
                                                        icon: Icon(
                                                          size: 35.0,
                                                          Icons.list_alt,
                                                          color: Colors.white,
                                                        ),
                                                        onPressed: () {

                                                        },
                                                      ),),
                                                    SizedBox(
                                                      height: 10,
                                                    ),
                                                    Container(
                                                      child: Text('Item Price',
                                                        textAlign: TextAlign.center,
                                                        style: TextStyle(
                                                            fontSize: 15,
                                                            color: Colors.black,
                                                            fontWeight: FontWeight.w600,
                                                            fontFamily: 'Roboto'),
                                                      ),
                                                    ),
                                                  ],
                                                )
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  )
                              ),
                              Padding(
                                  padding: EdgeInsets.only(left: 15, top: 10, right: 15,bottom: 0),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: InkWell(
                                          onTap: (){
                                            Navigator.push(context,MaterialPageRoute(builder: (context) => ShippingPriceList()));
                                          },
                                          child: Material(
                                            elevation: 3,
                                            child: Container(
                                                height: 150,
                                                width: 150,
                                                alignment: Alignment.center,
                                                decoration: BoxDecoration(
                                                  color: kBgColor,
                                                  borderRadius: BorderRadius.all(
                                                    Radius.circular(12.0),
                                                  ),
                                                ),
                                                child:Column(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  crossAxisAlignment: CrossAxisAlignment.center,
                                                  children: [
                                                    Container(
                                                      height: 80,
                                                      width: 80,
                                                      decoration: BoxDecoration(
                                                        color: appColor,
                                                        borderRadius: BorderRadius.circular(140),
                                                        border: Border.all(color: Colors.white, width: 2),
                                                      ),
                                                      child: IconButton(
                                                        icon: Icon(
                                                          size: 35.0,
                                                          Icons.local_shipping,
                                                          color: Colors.white,
                                                        ),
                                                        onPressed: () {

                                                        },
                                                      ),),
                                                    SizedBox(
                                                      height: 10,
                                                    ),
                                                    Container(
                                                      child: Text('Shipping Rule',
                                                        textAlign: TextAlign.center,
                                                        style: TextStyle(
                                                            fontSize: 15,
                                                            color: Colors.black,
                                                            fontWeight: FontWeight.w600,
                                                            fontFamily: 'Roboto'),
                                                      ),
                                                    ),
                                                  ],
                                                )
                                            ),
                                          ),
                                        ),
                                      ),

                                      SizedBox(width: 20,),

                                      Expanded(
                                        child: InkWell(
                                          onTap: (){
                                            Navigator.push(context,MaterialPageRoute(builder: (context) => PriceRuleList()));
                                          },
                                          child: Material(
                                            elevation: 3,
                                            child: Container(
                                                height: 150,
                                                width: 150,
                                                alignment: Alignment.center,
                                                decoration: BoxDecoration(
                                                  color: kBgColor,
                                                  borderRadius: BorderRadius.all(
                                                    Radius.circular(12.0),
                                                  ),
                                                ),
                                                child:Column(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  crossAxisAlignment: CrossAxisAlignment.center,
                                                  children: [
                                                    Container(
                                                      height: 80,
                                                      width: 80,
                                                      decoration: BoxDecoration(
                                                        color: appColor,
                                                        borderRadius: BorderRadius.circular(140),
                                                        border: Border.all(color: Colors.white, width: 4),
                                                      ),
                                                      child: IconButton(
                                                        icon: Icon(
                                                          size: 35.0,
                                                          Icons.rule,
                                                          color: Colors.white,
                                                        ),
                                                        onPressed: () {

                                                        },
                                                      ),),
                                                    SizedBox(
                                                      height: 10,
                                                    ),
                                                    Container(
                                                      child: Text('Price Rule',
                                                        textAlign: TextAlign.center,
                                                        style: TextStyle(
                                                            fontSize: 15,
                                                            color: Colors.black,
                                                            fontWeight: FontWeight.w600,
                                                            fontFamily: 'Roboto'),
                                                      ),
                                                    ),
                                                  ],
                                                )
                                            ),
                                          ),
                                        ),
                                      ),



                                    ],
                                  )
                              ),

                              Padding(
                                  padding: EdgeInsets.only(left: 15, top: 10, right: 15,bottom: 0),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: InkWell(
                                          onTap: (){
                                            Navigator.push(context,MaterialPageRoute(builder: (context) => ItemAlternativeListScreen()));
                                          },
                                          child: Material(
                                            elevation: 3,
                                            child: Container(
                                                height: 150,
                                                width: 150,
                                                alignment: Alignment.center,
                                                decoration: BoxDecoration(
                                                  color: kBgColor,
                                                  borderRadius: BorderRadius.all(
                                                    Radius.circular(12.0),
                                                  ),
                                                ),
                                                child:Column(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  crossAxisAlignment: CrossAxisAlignment.center,
                                                  children: [
                                                    Container(
                                                      height: 80,
                                                      width: 80,
                                                      decoration: BoxDecoration(
                                                        color: appColor,
                                                        borderRadius: BorderRadius.circular(140),
                                                        border: Border.all(color: Colors.white, width: 2),
                                                      ),
                                                      child: IconButton(
                                                        icon: Icon(
                                                          size: 35.0,
                                                          Icons.alternate_email,
                                                          color: Colors.white,
                                                        ),
                                                        onPressed: () {

                                                        },
                                                      ),),
                                                    SizedBox(
                                                      height: 10,
                                                    ),
                                                    Container(
                                                      child: Text('Item Alternative',
                                                        textAlign: TextAlign.center,
                                                        style: TextStyle(
                                                            fontSize: 15,
                                                            color: Colors.black,
                                                            fontWeight: FontWeight.w600,
                                                            fontFamily: 'Roboto'),
                                                      ),
                                                    ),
                                                  ],
                                                )
                                            ),
                                          ),
                                        ),
                                      ),

                                      SizedBox(width: 20,),

                                      Expanded(
                                        child: InkWell(
                                          onTap: (){
                                            Navigator.push(context,MaterialPageRoute(builder: (context) => ItemManufactureListScreen()));
                                          },
                                          child: Material(
                                            elevation: 3,
                                            child: Container(
                                                height: 150,
                                                width: 150,
                                                alignment: Alignment.center,
                                                decoration: BoxDecoration(
                                                  color: kBgColor,
                                                  borderRadius: BorderRadius.all(
                                                    Radius.circular(12.0),
                                                  ),
                                                ),
                                                child:Column(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  crossAxisAlignment: CrossAxisAlignment.center,
                                                  children: [
                                                    Container(
                                                      height: 80,
                                                      width: 80,
                                                      decoration: BoxDecoration(
                                                        color: appColor,
                                                        borderRadius: BorderRadius.circular(140),
                                                        border: Border.all(color: Colors.white, width: 4),
                                                      ),
                                                      child: IconButton(
                                                        icon: Icon(
                                                          size: 35.0,
                                                          Icons.build_circle,
                                                          color: Colors.white,
                                                        ),
                                                        onPressed: () {

                                                        },
                                                      ),),
                                                    SizedBox(
                                                      height: 10,
                                                    ),
                                                    Container(
                                                      child: Text('Item Manufacturer',
                                                        textAlign: TextAlign.center,
                                                        style: TextStyle(
                                                            fontSize: 15,
                                                            color: Colors.black,
                                                            fontWeight: FontWeight.w600,
                                                            fontFamily: 'Roboto'),
                                                      ),
                                                    ),
                                                  ],
                                                )
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  )
                              ),
                              Padding(
                                  padding: EdgeInsets.only(left: 15, top: 10, right: 15,bottom: 0),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: InkWell(
                                          onTap: (){
                                            Navigator.push(context,MaterialPageRoute(builder: (context) => ProductBundleList()));
                                          },
                                          child: Material(
                                            elevation: 3,
                                            child: Container(
                                                height: 150,
                                                width: 150,
                                                alignment: Alignment.center,
                                                decoration: BoxDecoration(
                                                  color: kBgColor,
                                                  borderRadius: BorderRadius.all(
                                                    Radius.circular(12.0),
                                                  ),
                                                ),
                                                child:Column(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  crossAxisAlignment: CrossAxisAlignment.center,
                                                  children: [
                                                    Container(
                                                      height: 80,
                                                      width: 80,
                                                      decoration: BoxDecoration(
                                                        color: appColor,
                                                        borderRadius: BorderRadius.circular(140),
                                                        border: Border.all(color: Colors.white, width: 2),
                                                      ),
                                                      child: IconButton(
                                                        icon: Icon(
                                                          size: 35.0,
                                                          Icons.alternate_email,
                                                          color: Colors.white,
                                                        ),
                                                        onPressed: () {

                                                        },
                                                      ),),
                                                    SizedBox(
                                                      height: 10,
                                                    ),
                                                    Container(
                                                      child: Text('Product Bundle',
                                                        textAlign: TextAlign.center,
                                                        style: TextStyle(
                                                            fontSize: 15,
                                                            color: Colors.black,
                                                            fontWeight: FontWeight.w600,
                                                            fontFamily: 'Roboto'),
                                                      ),
                                                    ),
                                                  ],
                                                )
                                            ),
                                          ),
                                        ),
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

            /*Stock Transactions*/

            Padding(
              padding: const EdgeInsets.only(top: 20.0,left: 20,right: 20),
              child: Container(
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.all(Radius.circular(10))
                ),

                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 20.0,left: 30),
                      child: Text(
                        "Stock Transactions",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                          fontFamily: 'Roboto',
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 5,left: 20,right: 20,bottom: 20),
                      child:  Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Column(
                            children: [

                              Padding(
                                  padding: EdgeInsets.only(left: 15, top: 10, right: 15,bottom: 0),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: InkWell(
                                          onTap: (){
                                            Navigator.push(context,MaterialPageRoute(builder: (context) => ShowMaterialRequest()));
                                          },
                                          child: Material(
                                            elevation: 3,
                                            child: Container(
                                                height: 150,
                                                width: 150,
                                                alignment: Alignment.center,
                                                decoration: BoxDecoration(
                                                  color: kBgColor,
                                                  borderRadius: BorderRadius.all(
                                                    Radius.circular(12.0),
                                                  ),
                                                ),
                                                child:Column(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  crossAxisAlignment: CrossAxisAlignment.center,
                                                  children: [
                                                    Container(
                                                      height: 80,
                                                      width: 80,
                                                      decoration: BoxDecoration(
                                                        color: appColor,
                                                        borderRadius: BorderRadius.circular(140),
                                                        border: Border.all(color: Colors.white, width: 2),
                                                      ),
                                                      child: IconButton(
                                                        icon: Icon(
                                                          size: 35.0,
                                                          Icons.request_quote,
                                                          color: Colors.white,
                                                        ),
                                                        onPressed: () {

                                                        },
                                                      ),),
                                                    SizedBox(
                                                      height: 10,
                                                    ),
                                                    Container(
                                                      child: Text('Material Request',
                                                        textAlign: TextAlign.center,
                                                        style: TextStyle(
                                                            fontSize: 15,
                                                            color: Colors.black,
                                                            fontWeight: FontWeight.w600,
                                                            fontFamily: 'Roboto'),
                                                      ),
                                                    ),
                                                  ],
                                                )
                                            ),
                                          ),
                                        ),
                                      ),


                                      SizedBox(width: 20,),

                                      Expanded(
                                        child: InkWell(
                                          onTap: (){
                                            Navigator.push(context,MaterialPageRoute(builder: (context) => ShowStockEntry()));
                                          },
                                          child: Material(
                                            elevation: 3,
                                            child: Container(
                                                height: 150,
                                                width: 150,
                                                alignment: Alignment.center,
                                                decoration: BoxDecoration(
                                                  color: kBgColor,
                                                  borderRadius: BorderRadius.all(
                                                    Radius.circular(12.0),
                                                  ),
                                                ),
                                                child:Column(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  crossAxisAlignment: CrossAxisAlignment.center,
                                                  children: [
                                                    Container(
                                                      height: 80,
                                                      width: 80,
                                                      decoration: BoxDecoration(
                                                        color: appColor,
                                                        borderRadius: BorderRadius.circular(140),
                                                        border: Border.all(color: Colors.white, width: 4),
                                                      ),
                                                      child: IconButton(
                                                        icon: Icon(
                                                          size: 35.0,
                                                          Icons.transit_enterexit_outlined,
                                                          color: Colors.white,
                                                        ),
                                                        onPressed: () {

                                                        },
                                                      ),),
                                                    SizedBox(
                                                      height: 10,
                                                    ),
                                                    Container(
                                                      child: Text('Stock Entry',
                                                        textAlign: TextAlign.center,
                                                        style: TextStyle(
                                                            fontSize: 15,
                                                            color: Colors.black,
                                                            fontWeight: FontWeight.w600,
                                                            fontFamily: 'Roboto'),
                                                      ),
                                                    ),
                                                  ],
                                                )
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  )
                              ),
                              Padding(
                                  padding: EdgeInsets.only(left: 15, top: 10, right: 15,bottom: 0),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: InkWell(
                                          onTap: (){
                                            Navigator.push(context,MaterialPageRoute(builder: (context) => DeliveryNoteList()));
                                          },
                                          child: Material(
                                            elevation: 3,
                                            child: Container(
                                                height: 150,
                                                width: 150,
                                                alignment: Alignment.center,
                                                decoration: BoxDecoration(
                                                  color: kBgColor,
                                                  borderRadius: BorderRadius.all(
                                                    Radius.circular(12.0),
                                                  ),
                                                ),
                                                child:Column(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  crossAxisAlignment: CrossAxisAlignment.center,
                                                  children: [
                                                    Container(
                                                      height: 80,
                                                      width: 80,
                                                      decoration: BoxDecoration(
                                                        color: appColor,
                                                        borderRadius: BorderRadius.circular(140),
                                                        border: Border.all(color: Colors.white, width: 2),
                                                      ),
                                                      child: IconButton(
                                                        icon: Icon(
                                                          size: 35.0,
                                                          Icons.note,
                                                          color: Colors.white,
                                                        ),
                                                        onPressed: () {

                                                        },
                                                      ),),
                                                    SizedBox(
                                                      height: 10,
                                                    ),
                                                    Container(
                                                      child: Text('Delivery Note',
                                                        textAlign: TextAlign.center,
                                                        style: TextStyle(
                                                            fontSize: 15,
                                                            color: Colors.black,
                                                            fontWeight: FontWeight.w600,
                                                            fontFamily: 'Roboto'),
                                                      ),
                                                    ),
                                                  ],
                                                )
                                            ),
                                          ),
                                        ),
                                      ),

                                      SizedBox(width: 20,),

                                      Expanded(
                                        child: InkWell(
                                          onTap: (){
                                            Navigator.push(context,MaterialPageRoute(builder: (context) => PurchaseReceiptList()));
                                          },
                                          child: Material(
                                            elevation: 3,
                                            child: Container(
                                                height: 150,
                                                width: 150,
                                                alignment: Alignment.center,
                                                decoration: BoxDecoration(
                                                  color: kBgColor,
                                                  borderRadius: BorderRadius.all(
                                                    Radius.circular(12.0),
                                                  ),
                                                ),
                                                child:Column(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  crossAxisAlignment: CrossAxisAlignment.center,
                                                  children: [
                                                    Container(
                                                      height: 80,
                                                      width: 80,
                                                      decoration: BoxDecoration(
                                                        color: appColor,
                                                        borderRadius: BorderRadius.circular(140),
                                                        border: Border.all(color: Colors.white, width: 4),
                                                      ),
                                                      child: IconButton(
                                                        icon: Icon(
                                                          size: 35.0,
                                                          Icons.receipt,
                                                          color: Colors.white,
                                                        ),
                                                        onPressed: () {

                                                        },
                                                      ),),
                                                    SizedBox(
                                                      height: 10,
                                                    ),
                                                    Container(
                                                      child: Text('Purchase Receipt',
                                                        textAlign: TextAlign.center,
                                                        style: TextStyle(
                                                            fontSize: 15,
                                                            color: Colors.black,
                                                            fontWeight: FontWeight.w600,
                                                            fontFamily: 'Roboto'),
                                                      ),
                                                    ),
                                                  ],
                                                )
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  )
                              ),
                              Padding(
                                  padding: EdgeInsets.only(left: 15, top: 10, right: 15,bottom: 0),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: InkWell(
                                          onTap: (){
                                            Navigator.push(context,MaterialPageRoute(builder: (context) => PickList()));
                                          },
                                          child: Material(
                                            elevation: 3,
                                            child: Container(
                                                height: 150,
                                                width: 150,
                                                alignment: Alignment.center,
                                                decoration: BoxDecoration(
                                                  color: kBgColor,
                                                  borderRadius: BorderRadius.all(
                                                    Radius.circular(12.0),
                                                  ),
                                                ),
                                                child:Column(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  crossAxisAlignment: CrossAxisAlignment.center,
                                                  children: [
                                                    Container(
                                                      height: 80,
                                                      width: 80,
                                                      decoration: BoxDecoration(
                                                        color: appColor,
                                                        borderRadius: BorderRadius.circular(140),
                                                        border: Border.all(color: Colors.white, width: 2),
                                                      ),
                                                      child: IconButton(
                                                        icon: Icon(
                                                          size: 35.0,
                                                          Icons.wheelchair_pickup,
                                                          color: Colors.white,
                                                        ),
                                                        onPressed: () {

                                                        },
                                                      ),),
                                                    SizedBox(
                                                      height: 10,
                                                    ),
                                                    Container(
                                                      child: Text('Pick List',
                                                        textAlign: TextAlign.center,
                                                        style: TextStyle(
                                                            fontSize: 15,
                                                            color: Colors.black,
                                                            fontWeight: FontWeight.w600,
                                                            fontFamily: 'Roboto'),
                                                      ),
                                                    ),
                                                  ],
                                                )
                                            ),
                                          ),
                                        ),
                                      ),

                                      SizedBox(width: 20,),

                                      Expanded(
                                        child: InkWell(
                                          onTap: (){
                                            Navigator.push(context,MaterialPageRoute(builder: (context) => DeliveryTripList()));
                                          },
                                          child: Material(
                                            elevation: 3,
                                            child: Container(
                                                height: 150,
                                                width: 150,
                                                alignment: Alignment.center,
                                                decoration: BoxDecoration(
                                                  color: kBgColor,
                                                  borderRadius: BorderRadius.all(
                                                    Radius.circular(12.0),
                                                  ),
                                                ),
                                                child:Column(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  crossAxisAlignment: CrossAxisAlignment.center,
                                                  children: [
                                                    Container(
                                                      height: 80,
                                                      width: 80,
                                                      decoration: BoxDecoration(
                                                        color: appColor,
                                                        borderRadius: BorderRadius.circular(140),
                                                        border: Border.all(color: Colors.white, width: 4),
                                                      ),
                                                      child: IconButton(
                                                        icon: Icon(
                                                          size: 35.0,
                                                          Icons.route,
                                                          color: Colors.white,
                                                        ),
                                                        onPressed: () {

                                                        },
                                                      ),),
                                                    SizedBox(
                                                      height: 10,
                                                    ),
                                                    Container(
                                                      child: Text('Delivery Trip',
                                                        textAlign: TextAlign.center,
                                                        style: TextStyle(
                                                            fontSize: 15,
                                                            color: Colors.black,
                                                            fontWeight: FontWeight.w600,
                                                            fontFamily: 'Roboto'),
                                                      ),
                                                    ),
                                                  ],
                                                )
                                            ),
                                          ),
                                        ),
                                      ),



                                    ],
                                  )
                              ),


                              Padding(
                                  padding: EdgeInsets.only(left: 15, top: 10, right: 15,bottom: 0),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: InkWell(
                                          onTap: (){
                                            Navigator.push(context,MaterialPageRoute(builder: (context) => StockReconsileList()));
                                          },
                                          child: Material(
                                            elevation: 3,
                                            child: Container(
                                                height: 150,
                                                width: 150,
                                                alignment: Alignment.center,
                                                decoration: BoxDecoration(
                                                  color: kBgColor,
                                                  borderRadius: BorderRadius.all(
                                                    Radius.circular(12.0),
                                                  ),
                                                ),
                                                child:Column(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  crossAxisAlignment: CrossAxisAlignment.center,
                                                  children: [
                                                    Container(
                                                      height: 80,
                                                      width: 80,
                                                      decoration: BoxDecoration(
                                                        color: appColor,
                                                        borderRadius: BorderRadius.circular(140),
                                                        border: Border.all(color: Colors.white, width: 2),
                                                      ),
                                                      child: IconButton(
                                                        icon: Icon(
                                                          size: 35.0,
                                                          Icons.alternate_email,
                                                          color: Colors.white,
                                                        ),
                                                        onPressed: () {

                                                        },
                                                      ),),
                                                    SizedBox(
                                                      height: 10,
                                                    ),
                                                    Container(
                                                      child: Text('Stock Reconciliation',
                                                        textAlign: TextAlign.center,
                                                        style: TextStyle(
                                                            fontSize: 15,
                                                            color: Colors.black,
                                                            fontWeight: FontWeight.w600,
                                                            fontFamily: 'Roboto'),
                                                      ),
                                                    ),
                                                  ],
                                                )
                                            ),
                                          ),
                                        ),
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
            )



          ],
        ),
      ),
    );
  }


}
