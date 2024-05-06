import 'package:dio/dio.dart';
import 'package:erp_next_app/screens/Transactions/Model/BudgetModel.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Helpers/constant.dart';
import '../../helpers/APIService.dart';
import 'CreateBudget.dart';

class BudgetList extends StatefulWidget {
  const BudgetList({super.key});

  @override
  State<BudgetList> createState() => _BudgetListState();
}

class _BudgetListState extends State<BudgetList> {


  BudgetModel? budgetModel;
  bool _isLoading = true;
  bool itemNotFound = false;
  String strToken='';
  String strUserID='';
  TextEditingController searchController = TextEditingController();
  @override
  void initState() {
    super.initState();
    getStringValuesSF();

  }


  getStringValuesSF() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    //Return String
    strToken= prefs.getString('userToken')??'';
    strUserID= prefs.getString('strUserID')??'';
    print(strToken);
    print(strUserID);
    getItemGroup();

  }
  Future<void> getItemGroup() async {

    APIService service=APIService();
    var params=["name",
      "budget_against",
      "company",
      "cost_center",
      "project",
      "fiscal_year",
      "monthly_distribution",
      "applicable_on_material_request",
      "action_if_annual_budget_exceeded_on_mr",
      "action_if_accumulated_monthly_budget_exceeded_on_mr",
      "applicable_on_purchase_order",
      "action_if_annual_budget_exceeded_on_po",
      "action_if_accumulated_monthly_budget_exceeded_on_po",
      "applicable_on_booking_actual_expenses",
      "action_if_annual_budget_exceeded",
      "action_if_accumulated_monthly_budget_exceeded",
      "address",
      "about_us_settings"
    ];
    String forname='Budget';
    Response response= await service.getData(strToken, strUserID,forname,params);
    try{
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        budgetModel = BudgetModel.fromJson(response.data);
        setState(() {
          setState(() {
            print(budgetModel?.data?.response?.length);
            if(budgetModel?.data?.response?.length!=0&&budgetModel?.data?.response?.length!=null){
              _isLoading = false;
              itemNotFound = true;
            }
            else{
              _isLoading = false;
              itemNotFound = false;
            }

          });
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


  Future<void> getFilterGroup() async {

    APIService service=APIService();
    var params=["name",
      "budget_against",
      "company",
      "cost_center",
      "project",
      "fiscal_year",
      "monthly_distribution",
      "applicable_on_material_request",
      "action_if_annual_budget_exceeded_on_mr",
      "action_if_accumulated_monthly_budget_exceeded_on_mr",
      "applicable_on_purchase_order",
      "action_if_annual_budget_exceeded_on_po",
      "action_if_accumulated_monthly_budget_exceeded_on_po",
      "applicable_on_booking_actual_expenses",
      "action_if_annual_budget_exceeded",
      "action_if_accumulated_monthly_budget_exceeded",
      "address",
      "about_us_settings"
    ];
    String forname='Budget';
    String strData=searchController.text;
    var searchParams=["name","like", "$strData%"];
    Response response= await service.getFilterData(strToken, strUserID,forname,params,searchParams);
    try{
      var resData = response.data['data'];
      var strStatus = resData['status'];
      print(strStatus);
      if (strStatus == 'Success') {
        budgetModel = BudgetModel.fromJson(response.data);
        setState(() {
          setState(() {
            print(budgetModel?.data?.response?.length);
            if(budgetModel?.data?.response?.length!=0&&budgetModel?.data?.response?.length!=null){
              _isLoading = false;
              itemNotFound = true;
            }
            else{
              _isLoading = false;
              itemNotFound = false;
            }

          });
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
                'Budget',
                style: TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Roboto'),
              ),
              actions: <Widget>[
                InkWell(
                    customBorder: new CircleBorder(),
                    onTap: ()async {


                      SharedPreferences prefs = await SharedPreferences.getInstance();
                      prefs.setBool('editStatus', false);
                      prefs.setBool('createStatus', true);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CreateBudget(),
                        ),
                      ).then((value) {
                        getItemGroup();
                      });


                    },
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Icon(Icons.add),
                    )
                )
              ]
          ),
          body:



          _isLoading?
          const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children:  [
              Center(
                child: CircularProgressIndicator(
                  backgroundColor: Colors.grey,
                  valueColor: AlwaysStoppedAnimation(Colors.red),
                  strokeWidth: 3,
                ),
              ),
              SizedBox(height: 20),
              Text('Loading',
                  style: TextStyle(
                      fontSize: 14,
                      color: Colors.black,
                      fontWeight:
                      FontWeight.bold,
                      fontFamily:
                      'Poppins-Semibold')),
            ],
          ) : itemNotFound==true?

          AnimationLimiter(
            child: Padding(
              padding: EdgeInsets.only(top: 0),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [



                    Padding(
                      padding: const EdgeInsets.only(top: 0, left: 0, right: 0),
                      child: Container(
                        height: MediaQuery.of(context).size.height,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.only(
                              topRight: Radius.circular(0.0),
                              topLeft: Radius.circular(0.0),
                              bottomRight: Radius.circular(0.0),
                              bottomLeft: Radius.circular(0.0)),
                        ),
                        child: Padding(
                          padding: EdgeInsets.only(
                              top: 20.0,
                              left: 20.0,
                              right: 20.0,
                              bottom: 20.0),
                          child: Column(children: [
                            SizedBox(height: 10.0),
                            Padding(
                              padding: const EdgeInsets.only(left: 5, right: 5, top: 5),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.grey[350],
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                                child: TextField(
                                  controller: searchController,
                                  onChanged: (value) {
                                    getFilterGroup();
                                  },
                                  decoration: const InputDecoration(
                                    prefixIcon: Icon(
                                      Icons.search,
                                      size: 22,
                                      color: Colors.black,
                                    ),
                                    isDense: true,
                                    hintText: 'Search',
                                    hintStyle: TextStyle(
                                        fontSize: 15,
                                        color: Colors.black,
                                        fontFamily: 'Mulish',
                                        fontWeight: FontWeight.w700),
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide.none,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 20.0),

                            Expanded(
                                child: ListView.builder(
                                  scrollDirection: Axis.vertical,
                                  shrinkWrap: true,
                                  physics: const BouncingScrollPhysics(),
                                  itemCount: budgetModel?.data?.response?.length,
                                  itemBuilder: (context, index) {
                                    return InkWell(
                                        onTap: ()async{

                                          SharedPreferences prefs = await SharedPreferences.getInstance();
                                          prefs.setBool('editStatus', true);
                                          prefs.setBool('createStatus', false);
                                          Navigator.push(context,MaterialPageRoute(builder: (context) =>
                                              CreateBudget(budgetModel: budgetModel,index:index)),

                                          ).then((value) {
                                            getItemGroup();
                                          });
                                        },

                                        child: AnimationConfiguration.staggeredList(
                                          position: 4,
                                          duration: const Duration(milliseconds: 300),
                                          child: SlideAnimation(
                                            verticalOffset: 44.0,
                                            child: FadeInAnimation(
                                              child: Container(
                                                child: Card(
                                                  child: Padding(
                                                    padding:
                                                    const EdgeInsets.only(top: 10.0,bottom: 10,left: 10,right: 10),
                                                    child: Row(
                                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                      children: <Widget>[
                                                        Container(
                                                          height: 40,
                                                          width: MediaQuery.of(context).size.width * 0.7, // Adjust width as needed

                                                          child: Padding(
                                                            padding: EdgeInsets.only(right: 10),
                                                            child: Align(
                                                              alignment: Alignment.centerLeft,
                                                              child: Text(
                                                                budgetModel?.data?.response?[index].name??
                                                                '',
                                                                overflow: TextOverflow.ellipsis,
                                                                style:
                                                                TextStyle(
                                                                  fontSize: 18,
                                                                  color: Colors.black,
                                                                  fontFamily: 'Roboto',
                                                                  fontWeight: FontWeight.w500,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),

                                                        IconButton(
                                                          icon: const Icon(Icons.arrow_forward_ios, size: 18),
                                                          onPressed: () {
                                                            // ...
                                                          },
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        )


                                    );
                                  },
                                )
                            ),
                            SizedBox(height: 40.0),
                          ]

                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ):
          Column(
            children: [
              SizedBox(height: 10.0),
              Padding(
                padding: const EdgeInsets.only(left:20, right: 20, top: 30),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[350],
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  child: TextField(
                    controller: searchController,
                    onChanged: (value) {
                      getFilterGroup();
                    },
                    decoration: const InputDecoration(
                      prefixIcon: Icon(
                        Icons.search,
                        size: 22,
                        color: Colors.black,
                      ),
                      isDense: true,
                      hintText: 'Search',
                      hintStyle: TextStyle(
                          fontSize: 15,
                          color: Colors.black,
                          fontFamily: 'Mulish',
                          fontWeight: FontWeight.w700),
                      border: OutlineInputBorder(
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
              ),
              Center(
                child: Padding(
                    padding: EdgeInsets.only(left: 20,right: 20, top: 40,bottom: 40),
                    child: Text(
                      'Not found',
                      style: TextStyle(
                          fontSize: 20,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Poppins-Semibold'),
                    )),

              ),
            ],
          )
      ),
    );
  }
}
