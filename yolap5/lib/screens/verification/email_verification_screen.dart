import 'package:flutter/material.dart';
import 'package:yolap5/shared/custom_elevated_btn.dart';
import 'package:yolap5/shared/form_header.dart';

class EmailVerificationScreen extends StatelessWidget {
  const EmailVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            const FormHeader(
              heading: "Email Address",
              subheading:
                  "Your identity helps you discover new\npeople and opportunities",
              showLogo: false,
              textAlign: TextAlign.left,
            ),
            const SizedBox(height: 40),
            // Email Input Field
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFF374151), width: 1),
              ),
              child: const Row(
                children: [
                  Icon(Icons.email_outlined, color: Color(0xFF111827)),
                  SizedBox(width: 16),
                  Expanded(
                    child: TextField(
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        hintText: "YourEmail@gmail.com",
                        border: InputBorder.none,
                        hintStyle: TextStyle(
                          color: Color(0xFF111827),
                          fontSize: 16,
                        ),
                      ),
                      style: TextStyle(color: Color(0xFF111827), fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 80),
            SizedBox(
              width: double.infinity,
              child: CustomElevatedBtn(
                buttonText: "Verify your email",
                onTap: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }
}
