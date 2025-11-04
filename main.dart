import 'package:flutter/material.dart';
import 'trip_detail_screen.dart';
import 'trip_result_Screen.dart';

void main() {
  runApp(MaterialApp(title: "Trip Expense Calculation",
  initialRoute: '/',
  routes: {
    '/' : (context) => TripDetailsScreen(),
    '/result' : (context)=> TripResultScreen()
  },

  ));
}
