import 'package:flutter/material.dart';
import 'package:yolap5/screens/login/login_screen.dart';
import 'package:yolap5/screens/onboarding/onboarding_screen_3.dart';
import 'package:yolap5/screens/onboarding/widgets/onboarding_slide.dart';
import 'package:yolap5/screens/onboarding/widgets/pagination_widget.dart';
import 'package:yolap5/shared/custom_elevated_btn.dart';


class OnboardingScreen2 extends StatelessWidget {
  const OnboardingScreen2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: TextButton(
                style: TextButton.styleFrom(
                  foregroundColor: const Color(0xFF6B7280),
                ),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => LoginScreen()),
                  );
                },
                child: Text("SKIP"),
              ),
            ),
            const SizedBox(height: 16),

            // Slider
            OnboardingSlide(
              image: "assets/mockup-2.png",
              heading: "Show your skills be an innovator",
              description:
                  "Seize the moment and help shape the future by starting a career in blockchain now.",
            ),
            Spacer(),

            // Button
            SizedBox(
              width: 250,
              child: CustomElevatedBtn(
                buttonText: "Continue",
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return OnboardingScreen3();
                      },
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),

            // Pagination
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 4,
              children: [
                PaginationWidget(isActive: false),
                PaginationWidget(isActive: true),
                PaginationWidget(isActive: false),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
