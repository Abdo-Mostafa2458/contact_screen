import 'package:contact_assign/desing/home_screen.dart';
import 'package:contact_assign/routes/app_routes.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {AppRoutes.homeScreen: (context) => HomeScreen()},
      initialRoute: AppRoutes.homeScreen,
    );
  }
}
