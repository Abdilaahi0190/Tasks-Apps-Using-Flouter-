import 'package:flutter/material.dart';
import 'package:yolap5/screens/login/login_screen.dart';
import 'package:yolap5/screens/verification/verification_screen.dart';

import 'package:yolap5/shared/custom_elevated_btn.dart';
import 'package:yolap5/shared/form_header.dart';
import 'package:yolap5/shared/or_widget.dart';
import 'package:yolap5/shared/social_media_icon_btn.dart';
import 'package:yolap5/shared/switcher_text.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  bool isHidePassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const SizedBox(height: 55),
              // Form Header
              FormHeader(
                heading: "Join JobPortal",
                subheading:
                    "Discover jobs, and share your resume with 100 million recruiters.",
              ),
              const SizedBox(height: 24),

              // ----- SIGN-UP FORM ------

              // Full Name
              TextField(
                style: TextStyle(fontWeight: FontWeight.bold),
                decoration: InputDecoration(
                  label: Text("Full Name"),
                  labelStyle: TextStyle(
                    color: Colors.grey,
                    fontWeight: FontWeight.bold,
                  ),
                  hintText: "Full Name",
                  hintStyle: TextStyle(color: Colors.grey[400]),

                  contentPadding: EdgeInsets.symmetric(
                    vertical: 20,
                    horizontal: 24,
                  ),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: Colors.grey, width: 2),
                  ),

                  prefixIcon: Icon(Icons.person_2_outlined, color: Colors.grey),
                ),
              ),
              const SizedBox(height: 16),

              // Emial Field
              TextField(
                style: TextStyle(fontWeight: FontWeight.bold),
                decoration: InputDecoration(
                  label: Text("Email"),
                  labelStyle: TextStyle(
                    color: Colors.grey,
                    fontWeight: FontWeight.bold,
                  ),
                  hintText: "example@mail.com",
                  hintStyle: TextStyle(color: Colors.grey[400]),

                  contentPadding: EdgeInsets.symmetric(
                    vertical: 20,
                    horizontal: 24,
                  ),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: Colors.grey, width: 2),
                  ),

                  prefixIcon: Icon(
                    Icons.mail_outline_rounded,
                    color: Colors.grey,
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Password Field
              TextField(
                obscureText: isHidePassword,
                style: TextStyle(fontWeight: FontWeight.bold),
                decoration: InputDecoration(
                  label: Text("Password"),
                  labelStyle: TextStyle(
                    color: Colors.grey,
                    fontWeight: FontWeight.bold,
                  ),
                  hintText: "***********",
                  hintStyle: TextStyle(color: Colors.grey[400]),

                  contentPadding: EdgeInsets.symmetric(
                    vertical: 20,
                    horizontal: 24,
                  ),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: Colors.grey, width: 2),
                  ),

                  prefixIcon: Icon(
                    Icons.lock_outline_rounded,
                    color: Colors.grey,
                  ),
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        isHidePassword = !isHidePassword;
                      });
                    },
                    icon: Icon(
                      isHidePassword
                          ? Icons.lock_open_rounded
                          : Icons.lock_outline_rounded,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),

              // OR Widget
              OrWidget(text: "Or sign up with"),
              const SizedBox(height: 32),

              // Social Media Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 24,
                children: [
                  SocialMediaIconBtn(iconPath: "assets/google.png"),
                  SocialMediaIconBtn(iconPath: "assets/apple.png"),
                  SocialMediaIconBtn(iconPath: "assets/facebook.png"),
                ],
              ),
              const SizedBox(height: 48),

              // Don’t have an account
              SwitcherText(
                label: "Already have an account?",
                actionText: "Sign In",
                onActionTap: () {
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
              const SizedBox(height: 24),

              // Button
              SizedBox(
                width: double.infinity,
                child: CustomElevatedBtn(
                  buttonText: "Sign Up",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return VerificationScreen();
                        },
                      ),
                    );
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
