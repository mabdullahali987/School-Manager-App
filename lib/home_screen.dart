import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String text = "No data";
  Future<void> getData() async {
    final response = await http.get(Uri.parse("http://10.0.2.2:1000/home"));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      setState(() {
        text = data["message"];
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 70, vertical: 60),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Hello Logged In", style: TextStyle(fontSize: 50)),
            Text(text, style: TextStyle(fontSize: 40)),
            ElevatedButton(onPressed: getData, child: Text("hit")),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pop(context);
        },
      ),
    );
  }
}
