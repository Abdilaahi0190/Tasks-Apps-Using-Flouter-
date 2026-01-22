import 'package:flutter/material.dart';

enum gender { male, female }

class Regestration extends StatefulWidget {
  const Regestration({super.key});

  @override
  State<Regestration> createState() => _RegestrationState();
}

List<String> intrests = [
  "Sports",
  "Music",
  "Travel",
  "Reading",
  "Gaming",
  "Cooking",
];

class _RegestrationState extends State<Regestration> {
  @override
  Widget build(BuildContext context) {
    gender selectedGender = gender.male;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Registration"),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 224, 1, 168),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              decoration: InputDecoration(
                icon: Icon(Icons.person),
                hintText: "Enter your name",
                labelText: "Name",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 20),

            TextField(
              obscureText: true,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                icon: Icon(Icons.phone),
                hintText: "Enter your Phone Number",
                labelText: "Phone Number",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            Row(
              children: [
                Expanded(
                  child: RadioListTile(
                    value: gender.male,
                    groupValue: selectedGender,
                    onChanged: (value) {
                      setState(() {
                        selectedGender = value!;
                      });
                    },
                    title: const Text("Male"),
                  ),
                ),
                Expanded(
                  child: RadioListTile(
                    value: gender.female,
                    groupValue: selectedGender,
                    onChanged: (value) {
                      setState(() {
                        selectedGender = value!;
                      });
                    },
                    title: const Text("Female"),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),
            ...intrests.map(
              (interest) => CheckboxListTile(
                title: Text(interest),
                controlAffinity: ListTileControlAffinity.leading,
                value: false,
                onChanged: (value) {},
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                child: const Text("Register"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
