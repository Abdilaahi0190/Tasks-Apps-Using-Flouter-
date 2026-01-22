import 'package:flutter/material.dart';
import 'package:yolap5/screens/verification/email_verification_screen.dart';
import 'package:yolap5/screens/verification/phone_verification_screen.dart';
import 'package:yolap5/shared/custom_elevated_btn.dart';
import 'package:yolap5/shared/form_header.dart';
import 'package:yolap5/shared/verification_type_card.dart';

class VerificationScreen extends StatefulWidget {
  const VerificationScreen({super.key});

  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  String selectedType = "email";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 60.0),
          child: Column(
            children: [
              // Rounded Icon Box
              Container(
                width: 56,
                height: 56,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.black,
                ),
                child: const Icon(Icons.person, color: Colors.white, size: 32),
              ),
              const SizedBox(height: 32),

              // Header
              const FormHeader(
                showLogo: false,
                heading: "Verify your identity",
                subheading:
                    "Your identity helps you discover new people and opportunities",
              ),
              const SizedBox(height: 80),

              // Verification Type Cards
              VerificationTypeCard(
                title: "Email",
                subtitle: "Verify with your email",
                prefixIcon: Icons.email_outlined,
                isActive: selectedType == "email",
                onTap: () {
                  setState(() {
                    selectedType = "email";
                  });
                },
              ),
              const SizedBox(height: 16),

              VerificationTypeCard(
                title: "Phone Number",
                subtitle: "Verify with your phone number",
                prefixIcon: Icons.phone_in_talk_outlined,
                isActive: selectedType == "phone",
                onTap: () {
                  setState(() {
                    selectedType = "phone";
                  });
                },
              ),

              // Button
              const SizedBox(height: 80),
              SizedBox(
                width: double.infinity,
                child: CustomElevatedBtn(
                  buttonText: "Verify",
                  onTap: () {
                    if (selectedType == "email") {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const EmailVerificationScreen(),
                        ),
                      );
                    } else {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const PhoneVerificationScreen(),
                        ),
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
