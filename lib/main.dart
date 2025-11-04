import 'package:flutter/material.dart';
import 'package:mobile_programming_flutter/pertemuan5/launchpage.dart';
import 'package:mobile_programming_flutter/pertemuan5/onboardingpage.dart';
import 'package:mobile_programming_flutter/pertemuan6/demoget.dart';
import 'package:mobile_programming_flutter/pertemuan6/home.dart';
import 'package:mobile_programming_flutter/pertemuan7/demopost.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/' : (context) => Home(),
        'demoget' : (context) => Demoget(),
        'demopost' : (context) => Demopost()
      },
      // home: const Home(),
    );
  }
}