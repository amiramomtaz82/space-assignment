import 'package:flutter/material.dart';
import 'package:space/screens/screen_zero.dart';
import 'package:space/screens/home.dart';
import 'package:space/screens/planet_details.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:ScreenZero(),
      routes: {"home":(context)=>Home(),
    "planet_details":(context)=>PlanetDetails(),
      }



    );

  }
}

