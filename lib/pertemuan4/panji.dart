import 'package:flutter/material.dart';

class Panji extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text("Daftar Riwayat Hidup"),
          backgroundColor: Colors.blue,
        ),
        body: GridView.count(
          crossAxisCount: 2,
          children: [
            Text("Hallo World"),
            FlutterLogo(),
            ElevatedButton(onPressed: (){}, child: Text("Tekan aku mas")),
            Icon(Icons.delete),
            Image.asset("assets/download.jpeg"),
            Image.network(""), //untuk ngambil gambar dari internet
            Image.asset("assets/download.jpeg"),
            Image.network(""),
            Image.asset("assets/download.jpeg"),
            Image.network(""),
            Image.asset("assets/download.jpeg"),
            Image.network(""),
            Image.asset("assets/download.jpeg"),
            Image.network(""),
            Image.asset("assets/download.jpeg"),
            Image.network(""),
          ],
        ),
      ),
    );
  }
}
