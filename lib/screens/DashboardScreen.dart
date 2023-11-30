import 'package:flutter/material.dart';
import '../Helpers/constant.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  _DashboardScreen createState() => _DashboardScreen();
}




class _DashboardScreen extends State<DashboardScreen> {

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
                        "Dashboard",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                          fontFamily: 'Roboto',
                        ),
                      ),
                    ),
                  /*  Container(
                        padding: EdgeInsets.fromLTRB(0, 0, 20, 0),
                        child: SfCircularChart(
                            legend: Legend(
                                isVisible: true,
                                width: "130",
                                legendItemBuilder:
                                    (String name, dynamic series, dynamic point, int index) {
                                  return Container(
                                    width: 174,
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          children: [
                                            Container(
                                              decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(40),
                                                  color: point.color),
                                              height: 15,
                                              width: 15,
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.fromLTRB(9.0, 8, 15, 9),
                                              child: Text(
                                                point.x.toString(),
                                                style: const TextStyle(
                                                    color: kBlackColor,
                                                    fontSize: 13,
                                                    fontWeight: FontWeight.w500),
                                                textAlign: TextAlign.left,
                                              ),
                                            ),
                                          ],
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.fromLTRB(9.0, 8, 15, 9),
                                          child: Row(
                                            children: [
                                              Text(
                                                point.y.toString(),
                                                style: TextStyle(
                                                    color: kBlackColor,
                                                    fontSize: 13,
                                                    fontWeight: FontWeight.w500),
                                              ),
                                              Text(
                                                "%",
                                                style: TextStyle(
                                                    color: kBlackColor,
                                                    fontSize: 13,
                                                    fontWeight: FontWeight.w500),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                }),
                            series: <CircularSeries>[
                              DoughnutSeries<ChartData, String>(
                                  dataSource: chartData,
                                  pointColorMapper: (ChartData data, _) => data.color,
                                  xValueMapper: (ChartData data, _) => data.mobile,
                                  yValueMapper: (ChartData data, _) => data.sale,
                                  innerRadius: '55%'),
                            ],
                            annotations: <CircularChartAnnotation>[
                              CircularChartAnnotation(
                                widget: Container(
                                    child: const Text(
                                      'Mobile',
                                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                                    )),
                              )
                            ]))*/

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
