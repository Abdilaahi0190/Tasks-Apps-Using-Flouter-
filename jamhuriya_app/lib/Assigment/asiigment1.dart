import 'package:flutter/material.dart';

class Assigment1 extends StatelessWidget {
  const Assigment1({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(backgroundColor: Colors.orange, title: Text("Setting")),

        body: Column(
          children: [
            Container(
              height: 300,
              width: double.infinity,
              color: Colors.deepOrange,
              margin: const EdgeInsets.only(bottom: 40),
            ),

            const Padding(
              padding: EdgeInsets.only(right: 300),
              child: Text(
                "Setting",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: Stack(
                children: [
                  Container(
                    width: double.infinity,
                    color: Colors.grey.shade300,
                    child: Column(
                      children: [
                        const SizedBox(height: 30),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: const [
                                Icon(Icons.shop, size: 28),
                                SizedBox(width: 12),
                                Text("Orders", style: TextStyle(fontSize: 18)),
                              ],
                            ),
                            const Icon(Icons.arrow_forward_ios, size: 18),
                          ],
                        ),

                        const SizedBox(height: 30),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: const [
                                Icon(Icons.person, size: 28),
                                SizedBox(width: 12),
                                Text(
                                  "Accounts",
                                  style: TextStyle(fontSize: 18),
                                ),
                              ],
                            ),
                            const Icon(Icons.arrow_forward_ios, size: 18),
                          ],
                        ),

                        const SizedBox(height: 30),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: const [
                                Icon(Icons.notification_add, size: 28),
                                SizedBox(width: 12),
                                Text(
                                  "Notification",
                                  style: TextStyle(fontSize: 18),
                                ),
                              ],
                            ),
                            const Icon(Icons.arrow_forward_ios, size: 18),
                          ],
                        ),

                        const SizedBox(height: 30),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: const [
                                Icon(Icons.settings, size: 28),
                                SizedBox(width: 12),
                                Text(
                                  "Settings",
                                  style: TextStyle(fontSize: 18),
                                ),
                              ],
                            ),
                            const Icon(Icons.arrow_forward_ios, size: 18),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const Positioned(
                    right: 15,
                    bottom: 15,
                    child: Icon(Icons.add_circle, size: 55),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
