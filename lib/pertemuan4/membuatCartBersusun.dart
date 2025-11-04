import 'package:flutter/material.dart';

class CardBersusun extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        home: Scaffold(
            body: GridView.count(
                crossAxisCount: 2,
              children: [
                customCard("assets/download.jpeg", "Panji Petualang", "Panji Petualang adalah seorang petualang yang pernah mempunyai acara di Trans 7"),
                customCard("assets/download.jpeg", "Panji Petualang", "Panji Petualang adalah seorang petualang yang pernah mempunyai acara di Trans 7"),
                customCard("assets/download.jpeg", "Panji Petualang", "Panji Petualang adalah seorang petualang yang pernah mempunyai acara di Trans 7"),
                customCard("assets/download.jpeg", "Panji Petualang", "Panji Petualang adalah seorang petualang yang pernah mempunyai acara di Trans 7")
              ],
            )
        )
    );
  }

  Widget customCard(String img, String judul, String deskripsi) {
    return Container(
      child: Column(
        children: [
          Image.asset(img),
          Text(judul, style: TextStyle(fontSize: 20)),
          Text(deskripsi),
          Container(
            margin: EdgeInsets.all(10),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black),
              borderRadius: BorderRadius.all(Radius.circular(10)),
            ),
          ),
        ],
      ),
    );
  }
}
