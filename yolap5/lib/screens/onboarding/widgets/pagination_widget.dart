import 'package:flutter/material.dart';

class PaginationWidget extends StatelessWidget {
  const PaginationWidget({super.key, required this.isActive});

  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: isActive ? 26 : 6,
      height: 6,
      decoration: BoxDecoration(
        color: isActive ? Color(0xFF5130DD) : Color(0xFFE0D8FF),
        borderRadius: BorderRadius.circular(100),
      ),
    );
  }
}
