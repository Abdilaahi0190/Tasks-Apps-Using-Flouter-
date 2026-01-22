import 'package:flutter/material.dart';

class LayoutAssignment extends StatelessWidget {
  const LayoutAssignment({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color(0xFFF9F4FB), // Soft background color
        appBar: AppBar(
          title: const Text("Column, Row & Stack Example"),
          centerTitle: true,
          backgroundColor: Colors.teal,
          elevation: 2,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 🧩 Stack (Profile Image + Name)
              Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  Container(
                    width: 150,
                    height: 150,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.teal, width: 4),
                      image: const DecorationImage(
                        image: AssetImage('assets/me.jpeg'), // your image here
                        fit: BoxFit.cover,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 150,
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.black54,
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(100),
                        bottomRight: Radius.circular(100),
                      ),
                    ),
                    child: const Text(
                      "Eng. Qqule",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              // 🧱 Column (Texts)
              const Text(
                "Flutter Developer",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 5),
              const Text(
                "Passionate about UI/UX and coding.",
                style: TextStyle(fontSize: 15, color: Colors.grey),
              ),

              const SizedBox(height: 25),

              // ➡️ Row (Icons)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.call, color: Colors.green, size: 30),
                  SizedBox(width: 25),
                  Icon(Icons.email, color: Colors.blue, size: 30),
                  SizedBox(width: 25),
                  Icon(Icons.share, color: Colors.orange, size: 30),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
