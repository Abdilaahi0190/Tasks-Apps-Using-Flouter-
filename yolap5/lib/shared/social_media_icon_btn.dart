import 'package:flutter/material.dart';

class SocialMediaIconBtn extends StatelessWidget {
  const SocialMediaIconBtn({super.key, required this.iconPath, this.onTap});

  final String iconPath;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      style: IconButton.styleFrom(
        side: BorderSide(color: Colors.grey, width: 1.0),
      ),
      onPressed: onTap,
      icon: Image.asset(iconPath, width: 48, height: 48),
    );
  }
}
