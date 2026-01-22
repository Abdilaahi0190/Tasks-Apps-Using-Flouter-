import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class GetingData extends StatefulWidget {
  const GetingData({super.key});

  @override
  State<GetingData> createState() => _GetingDataState();
}

class _GetingDataState extends State<GetingData> {
  bool isloading = false;

  String result = "";
  List<dynamic> items = [];

  Future<void> getData() async {
    setState(() => isloading = true);

    try {
      final response = await http.get(
        Uri.parse("https://api.restful-api.dev/objects"),
      );

      if (response.statusCode == 200) {
        setState(() {
          items = jsonDecode(response.body);
        });
      } else {
        print("Failed to load data");
      }
    } catch (e) {
      print("Error: $e");
    } finally {
      isloading = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Testing Api"),
        centerTitle: true,

        backgroundColor: Colors.blueAccent,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          isloading
              ? const Center(child: CircularProgressIndicator())
              : ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    return Card(
                      child: ListTile(
                        title: Text("ID: ${items[index]['id']}"),
                        subtitle: Text(items[index]['name']),
                      ),
                    );
                  },
                ),
        ],
      ),
    );
  }
}
