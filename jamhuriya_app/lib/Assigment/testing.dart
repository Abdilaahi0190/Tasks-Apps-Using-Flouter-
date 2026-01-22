import 'package:flutter/material.dart';

class Testing extends StatefulWidget {
  const Testing({super.key});

  @override
  State<Testing> createState() => _TestingState();
}

class _TestingState extends State<Testing> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          leading: const Icon(Icons.star, color: Colors.orange, size: 40),
          actions: const [Icon(Icons.star, color: Colors.orange, size: 40)],
          backgroundColor: Colors.red,
          centerTitle: true,
          title: const Text(
            "Testing",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),

        body: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(Icons.favorite, color: Colors.pink, size: 40),
              SizedBox(width: 15),
              Icon(Icons.thumb_up, color: Colors.blue, size: 40),
              SizedBox(width: 15),
              Icon(Icons.star, color: Colors.orange, size: 40),
            ],
          ),
        ),
      ),
    );




    /*

    import 'package:flutter/material.dart';

class Assigment1 extends StatelessWidget {
  const Assigment1({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(backgroundColor: Colors.blue, elevation: 0),

        body: Column(
          children: [
            // 🟨 Top Container
            Container(
              height: 300,
              width: double.infinity,
              color: Colors.amber.shade200,
              margin: const EdgeInsets.only(bottom: 40),
            ),

            // 🟦 Main Container with list items + PLUS icon
            Expanded(
              child: Stack(
                children: [
                  // Main Content
                  Container(
                    width: double.infinity,
                    color: Colors.grey.shade300,
                    child: Column(
                      children: [
                        // List Item 1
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

                        // List Item 2
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: const [
                                Icon(Icons.search, size: 28),
                                SizedBox(width: 12),
                                Text("Search", style: TextStyle(fontSize: 18)),
                              ],
                            ),
                            const Icon(Icons.arrow_forward_ios, size: 18),
                          ],
                        ),

                        const SizedBox(height: 30),

                        // List Item 3
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: const [
                                Icon(Icons.person, size: 28),
                                SizedBox(width: 12),
                                Text("Accounts", style: TextStyle(fontSize: 18)),
                              ],
                            ),
                            const Icon(Icons.arrow_forward_ios, size: 18),
                          ],
                        ),

                        const SizedBox(height: 30),

                        // List Item 4
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: const [
                                Icon(Icons.settings, size: 28),
                                SizedBox(width: 12),
                                Text("Settings", style: TextStyle(fontSize: 18)),
                              ],
                            ),
                            const Icon(Icons.arrow_forward_ios, size: 18),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // ➕ Plus Icon at Bottom-Left
                  const Positioned(
                    left: 15,
                    bottom: 15,
                    child: Icon(Icons.add_circle, size: 35),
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

    */
  }
}
