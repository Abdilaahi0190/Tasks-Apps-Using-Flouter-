import 'package:flutter/material.dart';

class OrWidget extends StatelessWidget {
  const OrWidget({super.key, required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Line
        Expanded(child: Divider()),

        // Text
        const SizedBox(width: 28),
        Text(text, style: TextStyle(color: Colors.grey)),
        const SizedBox(width: 28),

        // Line
        Expanded(child: Divider()),
      ],
    );
  }
}
