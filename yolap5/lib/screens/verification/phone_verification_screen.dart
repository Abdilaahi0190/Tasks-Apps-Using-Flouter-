import 'package:flutter/material.dart';
import 'package:yolap5/shared/custom_elevated_btn.dart';
import 'package:yolap5/shared/form_header.dart';

class PhoneVerificationScreen extends StatelessWidget {
  const PhoneVerificationScreen({super.key});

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
              heading: "Phone Number",
              subheading:
                  "Your identity helps you discover new\npeople and opportunities",
              showLogo: false,
              textAlign: TextAlign.left,
            ),
            const SizedBox(height: 40),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFF374151), width: 1),
              ),
              child: Row(
                children: [
                  Image.network(
                    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSb5YPQh2OMV1VVDk70yLOHO3CMxhonGpMBLg&s",
                    width: 30,
                    height: 30,
                    errorBuilder: (context, error, stackTrace) =>
                        const Icon(Icons.flag),
                  ),
                  const SizedBox(width: 8),
                  const Icon(
                    Icons.keyboard_arrow_down,
                    size: 20,
                    color: Color(0xFF6B7280),
                  ),

                  const SizedBox(width: 16),
                  const Expanded(
                    child: TextField(
                      keyboardType: TextInputType.phone,
                      decoration: InputDecoration(
                        hintText: "+252 614625062",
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
                buttonText: "Verify your phone number",
                onTap: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }
}
