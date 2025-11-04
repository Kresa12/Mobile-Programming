import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mobile_programming_flutter/pertemuan5/profilepage.dart';

class StlLearn extends StatefulWidget {
  @override
  State<StlLearn> createState() => _StlLearnState();
}

class _StlLearnState extends State<StlLearn> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: HomePage());
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  var nilai = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Counter App"), centerTitle: true),
      body: Center(
        child: Column(
          children: [
            Text("$nilai", style: TextStyle(fontSize: 20)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      nilai--;
                    });
                  },
                  child: Icon(Icons.remove),
                ),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      nilai++;
                    });
                  },
                  child: Icon(Icons.add),
                ),
              ],
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Icon(Icons.warning),
                    content: Text("apakah kamu yakin ingin keluar?"),
                    actions: [
                      ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        child: Text("Tidak"),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          SystemNavigator.pop();
                        },
                        child: Text("Ya"),
                      ),
                    ],
                  ),
                );
              },
              child: Text("Dialog"),
            ),
            ElevatedButton(
              onPressed: () {
                notifBerhasil("Berhasil Menghapus akun");
              },
              child: Text("SnackBar"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Profilepage()),
                );
              },
              child: Text("Ke Profile"),
            ),
          ],
        ),
      ),
    );
  }

  notifBerhasil(String notifText) {
    return ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(notifText, style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.green,
        action: SnackBarAction(
          label: "Batal",
          textColor: Colors.black,
          onPressed: () {},
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }
}
