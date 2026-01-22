// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:yolap2/Tasks/task1.dart';
import 'package:yolap2/Tasks/task_action.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int power = 30; 

  void increasePower() {
    setState(() {
      power += 10;
    });
  }

  void decreasePower() {
    if (power > 0) {
      setState(() {
        power -= 10;
      });
    }
  }

  void resetPower() {
    setState(() {
      power = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 90),
              decoration: const BoxDecoration(color: Colors.blueAccent),
              child: Column(
                children: [
                  Task1(counter: power),

                  Text(
                    "Player Power",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const Spacer(),

                  Row(
                    // spacing: 20,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      TaskAction(
                        icon: Icons.restart_alt,
                        tooltipMessage: "Recharge",
                        tooltipBgColor: Colors.orange,
                        onTap: resetPower,
                      ),
                      const SizedBox(width: 12),
                      TaskAction(
                        icon: Icons.flash_on,
                        isLarge: true,
                        tooltipMessage: "Charge Power",
                        tooltipBgColor: Colors.green,
                        onTap: increasePower,
                      ),
                      const SizedBox(width: 12),
                      TaskAction(
                        icon: Icons.flash_off,
                        tooltipMessage: "Use Power",
                        tooltipBgColor: Colors.redAccent,
                        onTap: decreasePower,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
