import 'package:flutter/material.dart';
import 'package:mobile_programming_flutter/pertemuan6/demoget.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home")),
      body: Center(
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(
                    context,
                    'demoget'
                );
              },
              child: Text("Demo Get"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(
                    context,
                    'demopost'
                );
              },
              child: Text("Demo Post"),
            ),
          ],
        ),
      ),
    );
  }
}
