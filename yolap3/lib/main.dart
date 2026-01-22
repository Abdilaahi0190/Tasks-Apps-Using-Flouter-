import 'package:flutter/material.dart';
import 'package:yolap3/onboarding/screan_one.dart';

void main() {
  runApp(const MYaPP());
}

class MYaPP extends StatelessWidget {
  const MYaPP({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: ScreanOne());
  }
}
