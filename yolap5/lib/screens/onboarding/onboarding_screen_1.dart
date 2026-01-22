import 'package:flutter/material.dart';
import 'package:yolap5/screens/login/login_screen.dart';
import 'package:yolap5/screens/onboarding/onboarding_screen_2.dart';
import 'package:yolap5/screens/onboarding/widgets/onboarding_slide.dart';
import 'package:yolap5/screens/onboarding/widgets/pagination_widget.dart';
import 'package:yolap5/shared/custom_elevated_btn.dart';

class OnboardingScreen1 extends StatelessWidget {
  const OnboardingScreen1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(top: 50),
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: TextButton(
                style: TextButton.styleFrom(
                  foregroundColor: const Color(0xFF6B7280),
                ),
                onPressed: () {
                  Navigator.push(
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
              image: "assets/mockup-1.png",
              heading: "The leading job portal for Somali jobs",
              description:
                  "You can find the best jobs in Somalia at leading companies that uses blockchain technology.",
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
                        return OnboardingScreen2();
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
                PaginationWidget(isActive: true),
                PaginationWidget(isActive: false),
                PaginationWidget(isActive: false),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
