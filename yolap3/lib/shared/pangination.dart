
import 'package:flutter/material.dart';

class PaginationWidget extends StatelessWidget {
  final bool isActive;
  const PaginationWidget({super.key, required this.isActive});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: isActive ? 12 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: isActive
            ? Color.fromARGB(255, 30, 1, 134)
            : Colors.grey.shade300,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}
