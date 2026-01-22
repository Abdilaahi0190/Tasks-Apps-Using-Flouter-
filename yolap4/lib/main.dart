import 'package:flutter/material.dart';
// import 'package:yolap4/screens/onboarding/onboarding_screen_1.dart';
import 'package:yolap4/screens/sign_upp/verifying.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Verifying());
  }
}
