import 'package:flutter/material.dart';

class FormHeader extends StatelessWidget {
  const FormHeader({
    super.key,
    required this.heading,
    required this.subheading,
    this.showLogo = true,
    this.textAlign = TextAlign.center,
  });

  final String heading;
  final String subheading;
  final bool showLogo;
  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: textAlign == TextAlign.left
            ? CrossAxisAlignment.start
            : textAlign == TextAlign.right
                ? CrossAxisAlignment.end
                : CrossAxisAlignment.center,
        children: [
          // Logo
          if (showLogo == true)
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                image: DecorationImage(
                  image: AssetImage("assets/logo.png"),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          if (showLogo == true) const SizedBox(height: 24),

          // Heading & Subheading
          Text(
            heading,
            textAlign: textAlign,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            subheading,
            textAlign: textAlign,
            style: TextStyle(
              fontSize: 16,
              color: Color(0xFF6B7280),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
