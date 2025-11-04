import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Demoget extends StatefulWidget {
  const Demoget({super.key});

  @override
  State<Demoget> createState() => _DemogetState();
}

class _DemogetState extends State<Demoget> {
  String? name;
  String? email;
  String? phone;
  Map<String, dynamic>? address;
  String? city;
  String? street;
  String? suite;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Demo Get")),
      body: Center(
        child: Column(
          children: [
            Text("Tidak ada data"),
            ElevatedButton(
              onPressed: () async {
                var response = await http.get(
                  Uri.parse("https://jsonplaceholder.typicode.com/users/4"),
                );
                var data = jsonDecode(response.body);
                setState(() {
                  name = data["name"];
                  email = data["email"];
                  phone = data["phone"];
                  address = data["address"];
                  city = address?["city"];
                  street = address?["street"];
                  suite = address?["suite"];
                });
              },
              child: Text("Get"),
            ),

            SizedBox(height: 20),

            Text("Nama: $name"),
            Text("Email: $email"),
            Text("Telepon: $phone"),
            Text("Alamat: $city, $suite, $street"),
          ],
        ),
      ),
    );
  }
}
