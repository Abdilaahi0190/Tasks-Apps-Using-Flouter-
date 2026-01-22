import 'package:flutter/material.dart';
import 'package:yolap5/screens/sign_up/sign_up_screen.dart';
// import 'package:yolap5/screens/sign_up/sign_up_screen.dart';
// import 'package:yolap5/screens/verification/verification_screen.dart';
import 'package:yolap5/shared/custom_elevated_btn.dart';
import 'package:yolap5/shared/form_header.dart';
import 'package:yolap5/shared/or_widget.dart';
import 'package:yolap5/shared/social_media_icon_btn.dart';
import 'package:yolap5/shared/switcher_text.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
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
                heading: "Welcome Back!",
                subheading: "Sign in to your account",
              ),
              const SizedBox(height: 24),

              // ----- LOGIN FORM ------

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
                        // -------- OPTION 1 ---------
                        // ---------------------------
                        // if (isHidePassword){
                        //   isHidePassword = false;
                        // } else {
                        //   isHidePassword = true;
                        // }

                        // -------- OPTION 2 ---------
                        // ---------------------------
                        // isHidePassword = isHidePassword ? false : true;

                        // -------- OPTION 3 ---------
                        // ---------------------------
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
              const SizedBox(height: 10),

              // Forgot Password BTN
              Align(
                alignment: Alignment.topRight,
                child: TextButton(
                  style: TextButton.styleFrom(
                    foregroundColor: const Color(0xFF5130DD),
                  ),
                  onPressed: () {},
                  child: Text("Forgot Your Password?"),
                ),
              ),
              const SizedBox(height: 32),

              // OR Widget
              OrWidget(text: "Or Sign in With"),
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
                label: "Don’t have an account?",
                actionText: "Sign Up",
                onActionTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return SignUpScreen();
                      },
                    ),
                  );
                },
              ),
              const SizedBox(height: 24),

              // Button
              SizedBox(
                width: double.infinity,
                child: CustomElevatedBtn(buttonText: "Sign In", onTap: () {}),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
