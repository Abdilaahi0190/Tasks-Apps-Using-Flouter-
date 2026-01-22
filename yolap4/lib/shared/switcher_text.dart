import 'package:flutter/material.dart';

class SwitcherText extends StatelessWidget {
  const SwitcherText({
    super.key,
    required this.label,
    required this.actionText,
    required this.onActionTap,
  });

  final String label;
  final String actionText;
  final VoidCallback onActionTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(label, style: TextStyle(color: Colors.grey)),
        TextButton(
          onPressed: onActionTap,
          child: Text(
            actionText,
            style: TextStyle(
              color: Color(0xFF5130DD),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
