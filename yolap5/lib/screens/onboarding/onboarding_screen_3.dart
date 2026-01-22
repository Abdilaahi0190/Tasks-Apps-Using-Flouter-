import 'package:flutter/material.dart';
import 'package:yolap5/screens/login/login_screen.dart';
 import 'package:yolap5/screens/onboarding/widgets/onboarding_slide.dart';
import 'package:yolap5/screens/onboarding/widgets/pagination_widget.dart';
import 'package:yolap5/shared/custom_elevated_btn.dart';

class OnboardingScreen3 extends StatelessWidget {
  const OnboardingScreen3({super.key});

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
              image: "assets/mockup-3.png",
              heading: "Find jobs near by your location",
              description:
                  "Start now building your future togather with this great job portal mobile app.",
            ),
            Spacer(),

            // Button
            SizedBox(
              width: 250,
              child: CustomElevatedBtn(
                buttonText: "Get Started",
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return LoginScreen();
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
                PaginationWidget(isActive: false),
                PaginationWidget(isActive: true),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
