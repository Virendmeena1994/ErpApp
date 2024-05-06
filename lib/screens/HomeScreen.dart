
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
import 'package:erp_next_app/screens/Transactions/JournalEntryList.dart';
import 'package:erp_next_app/screens/Transactions/AccountingDimensionList.dart';
import 'package:erp_next_app/screens/Transactions/AccountingPeriodList.dart';
import 'package:erp_next_app/screens/Transactions/BankAccountList.dart';
import 'package:erp_next_app/screens/Transactions/BudgetList.dart';
import 'package:erp_next_app/screens/Transactions/ItemTaxTemplateList.dart';
import 'package:erp_next_app/screens/Transactions/Model/ItemTaxTemplateModel.dart';
import 'package:erp_next_app/screens/Transactions/MonthlyDistributionList.dart';
import 'package:erp_next_app/screens/Transactions/PaymentTermList.dart';
import 'package:erp_next_app/screens/Transactions/PurchaseTaxesAndChargesTemplateList.dart';
import 'package:erp_next_app/screens/Transactions/SalesTaxesAndChargesTemplateList.dart';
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
                                                        color: Colors.white,
                                                        borderRadius: BorderRadius.circular(140),
                                                        border: Border.all(color: Colors.white, width: 2),
                                                      ),
                                                      child: SvgPicture.asset(
                                                        'assets/images/items.svg',
                                                        // semanticsLabel: 'My SVG Image',
                                                        height: 150,
                                                        width: 150,
                                                      )
                                                   ),


                                                    SizedBox(
                                                      height: 10,
                                                    ),
                                                    Container(
                                                      child: Text('Item',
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
                                                        color: Colors.white,
                                                        borderRadius: BorderRadius.circular(140),
                                                        border: Border.all(color: Colors.white, width: 4),
                                                      ),
                                                        child: SvgPicture.asset(
                                                          'assets/images/item_group.svg',
                                                          // semanticsLabel: 'My SVG Image',
                                                          height: 150,
                                                          width: 150,
                                                        )
                                                    ),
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
                                                        color: Colors.white,
                                                        borderRadius: BorderRadius.circular(140),
                                                        border: Border.all(color: Colors.white, width: 2),
                                                      ),
                                                        child: SvgPicture.asset(
                                                          'assets/images/price_list.svg',
                                                          // semanticsLabel: 'My SVG Image',
                                                          height: 150,
                                                          width: 150,
                                                        )),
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
                                                        color: Colors.white,
                                                        borderRadius: BorderRadius.circular(140),
                                                        border: Border.all(color: Colors.white, width: 4),
                                                      ),
                                                        child: SvgPicture.asset(
                                                          'assets/images/item_price.svg',
                                                          // semanticsLabel: 'My SVG Image',
                                                          height: 150,
                                                          width: 150,
                                                        )),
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
                                            Navigator.push(context,MaterialPageRoute(builder: (context) => ShippingRuleList()));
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
                                                        color: Colors.white,
                                                        borderRadius: BorderRadius.circular(140),
                                                        border: Border.all(color: Colors.white, width: 2),
                                                      ),
                                                        child: SvgPicture.asset(
                                                          'assets/images/shipping_rule.svg',
                                                          // semanticsLabel: 'My SVG Image',
                                                          height: 150,
                                                          width: 150,
                                                        )),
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
                                                        color: Colors.white,
                                                        borderRadius: BorderRadius.circular(140),
                                                        border: Border.all(color: Colors.white, width: 4),
                                                      ),
                                                        child: SvgPicture.asset(
                                                          'assets/images/price_rule.svg',
                                                          // semanticsLabel: 'My SVG Image',
                                                          height: 150,
                                                          width: 150,
                                                        )),
                                                    SizedBox(
                                                      height: 10,
                                                    ),
                                                    Container(
                                                      child: Text('Pricing Rule',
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
                                                        color: Colors.white,
                                                        borderRadius: BorderRadius.circular(140),
                                                        border: Border.all(color: Colors.white, width: 2),
                                                      ),
                                                        child: SvgPicture.asset(
                                                          'assets/images/item_alter.svg',
                                                          // semanticsLabel: 'My SVG Image',
                                                          height: 150,
                                                          width: 150,
                                                        )),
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
                                            Navigator.push(context,MaterialPageRoute(builder: (context) => ItemManufactureList()));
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
                                                        color: Colors.white,
                                                        borderRadius: BorderRadius.circular(140),
                                                        border: Border.all(color: Colors.white, width: 4),
                                                      ),
                                                        child: SvgPicture.asset(
                                                          'assets/images/item_manufacture.svg',
                                                          // semanticsLabel: 'My SVG Image',
                                                          height: 150,
                                                          width: 150,
                                                        )),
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
                                                        color: Colors.white,
                                                        borderRadius: BorderRadius.circular(140),
                                                        border: Border.all(color: Colors.white, width: 2),
                                                      ),
                                                        child: Padding(
                                                          padding: EdgeInsets.all(20),
                                                          child: SvgPicture.asset(
                                                            'assets/images/product_bundle.svg',
                                                            // semanticsLabel: 'My SVG Image',
                                                            height: 150,
                                                            width: 150,
                                                          ),
                                                        )),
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
                                                        color: Colors.white,
                                                        borderRadius: BorderRadius.circular(140),
                                                        border: Border.all(color: Colors.white, width: 2),
                                                      ),
                                                        child: SvgPicture.asset(
                                                          'assets/images/material_req.svg',
                                                          // semanticsLabel: 'My SVG Image',
                                                          height: 150,
                                                          width: 150,
                                                        )),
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
                                            Navigator.push(context,MaterialPageRoute(builder: (context) => ShowEntryStock()));
                                           // Navigator.push(context,MaterialPageRoute(builder: (context) => JournalEntryList()));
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
                                                        color: Colors.white,
                                                        borderRadius: BorderRadius.circular(140),
                                                        border: Border.all(color: Colors.white, width: 4),
                                                      ),
                                                        child: SvgPicture.asset(
                                                          'assets/images/stock_entry.svg',
                                                          // semanticsLabel: 'My SVG Image',
                                                          height: 150,
                                                          width: 150,
                                                        )),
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
                                                        color: Colors.white,
                                                        borderRadius: BorderRadius.circular(140),
                                                        border: Border.all(color: Colors.white, width: 2),
                                                      ),
                                                        child: SvgPicture.asset(
                                                          'assets/images/note.svg',
                                                          // semanticsLabel: 'My SVG Image',
                                                          height: 150,
                                                          width: 150,
                                                        )),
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
                                                        color: Colors.white,
                                                        borderRadius: BorderRadius.circular(140),
                                                        border: Border.all(color: Colors.white, width: 4),
                                                      ),
                                                        child: SvgPicture.asset(
                                                          'assets/images/p_receipt.svg',
                                                          // semanticsLabel: 'My SVG Image',
                                                          height: 150,
                                                          width: 150,
                                                        )),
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
                                                        color: Colors.white,
                                                        borderRadius: BorderRadius.circular(140),
                                                        border: Border.all(color: Colors.white, width: 2),
                                                      ),
                                                        child: SvgPicture.asset(
                                                          'assets/images/pick_list.svg',
                                                          // semanticsLabel: 'My SVG Image',
                                                          height: 150,
                                                          width: 150,
                                                        )),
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
                                                        color: Colors.white,
                                                        borderRadius: BorderRadius.circular(140),
                                                        border: Border.all(color: Colors.white, width: 4),
                                                      ),
                                                        child: SvgPicture.asset(
                                                          'assets/images/delivery_trip.svg',
                                                          // semanticsLabel: 'My SVG Image',
                                                          height: 150,
                                                          width: 150,
                                                        )),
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
                                                        color: Colors.white,
                                                        borderRadius: BorderRadius.circular(140),
                                                        border: Border.all(color: Colors.white, width: 2),
                                                      ),
                                                        child: SvgPicture.asset(
                                                          'assets/images/stock_recon.svg',
                                                          // semanticsLabel: 'My SVG Image',
                                                          height: 150,
                                                          width: 150,
                                                        )
                                                    ),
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
            ),









