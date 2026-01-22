import 'package:flutter/material.dart';

class Task1 extends StatelessWidget {
  final int counter;

  const Task1({super.key, required this.counter});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 36),
      decoration: BoxDecoration(
        color: Colors.blueAccent.withOpacity(0.25),
        borderRadius: BorderRadius.circular(80),
      ),
      child: Text(
        "$counter",
        style: const TextStyle(
          color: Colors.white,
          fontSize: 34,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
