
import 'package:erp_next_app/screens/Accounts/CostCenterList.dart';
import 'package:erp_next_app/screens/Accounts/CustomerGroupList.dart';
import 'package:erp_next_app/screens/Accounts/CustomerList.dart';
import 'package:erp_next_app/screens/Accounts/PurchaseOrderInvoiceList.dart';
import 'package:erp_next_app/screens/Accounts/PurchaseOrderList.dart';
import 'package:erp_next_app/screens/Accounts/SalesOrderList.dart';
import 'package:erp_next_app/screens/Accounts/SalesInvoiceList.dart';
import 'package:erp_next_app/screens/Accounts/SalesPartnerList.dart';
import 'package:erp_next_app/screens/Accounts/SupplierGroupList.dart';
import 'package:erp_next_app/screens/Accounts/SupplierList.dart';
import 'package:erp_next_app/screens/Settings/UomConverionList.dart';
import 'package:erp_next_app/screens/Transactions/BankList.dart';
import 'package:erp_next_app/screens/Transactions/ClosingVoucherList.dart';
import 'package:erp_next_app/screens/Transactions/JournalEntryList.dart';
import 'package:erp_next_app/screens/Transactions/JournalEntryTemplateList.dart';
import 'package:erp_next_app/screens/Transactions/ModePaymentList.dart';
import 'package:erp_next_app/screens/Transactions/PaymentEntryList.dart';
import 'package:erp_next_app/screens/Transactions/TaxCategoryList.dart';
import 'package:erp_next_app/screens/Transactions/TaxWithholdCategoryList.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../Helpers/constant.dart';
import 'Accounts/AccountList.dart';
import 'Transactions/AccountingDimensionList.dart';
import 'Transactions/AccountingPeriodList.dart';
import 'Transactions/BankAccountList.dart';
import 'Transactions/BudgetList.dart';
import 'Transactions/ItemTaxTemplateList.dart';
import 'Transactions/MonthlyDistributionList.dart';
import 'Transactions/PaymentTermList.dart';
import 'Transactions/PurchaseTaxesAndChargesTemplateList.dart';
import 'Transactions/SalesTaxesAndChargesTemplateList.dart';


class AccountScreen extends StatefulWidget {
  const AccountScreen({Key? key}) : super(key: key);

  @override
  _AccountScreen createState() => _AccountScreen();
}

