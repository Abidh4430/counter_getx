import 'package:counter_getx/counter_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';


void main() {
  runApp(GetMaterialApp(
    home: CounterScreen(),
    debugShowCheckedModeBanner: false,
  ));
}