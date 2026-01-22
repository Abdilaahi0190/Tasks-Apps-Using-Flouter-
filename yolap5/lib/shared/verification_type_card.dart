import 'package:flutter/material.dart';

class VerificationTypeCard extends StatelessWidget {
  const VerificationTypeCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.prefixIcon,
    this.isActive = false,
    this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData prefixIcon;
  final bool isActive;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(
              width: 1,
              color: isActive ? Colors.black : Colors.grey.withValues(alpha: 0.5)),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            // Prefix Icon Box
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: Colors.grey.withValues(alpha: 0.35),
                shape: BoxShape.circle,
              ),
              child: Center(child: Icon(prefixIcon)),
            ),
            const SizedBox(width: 16),
  
            // Text (Title & Subtitle)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                Text(
                  title,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
  
                // Subtitle
                Text(subtitle, style: TextStyle(color: Colors.grey)),
              ],
            ),
            Spacer(),
  
            // Surfix Icon (Show on Ative)
            if (isActive == true)
              Align(alignment: Alignment.centerLeft, child: Icon(Icons.check)),
          ],
        ),
      ),
    );
  }
}
