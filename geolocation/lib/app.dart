import 'package:flutter/material.dart';
import 'package:geolocation/screens/home_screeen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomeScreeen(),
    );
  }
}
