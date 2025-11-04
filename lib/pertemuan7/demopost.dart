import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Demopost extends StatelessWidget {
  const Demopost({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Demo Post")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: ListView(
          children: [
            TextField(
              decoration: InputDecoration(
                label: Text("name"),
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            TextField(
              decoration: InputDecoration(
                label: Text("username"),
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            TextField(
              decoration: InputDecoration(
                label: Text("email"),
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () async {
                var myresponse = await http.post(
                  Uri.parse("https://jsonplaceholder.typicode.com/users"),
                  body: {
                    "name": "arif",
                    "username": "arif",
                    "email": "arif@gmail.com",
                  },
                );
              },
              child: Text("Kirim"),
            ),
          ],
        ),
      ),
    );
  }
}
