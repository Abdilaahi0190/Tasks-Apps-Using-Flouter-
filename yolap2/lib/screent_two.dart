import 'package:flutter/material.dart';

class ScreenTwo extends StatelessWidget {
  const ScreenTwo({super.key});
// int num1 =10
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.all(25),
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("assets/Ani3.jpg"),
                  fit: BoxFit.cover,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                spacing: 40,
                children: [
                  ElevatedButton(
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all(Colors.red),
                      foregroundColor: WidgetStateProperty.all(Colors.white),
                    ),
                    onPressed: () {},
                    child: Text("Click Me"),
                  ),
                  IconButton(
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all(
                        const Color.fromARGB(255, 2, 5, 167),
                      ),
                      padding: WidgetStateProperty.all(EdgeInsets.all(16)),
                      iconSize: WidgetStateProperty.all(34),
                    ),
                    onPressed: () {},
                    icon: Icon(
                      Icons.add_circle_outline,

                      color: Colors.redAccent,
                    ),
                  ),
                  OutlinedButton(
                    onPressed: () {},
                    child: Text("Outlined Button"),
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
