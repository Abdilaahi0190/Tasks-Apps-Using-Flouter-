import 'package:flutter/material.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("assets/Ani1.jpg"),
                  fit: BoxFit.cover,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                spacing: 10,
                children: [
                  Image(
                    image: AssetImage("assets/Ani2.jpg"),
                    fit: BoxFit.cover,
                    width: 100,
                    height: 100,
                  ),
                  Image(
                    image: AssetImage("assets/Ani3.jpg"),
                    fit: BoxFit.cover,
                    width: 100,
                    height: 100,
                  ),
                  Image(
                    image: AssetImage("assets/Ani2.jpg"),
                    fit: BoxFit.cover,
                    width: 100,
                    height: 100,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
