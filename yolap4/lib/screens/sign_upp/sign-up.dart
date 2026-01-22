import 'package:flutter/material.dart';
import 'package:yolap4/screens/login/login_screen.dart';
import 'package:yolap4/screens/sign_upp/verifying.dart';
import 'package:yolap4/shared/custom_elevated_btn.dart';
import 'package:yolap4/shared/form_header.dart';
import 'package:yolap4/shared/or_widget.dart';
import 'package:yolap4/shared/social_media_icon_btn.dart';
import 'package:yolap4/shared/switcher_text.dart';

class signUp extends StatefulWidget {
  const signUp({super.key});

  @override
  State<signUp> createState() => _signUpState();
}

bool isHidePassword = true;

class _signUpState extends State<signUp> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(40),
          child: Column(
            children: [
              SizedBox(height: 27),
              // Form Header
              FormHeader(
                heading: "Welcome!",
                subheading: "Sign Up to your account",
              ),
              const SizedBox(height: 24),

              // ----- LOGIN FORM ------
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

                  prefixIcon: Icon(Icons.person, color: Colors.grey),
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

                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        isHidePassword = !isHidePassword;
                      });
                    },
                    icon: Icon(
                      isHidePassword
                          ? Icons.visibility_off_outlined
                          : Icons.remove_red_eye_outlined,
                      color: Colors.grey,
                    ),
                  ),
                  prefixIcon: Icon(
                    Icons.lock_outline_rounded,
                    color: Colors.grey,
                  ),
                ),
              ),
              const SizedBox(height: 120),
              OrWidget(text: "Or Sign Up With"),

              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 24,
                children: [
                  SocialMediaIconBtn(iconPath: "assets/facebook.png"),
                  SocialMediaIconBtn(iconPath: "assets/google.png"),
                  SocialMediaIconBtn(iconPath: "assets/apple.png"),
                ],
              ),

              SizedBox(height: 20),
              SwitcherText(
                label: " Already have an account?",
                actionText: "Sign In",
                onActionTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => LoginScreen()),
                  );
                },
              ),
              SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: CustomElevatedBtn(
                  buttonText: "Sign Up",
                  onTap: () {
                    MaterialPageRoute(builder: (context) => Verifying());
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
