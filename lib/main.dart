import 'package:erp_next_app/screens/BottomNavScreen.dart';
import 'package:erp_next_app/screens/LoginScreen.dart';
import 'package:erp_next_app/screens/SplashScreen.dart';
import 'package:erp_next_app/screens/Stock%20Request/CreateDeliverytrip.dart';
import 'package:flutter/material.dart';
Future main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // runApp(const MyApp());
  runApp(new MaterialApp(
      debugShowCheckedModeBanner: false,
     /* home: SplashScreen())*/

     home: BottomNavScreen())
  );
}