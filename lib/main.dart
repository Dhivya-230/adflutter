import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(MaterialApp(home: MyApp()));
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String amount = "";
  String result = "";

  Future<void> convert() async {
    var response = await http.get(
      Uri.parse(
        "https://api.freecurrencyapi.com/v1/latest?apikey=fca_live_Zd334PzFG3bez9IDlZKJh65OlEyjSV98s6y8djld&base_currency=USD",
      ),
    );

    var data = jsonDecode(response.body);

    double rate = data["data"]["INR"]; // USD → INR
    double converted = double.parse(amount) * rate;

    setState(() {
      result = converted.toStringAsFixed(2) + " INR";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Currency Converter")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(labelText: "Enter USD"),
              onChanged: (value) => amount = value,
            ),
            ElevatedButton(
              onPressed: convert,
              child: Text("Convert"),
            ),
            Text(result),
          ],
        ),
      ),
    );
  }
}