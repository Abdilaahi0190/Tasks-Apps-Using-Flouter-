import 'package:flutter/material.dart';

class OnboardingSlide extends StatelessWidget {
  const OnboardingSlide({
    super.key,
    required this.image,
    required this.heading,
    required this.description,
  });

  final String image;
  final String heading;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Image
        Container(
          width: double.infinity,
          height: MediaQuery.sizeOf(context).height * 0.45,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            image: DecorationImage(image: AssetImage(image), fit: BoxFit.cover),
          ),
        ),
        const SizedBox(height: 16),

        // Heading & Description
        Text(
          heading,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 36, fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 16),
        Text(
          description,
          style: TextStyle(color: Colors.grey),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