class _AccountScreen extends State<AccountScreen> {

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
                        "Account",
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
                                            Navigator.push(context,MaterialPageRoute(builder: (context) => CostCenterList()));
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
                                                          'assets/images/cost_center.svg',
                                                          // semanticsLabel: 'My SVG Image',
                                                          height: 150,
                                                          width: 150,
                                                        )),
                                                    SizedBox(
                                                      height: 10,
                                                    ),
                                                    Container(
                                                      child: Text('Cost Center',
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
                                            Navigator.push(context,MaterialPageRoute(builder: (context) => SupplierList()));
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
                                                          'assets/images/supplier.svg',
                                                          // semanticsLabel: 'My SVG Image',
                                                          height: 150,
                                                          width: 150,
                                                        )),
                                                    SizedBox(
                                                      height: 10,
                                                    ),
                                                    Container(
                                                      child: Text('Supplier',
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
                                            Navigator.push(context,MaterialPageRoute(builder: (context) => SupplierGroupList()));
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
                                                          'assets/images/supplier_group.svg',
                                                          // semanticsLabel: 'My SVG Image',
                                                          height: 150,
                                                          width: 150,
                                                        )),
                                                    SizedBox(
                                                      height: 10,
                                                    ),
                                                    Container(
                                                      child: Text('Supplier Group',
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
                                            Navigator.push(context,MaterialPageRoute(builder: (context) => SalesOrderList()));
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
                                                          'assets/images/sales_order.svg',
                                                          // semanticsLabel: 'My SVG Image',
                                                          height: 150,
                                                          width: 150,
                                                        )),
                                                    SizedBox(
                                                      height: 10,
                                                    ),
                                                    Container(
                                                      child: Text('Sales Order',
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
                                     /* Expanded(
                                        child: InkWell(
                                          onTap: (){
                                            Navigator.push(context,MaterialPageRoute(builder: (context) => SalesPartnerList()));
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
                                                      child: Text('Sales Partner',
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
                                      ),*/
                                      Expanded(
                                        child: InkWell(
                                          onTap: () {
                                            Navigator.push(context, MaterialPageRoute(builder: (context) => AccountList()));
                                          },
                                          child: Material(
                                            elevation: 3,
                                            child: Container(
                                                height: 150,
                                                width: 150,
                                                alignment: Alignment.center,
                                                decoration: BoxDecoration(
                                                  color: kBgColor,
                                                  borderRadius:
                                                  BorderRadius.all(
                                                    Radius.circular(12.0),
                                                  ),
                                                ),
                                                child: Column(
                                                  mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                                  crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                                  children: [
                                                    Container(
                                                      height: 80,
                                                      width: 80,
                                                      decoration: BoxDecoration(
                                                        color: Colors.white,
                                                        borderRadius:
                                                        BorderRadius.circular(140),
                                                        border: Border.all(
                                                            color: Colors.white, width: 4),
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
                                                      child: Text(
                                                        'Chart of Accounts',
                                                        textAlign:
                                                        TextAlign.center,
                                                        style: TextStyle(
                                                            fontSize: 15,
                                                            color: Colors.black,
                                                            fontWeight:
                                                            FontWeight.w600,
                                                            fontFamily:
                                                            'Roboto'),
                                                      ),
                                                    ),
                                                  ],
                                                )),
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 20,),

                                      Expanded(
                                        child: InkWell(
                                          onTap: (){
                                            Navigator.push(context,MaterialPageRoute(builder: (context) => SalesInvoiceList()));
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
                                                          'assets/images/sales_invoice.svg',
                                                          // semanticsLabel: 'My SVG Image',
                                                          height: 150,
                                                          width: 150,
                                                        )),
                                                    SizedBox(
                                                      height: 10,
                                                    ),
                                                    Container(
                                                      child: Text('Sales Invoice',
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
                                            Navigator.push(context,MaterialPageRoute(builder: (context) => PurchaseOrderList()));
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
                                                        child: Padding(padding:EdgeInsets.all(25),
                                                          child: SvgPicture.asset(
                                                            'assets/images/purchase_order.svg',
                                                            // semanticsLabel: 'My SVG Image',
                                                            height: 150,
                                                            width: 150,
                                                          ),
                                                        )),
                                                    SizedBox(
                                                      height: 10,
                                                    ),
                                                    Container(
                                                      child: Text('Purchase Order',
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

                                      SizedBox(width: 20),

                                      Expanded(
                                        child: InkWell(
                                          onTap: (){
                                            Navigator.push(context,MaterialPageRoute(builder: (context) => PurchaseOrderInvoiceList()));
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
                                                        child: Padding(padding:EdgeInsets.all(25),
                                                          child: SvgPicture.asset(
                                                            'assets/images/purchase_invoice.svg',
                                                            // semanticsLabel: 'My SVG Image',
                                                            height: 150,
                                                            width: 150,
                                                          ),
                                                        )),
                                                    SizedBox(
                                                      height: 10,
                                                    ),
                                                    Container(
                                                      child: Text('Purchase Invoice',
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
                                            Navigator.push(context,MaterialPageRoute(builder: (context) => CustomerList()));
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
                                                          'assets/images/customer.svg',
                                                          // semanticsLabel: 'My SVG Image',
                                                          height: 150,
                                                          width: 150,
                                                        )),
                                                    SizedBox(
                                                      height: 10,
                                                    ),
                                                    Container(
                                                      child: Text('Customer',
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

                                      SizedBox(width: 20),

                                      Expanded(
                                        child: InkWell(
                                          onTap: (){
                                            Navigator.push(context,MaterialPageRoute(builder: (context) => CustomerGroupList()));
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
                                                          'assets/images/customer_group.svg',
                                                          // semanticsLabel: 'My SVG Image',
                                                          height: 150,
                                                          width: 150,
                                                        )),
                                                      // child: IconButton(
                                                      //   icon: Icon(
                                                      //     size: 35.0,
                                                      //     Icons.build_circle,
                                                      //     color: Colors.white,
                                                      //   ),
                                                      //   onPressed: () {
                                                      //
                                                      //   },
                                                      // ),),
                                                    SizedBox(
                                                      height: 10,
                                                    ),
                                                    Container(
                                                      child: Text('Customer Group',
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
                                            Navigator.push(context,MaterialPageRoute(builder: (context) => JournalEntryList()));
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
                                                      child: Text('Journal Entry',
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
                                              Navigator.push(context,MaterialPageRoute(builder: (context) => JournalEntryTemplateList()));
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
                                                      child: Text('Entry Template',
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
                                            //  Navigator.push(context,MaterialPageRoute(builder: (context) => DeliveryNoteList()));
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
                                            Navigator.push(context,MaterialPageRoute(builder: (context) => ModePaymentList()));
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
                                                      child: Text('Mode of Payment',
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
                                             Navigator.push(context,MaterialPageRoute(builder: (context) => PaymentEntryList()));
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
                                                      child: Text('Payment Entry',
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
                                              Navigator.push(context,MaterialPageRoute(builder: (context) => BankList()));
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
                                                      child: Text('Bank',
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
                                            Navigator.push(context,MaterialPageRoute(builder: (context) => TaxCategoryList()));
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
                                                      child: Text('Tax Category',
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

                                      SizedBox(width: 20),

                                      Expanded(
                                        child: InkWell(
                                          onTap: (){
                                            Navigator.push(context,MaterialPageRoute(builder: (context) => TaxWithholdCategoryList()));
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
                                                      child: Text('Withholding Category',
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

///Manvendra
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
                                            Navigator.push(context,MaterialPageRoute(builder: (context) => ClosingVoucherList()));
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
                                                      child: Text('Closing Voucher',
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
