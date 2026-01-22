import 'package:flutter/material.dart';

import '../shared/custom_btn-elvted.dart';
import '../shared/form_header.dart' show FormHeader;

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool passVisible = false;

  void _togglePasswordVisibility() {
    setState(() {
      passVisible = !passVisible;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 32),

            FormHeader(
              heading: "Welcome Back!",
              subheading: "Sign in to your account",
            ),

            const SizedBox(height: 24),

            // Email Field
            TextField(
              decoration: InputDecoration(
                label: Text("Email"),
                hintText: "example@mail.com",
                contentPadding: EdgeInsets.symmetric(
                  vertical: 20,
                  horizontal: 24,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                prefixIcon: Icon(Icons.mail_outline_rounded),
              ),
            ),

            const SizedBox(height: 16),

            // Password Field (FIXED)
            TextField(
              obscureText: !passVisible,
              decoration: InputDecoration(
                label: Text("Password"),
                hintText: "***********",
                contentPadding: EdgeInsets.symmetric(
                  vertical: 20,
                  horizontal: 24,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                prefixIcon: Icon(Icons.lock_outline_rounded),
                suffixIcon: IconButton(
                  onPressed: _togglePasswordVisibility,
                  icon: Icon(
                    passVisible
                        ? Icons.visibility_off_outlined
                        : Icons.remove_red_eye_outlined,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              child: CustomElevatedBtn(buttonText: "Sign In", onTap: () {}),
            ),
          ],
        ),
      ),
    );
  }
}
