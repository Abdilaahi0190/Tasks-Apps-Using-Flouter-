// lib/onboarding/screen_one.dart

import 'package:flutter/material.dart';
import 'package:yolap3/Widgets/onboading_slides.dart';
import 'package:yolap3/onboarding/screen-two.dart';
import 'package:yolap3/shared/pangination.dart';
import '../shared/custom_btn-elvted.dart';

class ScreanOne extends StatelessWidget {
  const ScreanOne({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: TextButton(
                onPressed: () {},
                child: const Text(
                  "SKIP",
                  style: TextStyle(color: Color(0xFFF6B728)),
                ),
              ),
            ),
            const SizedBox(height: 30),
            OnboardingSlide(
              image: "assets/mockup-1.png",

              heading: "Show your skills before applying for a job",
              description:
                  "You can find the best jobs in Somalia at leading companies.",
            ),
            const Spacer(),
            SizedBox(
              width: 250,
              child: CustomElevatedBtn(
                buttonText: "Get Started",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return ScreenTwo();
                      },
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                PaginationWidget(isActive: true),
                SizedBox(width: 4),
                PaginationWidget(isActive: false),
                SizedBox(width: 4),
                PaginationWidget(isActive: false),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
