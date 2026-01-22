import 'package:flutter/material.dart';

class TaskAction extends StatelessWidget {
  final IconData icon;
  final bool isLarge;
  final String tooltipMessage;
  final Color tooltipBgColor;
  final VoidCallback onTap;

  const TaskAction({
    super.key,
    required this.icon,
    this.isLarge = false,
    required this.tooltipMessage,
    this.tooltipBgColor = Colors.white,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltipMessage,
      decoration: BoxDecoration(
        color: tooltipBgColor.withAlpha(9),
        borderRadius: BorderRadius.circular(12),
      ),
      child: IconButton(
        onPressed: onTap,

        iconSize: isLarge ? 48 : 28,
        style: IconButton.styleFrom(
          backgroundColor: tooltipBgColor.withAlpha(200),
          foregroundColor: Colors.white,
          padding: EdgeInsets.all(isLarge ? 24 : 12),
        ),
        icon: Icon(icon),
      ),
    );
  }
}