/*Accounting*/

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
                        "Transactions",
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
                                            Navigator.push(context,MaterialPageRoute(builder: (context) =>
                                                PaymentTermList()));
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
                                                          color: Colors.white,
                                                          borderRadius: BorderRadius.circular(140),
                                                          border: Border.all(color: Colors.white, width: 2),
                                                        ),
                                                        child: SvgPicture.asset(
                                                          'assets/images/note.svg',
                                                          // semanticsLabel: 'My SVG Image',
                                                          height: 150,
                                                          width: 150,
                                                        )),
                                                    SizedBox(
                                                      height: 10,
                                                    ),
                                                    Container(
                                                      child: Text('Payment Term',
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
                                            Navigator.push(context,MaterialPageRoute(builder: (context) =>
                                                AccountingDimensionList()));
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
                                                          color: Colors.white,
                                                          borderRadius: BorderRadius.circular(140),
                                                          border: Border.all(color: Colors.white, width: 4),
                                                        ),
                                                        child: SvgPicture.asset(
                                                          'assets/images/note.svg',
                                                          // semanticsLabel: 'My SVG Image',
                                                          height: 150,
                                                          width: 150,
                                                        )),
                                                    SizedBox(
                                                      height: 10,
                                                    ),
                                                    Container(
                                                      child: Text('Accounting Dimension',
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
                                            Navigator.push(context,MaterialPageRoute(builder: (context) =>
                                                AccountingPeriodList()));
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
                                                          color: Colors.white,
                                                          borderRadius: BorderRadius.circular(140),
                                                          border: Border.all(color: Colors.white, width: 2),
                                                        ),
                                                        child: SvgPicture.asset(
                                                          'assets/images/note.svg',
                                                          // semanticsLabel: 'My SVG Image',
                                                          height: 150,
                                                          width: 150,
                                                        )),
                                                    SizedBox(
                                                      height: 10,
                                                    ),
                                                    Container(
                                                      child: Text('Accounting Period',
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
                                            Navigator.push(context,MaterialPageRoute(builder: (context) =>
                                                BankAccountList()));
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
                                                          color: Colors.white,
                                                          borderRadius: BorderRadius.circular(140),
                                                          border: Border.all(color: Colors.white, width: 4),
                                                        ),
                                                        child: SvgPicture.asset(
                                                          'assets/images/note.svg',
                                                          // semanticsLabel: 'My SVG Image',
                                                          height: 150,
                                                          width: 150,
                                                        )),
                                                    SizedBox(
                                                      height: 10,
                                                    ),
                                                    Container(
                                                      child: Text('Bank Account',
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
                                            Navigator.push(context,MaterialPageRoute(builder: (context) =>
                                                MonthlyDistributionList()));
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
                                                          color: Colors.white,
                                                          borderRadius: BorderRadius.circular(140),
                                                          border: Border.all(color: Colors.white, width: 2),
                                                        ),
                                                        child: SvgPicture.asset(
                                                          'assets/images/note.svg',
                                                          // semanticsLabel: 'My SVG Image',
                                                          height: 150,
                                                          width: 150,
                                                        )),
                                                    SizedBox(
                                                      height: 10,
                                                    ),
                                                    Container(
                                                      child: Text('Monthly Distribution',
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
                                            Navigator.push(context,MaterialPageRoute(builder: (context) =>
                                                BudgetList()));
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
                                                          color: Colors.white,
                                                          borderRadius: BorderRadius.circular(140),
                                                          border: Border.all(color: Colors.white, width: 4),
                                                        ),
                                                        child: SvgPicture.asset(
                                                          'assets/images/note.svg',
                                                          // semanticsLabel: 'My SVG Image',
                                                          height: 150,
                                                          width: 150,
                                                        )),
                                                    SizedBox(
                                                      height: 10,
                                                    ),
                                                    Container(
                                                      child: Text('Budget',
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
                                            Navigator.push(context,MaterialPageRoute(builder: (context) =>
                                                SalesTaxesAndChargesTemplateList()));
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
                                                          color: Colors.white,
                                                          borderRadius: BorderRadius.circular(140),
                                                          border: Border.all(color: Colors.white, width: 2),
                                                        ),
                                                        child: SvgPicture.asset(
                                                          'assets/images/note.svg',
                                                          // semanticsLabel: 'My SVG Image',
                                                          height: 150,
                                                          width: 150,
                                                        )),
                                                    SizedBox(
                                                      height: 10,
                                                    ),
                                                    Container(
                                                      child: Text('Sales Taxes and Charges Template',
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
                                            Navigator.push(context,MaterialPageRoute(builder: (context) =>
                                                PurchaseTaxesAndChargesTemplateList()));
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
                                                          color: Colors.white,
                                                          borderRadius: BorderRadius.circular(140),
                                                          border: Border.all(color: Colors.white, width: 4),
                                                        ),
                                                        child: SvgPicture.asset(
                                                          'assets/images/note.svg',
                                                          // semanticsLabel: 'My SVG Image',
                                                          height: 150,
                                                          width: 150,
                                                        )),
                                                    SizedBox(
                                                      height: 10,
                                                    ),
                                                    Container(
                                                      //width: MediaQuery.of(context).size.width * 0.7, // Adjust width as needed

                                                      child: Text('Purchase Taxes and Charges Template',
                                                        textAlign: TextAlign.center,
                                                        maxLines: 2,
                                                        overflow: TextOverflow.ellipsis,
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
                                            Navigator.push(context,MaterialPageRoute(builder: (context) =>
                                                ItemTaxTemplateList()));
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
                                                          color: Colors.white,
                                                          borderRadius: BorderRadius.circular(140),
                                                          border: Border.all(color: Colors.white, width: 2),
                                                        ),
                                                        child: SvgPicture.asset(
                                                          'assets/images/note.svg',
                                                          // semanticsLabel: 'My SVG Image',
                                                          height: 150,
                                                          width: 150,
                                                        )
                                                    ),
                                                    SizedBox(
                                                      height: 10,
                                                    ),
                                                    Container(
                                                      child: Text('Item Tax Template',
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
